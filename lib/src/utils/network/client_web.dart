import 'dart:async';
import 'dart:convert';
import 'dart:js_interop';

import 'package:web/web.dart' as web;

import '../helpers/print.dart' as log;

/// [🇬🇧] Sends JSON POST requests from the browser client to server `handle` routes.
///
/// [🇹🇷] Tarayıcı istemcisinden sunucu `handle` yollarına JSON POST istekleri gönderir.
///
/// [🇮🇳] ब्राउज़र क्लाइंट से सर्वर `handle` रूट्स पर JSON POST अनुरोध भेजता है।
///
/// Example:
/// ```dart
/// final res = await Client.send("/api/login", {"user": "ada"});
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class Client {
  static Map<String, dynamic>? _fail(int statusCode, String message) {
    log.error('[$statusCode] $message', sender: 'CLIENT');
    return null;
  }

  static Future<Map<String, dynamic>?> send(
    String path,
    Map<String, dynamic> data, {
    Duration timeout = const Duration(seconds: 20),
    int maxBytes = 1048576,
  }) async {
    Timer? timer;
    final controller = web.AbortController();
    try {
      final origin = Uri.parse(web.window.location.origin);
      final url = origin.resolve(path);
      if (!path.startsWith("/") ||
          path.startsWith("//") ||
          url.origin != origin.origin ||
          url.hasFragment) {
        return _fail(400, "Geçersiz istek adresi.");
      }
      final body = jsonEncode(data);
      if (utf8.encode(body).length > maxBytes) {
        return _fail(413, "İstek boyutu çok büyük.");
      }
      final headers = web.Headers();
      headers.set("Content-Type", "application/json; charset=utf-8");
      headers.set("Accept", "application/json");
      headers.set("X-Tutisella-Request", "1");
      timer = Timer(timeout, () => controller.abort());
      final response = await web.window
          .fetch(
            url.toString().toJS,
            web.RequestInit(
              method: "POST",
              headers: headers,
              body: body.toJS,
              mode: "same-origin",
              credentials: "same-origin",
              redirect: "error",
              cache: "no-store",
              signal: controller.signal,
            ),
          )
          .toDart;
      final type = response.headers
          .get("Content-Type")
          ?.split(";")
          .first
          .trim()
          .toLowerCase();
      if (type != "application/json") {
        return _fail(
          response.ok ? 502 : response.status,
          "Sunucudan geçersiz yanıt alındı.",
        );
      }
      final text = (await response.text().toDart).toDart;
      final result = jsonDecode(text);
      if (result is! Map<String, dynamic>) {
        return _fail(502, "Geçersiz yanıt biçimi.");
      }
      if (!response.ok) {
        return _fail(
          response.status,
          result["error"] is String
              ? result["error"] as String
              : "Sunucu isteği reddetti.",
        );
      }
      return result;
    } on FormatException {
      return _fail(502, "Geçersiz JSON yanıtı.");
    } catch (_) {
      if (controller.signal.aborted) {
        return _fail(408, "İstek zaman aşımına uğradı.");
      }
      return _fail(0, "Sunucuya bağlanılamadı.");
    } finally {
      timer?.cancel();
    }
  }
}
