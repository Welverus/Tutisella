import '../helpers/print.dart' as log;
import 'file_rules.dart';

Future<String?> pickFile({
  List<String> allowedExtensions = const [],
  List<String> blockedExtensions = FileRules.defaultBlocked,
  int? maxFileSize,
  Duration timeout = const Duration(seconds: 150),
}) async {
  log.warning("pickFile yalnızca istemcide kullanılabilir.", sender: "UPLOAD");
  return null;
}
