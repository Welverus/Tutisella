import 'package:tutisella/tutisella.dart';

import 'app.dart';
import 'constants/langs.dart';
import 'server/handles/docs.dart';

void main(List<String> arguments) {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .enEN,
    defaultLanguage: "en",
    languages: langs,
    handle: (request) async {
      final parts = request.url.pathSegments;
      switch (parts.firstOrNull) {
        case "docs":
          if (parts.length == 2) {
            return handleDocs(request);
          }
          break;
      }
      return null;
    },
  );
}
