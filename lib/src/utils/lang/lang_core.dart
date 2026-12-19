String normalizeLangCode(String code) {
  return code.trim().toLowerCase();
}

List<String> normalizeLanguages(List<String> languages) {
  final result = <String>[];
  for (final item in languages) {
    final code = normalizeLangCode(item);
    if (code.isNotEmpty && !result.contains(code)) {
      result.add(code);
    }
  }
  return result;
}

({String? lang, String path}) splitLangPath(
  String path,
  List<String> languages,
) {
  if (languages.isEmpty) {
    return (lang: null, path: path);
  }
  final clean = path.startsWith("/") ? path : "/$path";
  final parts = clean.split("/").where((item) => item.isNotEmpty).toList();
  if (parts.isEmpty) {
    return (lang: null, path: "/");
  }
  final first = normalizeLangCode(parts.first);
  if (!languages.contains(first)) {
    return (lang: null, path: clean);
  }
  final rest = parts.sublist(1).join("/");
  return (lang: first, path: rest.isEmpty ? "/" : "/$rest");
}

String joinLangPath(String? lang, String path) {
  final clean = path.startsWith("/") ? path : "/$path";
  if (lang == null || lang.isEmpty) {
    return clean;
  }
  final code = normalizeLangCode(lang);
  if (clean == "/") {
    return "/$code";
  }
  return "/$code$clean";
}

String translateLang(
  String key,
  Map<String, String> active,
  Map<String, String> fallback, [
  Map<String, Object?> params = const {},
]) {
  var value = active[key] ?? fallback[key] ?? key;
  for (final entry in params.entries) {
    value = value.replaceAll("{${entry.key}}", entry.value?.toString() ?? "");
  }
  return value;
}
