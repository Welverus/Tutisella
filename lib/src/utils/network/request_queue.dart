import 'dart:async';
import 'dart:collection';

import 'package:shelf/shelf.dart';

import '../helpers/print.dart' as log;

class _QueuedRequest {
  final FutureOr<Response> Function() run;
  final Completer<Response> completer = Completer<Response>();
  final Stopwatch wait = Stopwatch()..start();
  Timer? timer;
  _QueuedRequest(this.run);
}

class RequestQueue {
  final int maxConcurrent;
  final int maxPending;
  final Duration maxWait;
  final LinkedHashSet<_QueuedRequest> _pending = LinkedHashSet();
  int _active = 0;
  RequestQueue({
    required this.maxConcurrent,
    required this.maxPending,
    required this.maxWait,
  });
  int get active => _active;
  int get pending => _pending.length;
  Handler wrap(Handler handler) {
    return (Request request) {
      final entry = _QueuedRequest(() => handler(request));
      if (_active < maxConcurrent && _pending.isEmpty) {
        _start(entry);
      } else {
        if (_pending.length >= maxPending) {
          return _busy("Sunucu kapasitesi dolu.");
        }
        _pending.add(entry);
        entry.timer = Timer(maxWait, () {
          if (_pending.remove(entry)) {
            entry.wait.stop();
            entry.completer.complete(_busy("İstek bekleme süresi doldu."));
          }
        });
      }
      return entry.completer.future;
    };
  }

  void _start(_QueuedRequest entry) {
    entry.timer?.cancel();
    entry.wait.stop();
    _active++;
    unawaited(_execute(entry));
  }

  Future<void> _execute(_QueuedRequest entry) async {
    try {
      final response = await Future<Response>.sync(entry.run);
      entry.completer.complete(response);
    } catch (e) {
      log.error('İstek işlenemedi: $e', sender: 'SERVER');
      entry.completer.complete(
        Response.internalServerError(
          body: '{"error":"İstek işlenemedi."}',
          headers: {
            'Content-Type': 'application/json; charset=utf-8',
            'Cache-Control': 'no-store',
          },
        ),
      );
      return;
    } finally {
      _active--;
      _drain();
    }
  }

  void _drain() {
    while (_active < maxConcurrent && _pending.isNotEmpty) {
      final entry = _pending.first;
      _pending.remove(entry);
      entry.timer?.cancel();
      if (entry.wait.elapsed >= maxWait) {
        entry.wait.stop();
        entry.completer.complete(_busy("İstek bekleme süresi doldu."));
        continue;
      }
      _start(entry);
    }
  }

  Response _busy(String message) {
    log.warning(message, sender: 'SERVER');
    return Response(
      503,
      body: '{"error":"$message"}',
      headers: {
        "Content-Type": "application/json; charset=utf-8",
        "Cache-Control": "no-store",
        "Retry-After": "1",
      },
    );
  }
}
