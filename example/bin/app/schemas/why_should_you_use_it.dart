import 'package:tutisella/tutisella.dart';

import '../../app.dart';

List<Block> whyShouldYouUseIt() {
  return [
    if (Page.info.isMobile)
      .column(
        crossAlignment: .start,
        mainAlignment: .start,
        decoration: Decoration(width: .vw(100), padding: .px(20)),
        contents: [
          .p(
            "Neden kullanmalısın?",
            decoration: Decoration(
              fontWeight: .bolder,
              fontSize: .px(12),
              color: defaultColor,
            ),
          ),
          .h3("Tek bir Dart paketi,\nEsnek kurallar!"),
          .p(
            "Tutisella! sana belirli bir proje mimarisi veya klasör düzeni dayatmaz. Hazır bloklardan sunucu yönetimine kadar sürekli geliştirilen birçok araç sunar. İster mevcut araçlardan faydalanabilir, ister ihtiyaçlarına uygun kendi sistemlerini geliştirebilirsin. Bu araçları nasıl kullanacağına, projeni nasıl yapılandıracağına ve uygulamanı nasıl geliştireceğine tamamen sen karar verirsin.",
          ),
          .sizedBox(height: 8),
          .p(
            """

name: example
description: A sample command-line application.
version: 1.0.0
publish_to: none

environment:
  sdk: ^3.14.2

dependencies:
  path: ^1.9.0
  tutisella: <-- Sadece bu yeterli!
    path: ..
  web: ^1.1.2

dev_dependencies:
  lints: ^6.0.0
  test: ^1.25.6


"""
                .trim(),
            decoration: Decoration(
              padding: .px(10),
              width: .percent(100),
              backgroundColor: cardColor,
              highlightLanguage: "yaml",
              borderRadius: .px(20),
              fontSize: .px(12),
              fontFamily: .named("Ubuntu Mono"),
            ),
          ),
        ],
      ),
    if (!Page.info.isMobile)
      .row(
        mainAlignment: .spaceEvenly,
        decoration: Decoration(width: .vw(100), padding: .px(30)),
        contents: [
          .column(
            crossAlignment: .start,
            mainAlignment: .start,
            gap: .px(8),
            decoration: Decoration(minWidth: .px(300), maxWidth: .px(700)),
            contents: [
              .p(
                "Neden kullanmalısın?",
                decoration: Decoration(
                  fontWeight: .bolder,
                  fontSize: .px(12),
                  color: defaultColor,
                ),
              ),
              .h3("Tek bir Dart paketi,\nEsnek kurallar!"),
              .p(
                "Tutisella! sana belirli bir proje mimarisi veya klasör düzeni dayatmaz. Hazır bloklardan sunucu yönetimine kadar sürekli geliştirilen birçok araç sunar. İster mevcut araçlardan faydalanabilir, ister ihtiyaçlarına uygun kendi sistemlerini geliştirebilirsin. Bu araçları nasıl kullanacağına, projeni nasıl yapılandıracağına ve uygulamanı nasıl geliştireceğine tamamen sen karar verirsin.",
              ),
            ],
          ),
          .p(
            """

name: example
description: A sample command-line application.
version: 1.0.0
publish_to: none

environment:
  sdk: ^3.14.2

dependencies:
  path: ^1.9.0
  tutisella: <-- Sadece bu yeterli!
    path: ..
  web: ^1.1.2

dev_dependencies:
  lints: ^6.0.0
  test: ^1.25.6


"""
                .trim(),
            decoration: Decoration(
              padding: .px(10),
              width: .px(500),
              minWidth: .px(350),
              backgroundColor: cardColor,
              highlightLanguage: "yaml",
              borderRadius: .px(20),
              fontSize: .px(12),
              fontFamily: .named("Ubuntu Mono"),
            ),
          ),
        ],
      ),
  ];
}
