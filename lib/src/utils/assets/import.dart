import 'dart:convert';

import 'assets.dart';

/// [🇬🇧] Helper to include Google Fonts, local fonts, stylesheets, scripts, and favicons on a [Page].
///
/// [🇹🇷] Bir [Page] sayfasına Google Fonts, yerel yazı tipleri, CSS, JavaScript ve simge eklemek için kullanılır.
///
/// [🇮🇳] किसी [Page] में Google Fonts, लोकल फ़ॉन्ट, CSS, स्क्रिप्ट और फेविकॉन जोड़ने के लिए उपयोगी है।
///
/// Example:
/// ```dart
/// Import.googleFont("Ubuntu Mono")
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class Import {
  final String _html;
  const Import._(this._html);
  static String _escape(String value) {
    return const HtmlEscape().convert(value);
  }

  static String _cssString(String value) {
    final escaped = value.runes
        .map((rune) => '\\${rune.toRadixString(16)} ')
        .join();
    return '"$escaped"';
  }

  static Import googleFont(String name, {List<int> weights = const []}) {
    final values = weights.toSet().toList()..sort();
    final family = values.isEmpty ? name : '$name:wght@${values.join(";")}';
    final url = Uri.https("fonts.googleapis.com", "/css2", {
      "family": family,
      "display": "swap",
    });
    return css(url.toString());
  }

  static Import localFont(
    String name,
    String path, {
    int weight = 400,
    bool italic = false,
  }) {
    return Import._(
      """
<style>
@font-face {
  font-family: ${_cssString(name)};
  src: url(${_cssString(Assets.get(path))});
  font-weight: $weight;
  font-style: ${italic ? "italic" : "normal"};
  font-display: swap;
}
</style>
"""
          .trim(),
    );
  }

  static Import css(String url) {
    return Import._('<link rel="stylesheet" href="${_escape(url)}">');
  }

  static Import js(String url, {bool defer = true}) {
    return Import._(
      '<script src="${_escape(url)}"${defer ? " defer" : ""}></script>',
    );
  }

  static Import favicon(String url) {
    return Import._('<link rel="icon" href="${_escape(url)}">');
  }

  String toHTML() {
    return _html;
  }
}
