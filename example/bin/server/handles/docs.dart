import 'package:tutisella/tutisella.dart';

import '../../constants/docs_file_names.dart';

Future<Response?> handleDocs(Request request) async {
  final parts = request.url.pathSegments;
  final id = parts[1];
  if (id == "human") {
    return Server.getPage("/docs/human");
  }
  final docs = await Assets.readJson("docs/${Lang.current}/docs.json") as List;
  final doc = docs.where((e) => e["id"] == id).firstOrNull;
  if (doc == null) {
    return Server.getPage("/404");
  }
  final filePath = docsFileNames[id];
  if (filePath == null) {
    return Server.getPage("/404");
  }
  return Server.getPage(
    "/docs/$id",
    data: {"doc": doc, "md": await Assets.readFile("docs/${Lang.current}/$filePath")},
  );
}
