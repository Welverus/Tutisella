import '../helpers/print.dart' as log;
import 'file_rules.dart';

/// [🇬🇧] Opens the browser file dialog, validates the file, uploads it, and returns its URL.
///
/// [🇹🇷] Tarayıcı dosya seçim penceresini açar, dosyayı doğrular, yükler ve URL'sini döndürür.
///
/// [🇮🇳] ब्राउज़र फ़ाइल डायलॉग खोलता है, फ़ाइल को सत्यापित और अपलोड करता है, तथा उसका URL लौटाता है।
///
/// Example:
/// ```dart
/// final url = await pickFile(allowedExtensions: ["png", "jpg"]);
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
Future<String?> pickFile({
  List<String> allowedExtensions = const [],
  List<String> blockedExtensions = FileRules.defaultBlocked,
  int? maxFileSize,
  Duration timeout = const Duration(seconds: 150),
}) async {
  log.warning("pickFile yalnızca istemcide kullanılabilir.", sender: "UPLOAD");
  return null;
}
