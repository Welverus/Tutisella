import 'package:tutisella/tutisella.dart';

import '../../app.dart';

Page notFound() {
  return Page(
    path: "/404",
    decoration: Decoration(
      display: .flex,
      flexDirection: .column,
      alignItems: .center,
      justifyContent: .center,
      minHeight: .vh(100),
    ),
    builder: (data) => [
      .icon(Icons.sealWarning, color: defaultColor, size: 46),
      .h1(Lang.get("not_found_title")),
      .strong(Lang.get("not_found_description")),
      .sizedBox(height: 10),
      .button(
        text: Lang.get("not_found_button"),
        onClick: (details) => Navigator.goPage("/"),
      ),
    ],
  );
}
