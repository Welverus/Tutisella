/// [🇬🇧] Resolves the file path or URL of a built-in Tutisella package asset.
///
/// [🇹🇷] Yerleşik Tutisella paket varlığının dosya yolunu veya URL'sini çözümler.
///
/// [🇮🇳] Tutisella पैकेज के बिल्ट-इन एसेट का फ़ाइल पथ या URL हल करता है।
///
/// Example:
/// ```dart
/// final assetUrl = await getTutisellaAsset("images/logo/tutisella-logo.svg");
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
Future<String?> getTutisellaAsset(String file) async {
  return "/_tutisella/assets/${file.split("/").map(Uri.encodeComponent).join("/")}";
}
