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
      .h1("Oppss!"),
      .strong("Burada hiçbir şey yok!"),
      .sizedBox(height: 10),
      .button(
        text: "Ana Sayfaya Dön",
        onClick: (details) => Navigator.goPage("/"),
      ),
    ],
  );
}
