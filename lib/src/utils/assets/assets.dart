import 'dart:convert';

import 'assets_io.dart' if (dart.library.js_interop) 'assets_web.dart';

/// [🇬🇧] Utility for resolving and reading static files from the `assets/` directory.
///
/// [🇹🇷] `assets/` klasöründeki statik dosyaları çözümlemek ve okumak için yardımcı sınıftır.
///
/// [🇮🇳] `assets/` फ़ोल्डर से स्टैटिक फ़ाइलें हल करने और पढ़ने की उपयोगिता है।
///
/// Example:
/// ```dart
/// final data = await Assets.readJson("docs.json");
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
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
