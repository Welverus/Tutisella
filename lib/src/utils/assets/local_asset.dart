import 'dart:isolate';

/// [🇬🇧] Resolves the file path or URL of a built-in Tutisella package asset.
///
/// [🇹🇷] Yerleşik Tutisella paket varlığının dosya yolunu veya URL'sini çözümler.
///
/// [🇮🇳] Tutisella पैकेज के बिल्ट-इन एसेट का फ़ाइल पथ या URL हल करता है।
///
/// Example:
/// ```dart
/// final assetPath = await getTutisellaAsset("images/logo/tutisella-logo.svg");
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
Future<String?> getTutisellaAsset(String file) async {
  final uri = await Isolate.resolvePackageUri(
    Uri.parse("package:tutisella/assets/$file"),
  );
  return uri?.toFilePath();
}
