import 'dart:async';
import 'dart:convert';
import 'dart:io';

import '../helpers/print.dart' as log;
import 'lang_core.dart';

final Object _langKey = Object();

class LangScope {
  final String current;
  final String defaultCode;
  final List<String> supported;
  final Map<String, String> strings;
  final Map<String, String> fallback;
  const LangScope({
    required this.current,
    required this.defaultCode,
    required this.supported,
    required this.strings,
    required this.fallback,
  });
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
  static LangScope? get _scope => Zone.current[_langKey] as LangScope?;
  static String get current => _scope?.current ?? "";
  static String get defaultCode => _scope?.defaultCode ?? "";
  static List<String> get supported => _scope?.supported ?? const [];
  static String get(String key, [Map<String, Object?> params = const {}]) {
    final scope = _scope;
    if (scope == null) {
      return translateLang(key, const {}, const {}, params);
    }
    return translateLang(key, scope.strings, scope.fallback, params);
  }

  static Future<bool> set(String code) async {
    log.warning("Lang.set yalnızca tarayıcıda kullanılabilir.", sender: "LANG");
    return false;
  }
}

class LangStore {
  final List<String> languages;
  final String defaultCode;
  final Map<String, Map<String, String>> dictionaries;
  const LangStore({
    required this.languages,
    required this.defaultCode,
    required this.dictionaries,
  });
  bool get isEnabled => languages.isNotEmpty;
  static Future<LangStore> load(
    List<String> languages, {
    String? defaultLanguage,
  }) async {
    final codes = normalizeLanguages(languages);
    if (codes.isEmpty) {
      return const LangStore(languages: [], defaultCode: "", dictionaries: {});
    }
    final requested = defaultLanguage == null
        ? ""
        : normalizeLangCode(defaultLanguage);
    final fallback = codes.contains(requested) ? requested : codes.first;
    final loaded = <String, Map<String, String>>{};
    for (final code in codes) {
      loaded[code] = await _readDictionary(code);
    }
    return LangStore(
      languages: List.unmodifiable(codes),
      defaultCode: fallback,
      dictionaries: loaded,
    );
  }

  static Future<Map<String, String>> _readDictionary(String code) async {
    final file = File("assets/lang/$code.json");
    if (!await file.exists()) {
      log.warning(
        "Dil dosyası bulunamadı: assets/lang/$code.json",
        sender: "LANG",
      );
      return const {};
    }
    try {
      final decoded = jsonDecode(await file.readAsString());
      if (decoded is! Map) {
        log.warning(
          "Dil dosyası JSON nesnesi olmalı: $code.json",
          sender: "LANG",
        );
        return const {};
      }
      final result = <String, String>{};
      for (final entry in decoded.entries) {
        result[entry.key.toString()] = entry.value?.toString() ?? "";
      }
      return result;
    } catch (e) {
      log.warning("Dil dosyası okunamadı ($code.json): $e", sender: "LANG");
      return const {};
    }
  }

  String resolveCode(String? code) {
    if (!isEnabled) return "";
    final clean = code == null ? "" : normalizeLangCode(code);
    return languages.contains(clean) ? clean : defaultCode;
  }

  String pickFromHeader(String? header) {
    if (!isEnabled) return "";
    if (header == null || header.trim().isEmpty) return defaultCode;
    final candidates = <(String, double)>[];
    for (final part in header.split(",")) {
      final segments = part.trim().split(";");
      if (segments.isEmpty || segments.first.isEmpty) continue;
      final tag = segments.first.trim().toLowerCase();
      var weight = 1.0;
      for (final option in segments.sublist(1)) {
        final pair = option.trim().split("=");
        if (pair.length == 2 && pair.first.trim() == "q") {
          weight = double.tryParse(pair[1].trim()) ?? 1.0;
        }
      }
      candidates.add((tag, weight));
    }
    candidates.sort((a, b) => b.$2.compareTo(a.$2));
    for (final (tag, _) in candidates) {
      if (languages.contains(tag)) return tag;
      final primary = tag.split("-").first;
      if (languages.contains(primary)) return primary;
    }
    return defaultCode;
  }

  Map<String, String> mergedStrings(String? code) {
    if (!isEnabled) return const {};
    final resolved = resolveCode(code);
    return {...?dictionaries[defaultCode], ...?dictionaries[resolved]};
  }

  T runWith<T>(String? code, T Function() action) {
    if (!isEnabled) return action();
    final resolved = resolveCode(code);
    final scope = LangScope(
      current: resolved,
      defaultCode: defaultCode,
      supported: languages,
      strings: dictionaries[resolved] ?? const {},
      fallback: dictionaries[defaultCode] ?? const {},
    );
    return runZoned(action, zoneValues: {_langKey: scope});
  }
}
