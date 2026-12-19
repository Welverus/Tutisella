import 'dart:async';
import 'dart:io';

import 'package:shelf/shelf.dart';

import '../helpers/print.dart' as log;

final Object _sessionKey = Object();

class _SessionContext {
  final Request request;
  final bool secure;
  final Map<String, Cookie> pending = {};
  bool used = false;
  bool closed = false;
  _SessionContext(this.request, this.secure);
  String? name(String key) {
    if (!RegExp(r'^[a-zA-Z0-9_-]{1,100}$').hasMatch(key)) {
      log.warning('Geçersiz oturum adı.', sender: 'SESSION');
      return null;
    }
    return "${secure ? "__Host-tutisella-" : "tutisella-"}$key";
  }

  String? read(String name) {
    final changed = pending[name];
    if (changed != null) {
      return changed.maxAge == 0 ? null : Uri.decodeComponent(changed.value);
    }
    final headers = request.headersAll["cookie"] ?? [];
    String? result;
    bool found = false;
    for (final header in headers) {
      for (final item in header.split(";")) {
        final index = item.indexOf("=");
        if (index < 1) continue;
        final key = item.substring(0, index).trim();
        if (key != name) continue;
        if (found) return null;
        found = true;
        try {
          result = Uri.decodeComponent(item.substring(index + 1).trim());
        } catch (_) {
          return null;
        }
      }
    }
    return result;
  }

  bool checkWrite() {
    if (closed) {
      log.warning('Sunucu isteği tamamlandı.', sender: 'SESSION');
      return false;
    }
    if (!const {"POST", "PUT", "PATCH", "DELETE"}.contains(request.method)) {
      log.warning('Bu istek yöntemi oturumu değiştiremez.', sender: 'SESSION');
      return false;
    }
    final site = request.headers["sec-fetch-site"];
    final origin = request.headers["origin"];
    if (site != null && site != "same-origin" ||
        origin == "null" ||
        site == null && origin != request.requestedUri.origin) {
      log.warning(
        'Oturum değiştirme isteğine izin verilmedi.',
        sender: 'SESSION',
      );
      return false;
    }
    used = true;
    return true;
  }
}

/// [🇬🇧] Reads, writes, and deletes HTTP-only session cookies during server requests.
///
/// [🇹🇷] Sunucu istekleri sırasında HTTP-only oturum çerezlerini okur, yazar ve siler.
///
/// [🇮🇳] सर्वर अनुरोधों के दौरान HTTP-only सत्र कुकीज़ पढ़ता, लिखता और हटाता है।
///
/// Example:
/// ```dart
/// Session.setSession("user", "ada");
/// final user = Session.getSession("user");
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class Session {
  Session._();
  static _SessionContext? get _context =>
      Zone.current[_sessionKey] as _SessionContext?;
  static bool get isAvailable {
    final context = _context;
    return context != null && !context.closed;
  }

  static String? getSession(String key) {
    final context = _context;
    if (context == null || context.closed) return null;
    context.used = true;
    final name = context.name(key);
    if (name == null) return null;
    return context.read(name);
  }

  static bool setSession(String key, String value, {Duration? duration}) {
    final context = _context;
    if (context == null) {
      log.warning(
        'Oturum yalnızca sunucu isteğinde değiştirilebilir.',
        sender: 'SESSION',
      );
      return false;
    }
    if (!context.checkWrite()) return false;
    if (duration != null && duration.inSeconds < 1) {
      log.warning('Geçersiz oturum süresi.', sender: 'SESSION');
      return false;
    }
    final name = context.name(key);
    if (name == null) return false;
    final cookie = Cookie(name, Uri.encodeComponent(value))
      ..httpOnly = true
      ..secure = context.secure
      ..sameSite = SameSite.lax
      ..path = "/"
      ..maxAge = duration?.inSeconds;
    if (cookie.toString().length > 4096) {
      log.warning('Oturum değeri çok büyük.', sender: 'SESSION');
      return false;
    }
    context.pending[name] = cookie;
    return true;
  }

  static bool removeSession(String key) {
    final context = _context;
    if (context == null) {
      log.warning(
        'Oturum yalnızca sunucu isteğinde silinebilir.',
        sender: 'SESSION',
      );
      return false;
    }
    if (!context.checkWrite()) return false;
    final name = context.name(key);
    if (name == null) return false;
    context.pending[name] = Cookie(name, "")
      ..httpOnly = true
      ..secure = context.secure
      ..sameSite = SameSite.lax
      ..path = "/"
      ..maxAge = 0
      ..expires = DateTime.utc(1970);
    return true;
  }
}

class SessionMiddleware {
  SessionMiddleware._();
  static bool get used {
    return Session._context?.used ?? false;
  }

  static Handler wrap(Handler handler, {bool secure = true}) {
    return (Request request) async {
      final context = _SessionContext(request, secure);
      try {
        final response = await runZoned(
          () => Future<Response>.sync(() => handler(request)),
          zoneValues: {_sessionKey: context},
        );
        if (!context.used) return response;
        final cookies = [
          ...?response.headersAll["set-cookie"],
          if (response.statusCode < 400)
            ...context.pending.values.map((e) => e.toString()),
        ];
        return response.change(
          headers: {
            "cache-control": "private, no-store",
            "etag": null,
            if (cookies.isNotEmpty) "set-cookie": cookies,
          },
        );
      } finally {
        context.closed = true;
        context.pending.clear();
      }
    };
  }
}
