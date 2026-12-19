import 'package:tutisella/tutisella.dart';

import 'app.dart';
import 'constants/docs_file_names.dart';

void main(List<String> arguments) {
  String github = "https://github.com/Welverus/Tutisella/blob/main";
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
    handle: (request) async {
      final parts = request.url.pathSegments;
      if (parts.first == "license") {
        return Response.found("$github/LICENSE");
      } else if (parts.first == "privacy-policy") {
        return Response.found("$github/privacy.md");
      } else if (parts.first == "opensource") {
        return Response.found("https://github.com/Welverus/Tutisella");
      } else if (parts.length == 2 && parts.first == "docs") {
        final id = parts[1];
        if (id == "human") {
          return Server.getPage("/docs/human");
        }
        final docs = await Assets.readJson("docs.json") as List;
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
          data: {"doc": doc, "md": await Assets.readFile(filePath)},
        );
      }
      return null;
    },
  );
}
