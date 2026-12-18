import 'dart:io';

Future<String> readAsset(String url) async {
  final root = await Directory("assets").resolveSymbolicLinks();
  final path = Uri.parse(url).pathSegments.join(Platform.pathSeparator);
  final file = await File(path).resolveSymbolicLinks();
  if (!file.startsWith("$root${Platform.pathSeparator}")) {
    throw ArgumentError("Dosyaya erişim yasak.");
  }
  return File(file).readAsString();
}
