import 'package:tutisella/tutisella.dart';

Page get defaultNotFoundPage => Page(
  path: "/404",
  decoration: Decoration(
    display: .flex,
    flexDirection: .column,
    alignItems: .center,
    justifyContent: .center,
    minHeight: .vh(100),
  ),
  builder: (data) => [
    .icon(Icons.sealWarning, color: Colors.orangeRed, size: 46),
    .h1("Oppss!"),
    .strong("Burada hiçbir şey yok!"),
    .sizedBox(height: 10),
    .button(text: "Ana Sayfaya Dön"),
  ],
);
