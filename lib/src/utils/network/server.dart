import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:shelf/shelf.dart';

import 'transfer.dart';
import '../helpers/print.dart' as log;

final _readFailureKey = Object();

class _ReadFailure {
  TransferException? error;
}

/// [🇬🇧] Server helper for reading JSON bodies, returning JSON replies, and rendering pages inside `handle`.
///
/// [🇹🇷] `handle` içinde JSON gövdesi okumak, JSON yanıtı dönmek ve sayfa üretmek için sunucu yardımcısıdır.
///
/// [🇮🇳] `handle` के अंदर JSON बॉडी पढ़ने, JSON उत्तर देने और पेज रेंडर करने का सर्वर सहायक है।
///
/// Example:
/// ```dart
/// return Server.getPage("/docs", data: {"id": 1});
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class Server {
  static Map<String, dynamic>? _fail(int statusCode, String message) {
    log.warning('[$statusCode] $message', sender: 'SERVER');
    final failure = Zone.current[_readFailureKey] as _ReadFailure?;
    failure?.error ??= TransferException(statusCode, message);
    return null;
  }

  static final _pageHandlerKey = Object();
  /// [🇬🇧] Renders a registered [Page] matching [path] with optional [data] inside `handle`.
  ///
  /// [🇹🇷] `handle` içinde isteğe bağlı [data] ile [path] adresine uyan kayıtlı [Page] sayfasını üretir.
  ///
  /// [🇮🇳] `handle` के भीतर वैकल्पिक [data] के साथ [path] से मेल खाने वाले पंजीकृत [Page] को रेंडर करता है।
  ///
  /// Example:
  /// ```dart
  /// return Server.getPage("/404");
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static Response getPage(String path, {Map<String, dynamic> data = const {}}) {
    final handler =
        Zone.current[_pageHandlerKey]
            as Response Function(String, Map<String, dynamic>)?;
    if (handler == null) {
      log.error("getPage yalnızca handle içerisinde kullanılabilir.");
      return Response.internalServerError();
    }
    return handler(path, data);
  }

  /// [🇬🇧] Reads and parses a JSON request body from an incoming client request.
  ///
  /// [🇹🇷] Gelen istemci isteğindeki JSON gövdesini okur ve ayrıştırır.
  ///
  /// [🇮🇳] आने वाले क्लाइंट अनुरोध से JSON बॉडी पढ़ता और पार्स करता है।
  ///
  /// Example:
  /// ```dart
  /// final body = await Server.read(request);
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static Future<Map<String, dynamic>?> read(
    Request request, {
    int maxBytes = 1048576,
    Duration timeout = const Duration(seconds: 10),
    String? allowedOrigin,
  }) async {
    if (request.method != "POST") {
      return _fail(405, "Geçersiz istek yöntemi.");
    }
    if (request.headers["x-tutisella-request"] != "1") {
      return _fail(403, "İsteğe izin verilmedi.");
    }
    final site = request.headers["sec-fetch-site"];
    final origin = request.headers["origin"];
    if (site != null && site != "same-origin") {
      return _fail(403, "Harici isteğe izin verilmedi.");
    }
    if (origin == "null") {
      return _fail(403, "Geçersiz istek kaynağı.");
    }
    if (allowedOrigin != null || site == null) {
      if (origin != (allowedOrigin ?? request.requestedUri.origin)) {
        return _fail(403, "Geçersiz istek kaynağı.");
      }
    }
    final type = request.headers["content-type"]
        ?.split(";")
        .first
        .trim()
        .toLowerCase();
    if (type != "application/json") {
      return _fail(415, "Desteklenmeyen veri biçimi.");
    }
    final length = request.contentLength;
    if (length != null && length > maxBytes) {
      return _fail(413, "İstek boyutu çok büyük.");
    }
    final bytes = BytesBuilder(copy: false);
    final stream = StreamIterator<List<int>>(request.read());
    final stopwatch = Stopwatch()..start();
    try {
      while (true) {
        final remaining = timeout - stopwatch.elapsed;
        if (remaining <= Duration.zero) {
          return _fail(408, "İstek zaman aşımına uğradı.");
        }
        if (!await stream.moveNext().timeout(remaining)) break;
        final chunk = stream.current;
        if (bytes.length + chunk.length > maxBytes) {
          return _fail(413, "İstek boyutu çok büyük.");
        }
        bytes.add(chunk);
      }
      final data = jsonDecode(utf8.decode(bytes.takeBytes()));
      if (data is! Map<String, dynamic>) {
        return _fail(400, "Geçersiz veri yapısı.");
      }
      return data;
    } on TimeoutException {
      return _fail(408, "İstek zaman aşımına uğradı.");
    } on FormatException {
      return _fail(400, "Geçersiz JSON verisi.");
    } catch (e) {
      log.error('İstek okunamadı: $e', sender: 'SERVER');
      return _fail(400, 'İstek okunamadı.');
    } finally {
      stopwatch.stop();
      try {
        await stream.cancel();
      } catch (e) {
        log.warning('İstek akışı kapatılamadı: $e', sender: 'SERVER');
      }
    }
  }

  static Response reply(Map<String, dynamic> data, {int statusCode = 200}) {
    return Response(
      statusCode,
      body: jsonEncode(data),
      headers: {
        "Content-Type": "application/json; charset=utf-8",
        "Cache-Control": "no-store",
        "X-Content-Type-Options": "nosniff",
        if (statusCode == 405) "Allow": "POST",
      },
    );
  }

  static Future<Response?> dispatch(
    Request request,
    FutureOr<Response?> Function(Request request)? handle, {
    Response Function(String, Map<String, dynamic>)? pageHandler,
  }) async {
    final failure = _ReadFailure();
    try {
      final response = await runZoned(
        () async => await handle?.call(request),
        zoneValues: {_readFailureKey: failure, _pageHandlerKey: pageHandler},
      );
      final rejected = failure.error;
      if (rejected != null) {
        return reply({
          "error": rejected.message,
        }, statusCode: rejected.statusCode);
      }
      if (response != null) return response;
      if (request.headers["x-tutisella-request"] == "1") {
        return reply({"error": "İşlem bulunamadı."}, statusCode: 404);
      }
      return null;
    } on TransferException catch (e) {
      log.error(e.message, sender: "SERVER");
      return reply({"error": e.message}, statusCode: e.statusCode);
    } catch (e) {
      log.error("İstek işlenemedi: $e", sender: "SERVER");
      final rejected = failure.error;
      return reply({
        "error": rejected?.message ?? "İstek işlenemedi.",
      }, statusCode: rejected?.statusCode ?? 500);
    }
  }
}
