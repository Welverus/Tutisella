part of '../state/reactive_web.dart';

String _clientLang = "";
String _clientDefaultLang = "";
List<String> _clientSupportedLangs = const [];
Map<String, String> _clientLangStrings = const {};
void _syncClientLang(web.Document document) {
  final encoded = _navigationMeta(document, "tutisella-lang-data");
  if (encoded == null || encoded.isEmpty) {
    _clientLang = _navigationMeta(document, "tutisella-lang") ?? "";
    _clientDefaultLang = _clientLang;
    _clientSupportedLangs = const [];
    _clientLangStrings = const {};
    return;
  }
  try {
    final raw = jsonDecode(utf8.decode(base64Decode(encoded)));
    if (raw is! Map) return;
    _clientLang = raw["current"]?.toString() ?? "";
    _clientDefaultLang = raw["default"]?.toString() ?? _clientLang;
    _clientSupportedLangs = List<String>.from(
      raw["supported"] as List? ?? const [],
    );
    final strings = raw["strings"] as Map? ?? const {};
    _clientLangStrings = {
      for (final entry in strings.entries)
        entry.key.toString(): entry.value?.toString() ?? "",
    };
  } catch (e) {
    log.warning("Dil verileri okunamadı.", sender: "LANG");
  }
}

/// [🇬🇧] Provides multi-language translation lookups and client language switching.
///
/// [🇹🇷] Çoklu dil çeviri erişimi ve istemci tarafı dil değişimi sağlar.
///
/// [🇮🇳] बहु-भाषा अनुवाद और क्लाइंट-साइड भाषा बदलने की सुविधा प्रदान करता है।
///
/// Example:
/// ```dart
/// final label = Lang.get("nav_home");
/// await Lang.set("en");
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class Lang {
  Lang._();
  static String get current => _clientLang;
  static String get defaultCode => _clientDefaultLang;
  static List<String> get supported => _clientSupportedLangs;
  static String get(String key, [Map<String, Object?> params = const {}]) {
    return translateLang(key, _clientLangStrings, const {}, params);
  }

  static Future<bool> set(String code) async {
    if (!_isCurrentNavigationScope || !_navigationInitialized) return false;
    if (_clientSupportedLangs.isEmpty) return false;
    final clean = normalizeLangCode(code);
    final target = _clientSupportedLangs.contains(clean)
        ? clean
        : _clientDefaultLang;
    final uri = Uri.parse(web.window.location.href);
    final split = splitLangPath(uri.path, _clientSupportedLangs);
    final nextPath = joinLangPath(target, split.path);
    final nextUri = uri.replace(path: nextPath);
    return _navigate(nextUri.toString(), _NavigationMode.push);
  }
}
