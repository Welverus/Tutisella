import 'dart:convert';

import 'assets_io.dart' if (dart.library.js_interop) 'assets_web.dart';

class Assets {
  static String get(String path) {
    return "/assets/${path.split("/").map(Uri.encodeComponent).join("/")}";
  }

  static Future<String> readFile(String path) async {
    if (path.contains("\\") ||
        path.contains(":") ||
        path.contains("\u0000") ||
        path.split("/").any((e) => e.isEmpty || e == ".." || e == ".")) {
      throw ArgumentError("Geçersiz dosya yolu.");
    }
    return readAsset(get(path));
  }

  static Future<dynamic> readJson(String path) async {
    return jsonDecode(await readFile(path));
  }
}
