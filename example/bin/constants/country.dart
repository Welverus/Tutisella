Map<String, String> langFlags = {
  "tr": "🇹🇷",
  "en": "🇬🇧",
  "de": "🇩🇪",
  "fr": "🇫🇷",
  "zh": "🇨🇳",
  "pt": "🇵🇹",
  "ar": "🇸🇦",
  "hi": "🇮🇳",
  "az": "🇦🇿",
  "ko": "🇰🇷",
  "ja": "🇯🇵",
};

Map<String, String> langCountries = {
  "tr": "Türkiye",
  "en": "United Kingdom",
  "de": "Deutschland",
  "fr": "France",
  "zh": "中国",
  "pt": "Portugal",
  "ar": "السعودية",
  "hi": "भारत",
  "az": "Azərbaycan",
  "ko": "대한민국",
  "ja": "日本",
};

List<String> getCountryNames() {
  Set<String> names = {};
  for (var element in langFlags.keys) {
    names.add("${langFlags[element]} ${langCountries[element]}");
  }
  return names.toList();
}

String? getLangCode(String flag) {
  final target = flag.trim().split(" ").first;
  for (final entry in langFlags.entries) {
    if (entry.value == target) {
      return entry.key;
    }
  }
  return null;
}
