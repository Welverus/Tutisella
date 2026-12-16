import 'dart:isolate';

Future<String?> getTutisellaAsset(String file) async {
  final uri = await Isolate.resolvePackageUri(
    Uri.parse("package:tutisella/assets/$file"),
  );
  return uri?.toFilePath();
}
