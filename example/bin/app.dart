import 'package:tutisella/tutisella.dart';

import 'app/pages/docs.dart';
import 'app/pages/docs_content.dart';
import 'app/pages/docs_human.dart';
import 'app/pages/home_page.dart';
import 'app/pages/not_found.dart';

final backgroundColor = Color(0x0A0A0A);
final defaultColor = Colors.turquoise;
final onPrimaryColor = Color(0x171717);
final cardColor = Color(0x171717);
final secondaryColor = Color(0x262626);
final textColor = Color(0xFAFAFA);
final secondaryTextColor = Color(0xA1A1A1);
TutisellaTheme get theme => TutisellaTheme(
  background: backgroundColor,
  primary: defaultColor,
  onPrimary: onPrimaryColor,
  surface: cardColor,
  secondSurface: secondaryColor,
  textColor: textColor,
  secondaryTextColor: secondaryTextColor,
  colorScheme: .dark,
);
List<Page> pages() => [
  homePage(),
  docPage(),
  docContentPage(path: "/docs/:id"),
  notFound(),
  docsHuman(),
];
