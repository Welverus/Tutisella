import 'package:tutisella/tutisella.dart';

import 'app.dart';

void main(List<String> arguments) {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
    handle: (request) {
      return null;
    },
  );
}
