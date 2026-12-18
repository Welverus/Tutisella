import 'package:tutisella/tutisella.dart';

import 'app.dart';

void main(List<String> arguments) {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
    handle: (request) async {
      final parts = request.url.pathSegments;
      if (parts.length == 2 && parts.first == "docs") {
        final id = parts[1];
        final docs = await Assets.readJson("docs.json") as List;
        final doc = docs.where((e) => e["id"] == id).firstOrNull;
        if (doc == null) {
          return Server.getPage("/404");
        }
        return Server.getPage("/docs/$id", data: doc);
      }
      return null;
    },
  );
}
