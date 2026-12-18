import 'package:tutisella/tutisella.dart';

import '../../app.dart';
import '../schemas/bottom_bar.dart';
import '../schemas/top_bar.dart';
import '../schemas/why_should_you_use_it.dart';

Page homePage() {
  return Page(
    path: "/",
    imports: [Import.googleFont("Ubuntu Mono")],
    theme: theme,
    cacheEnabled: true,
    preloadEnabled: true,
    decoration: Decoration(
      scrollBar: ScrollBar(visible: false),
      justifyContent: .center,
      justifyItems: .center,
      overflowX: .clip,
      overflowY: .scroll,
    ),
    builder: (data) {
      return [
        topBar(page: 0, info: Page.info),
        .sizedBox(height: 100),
        .center(content: .image("assets/maskot.png", width: 170)),
        .h2(
          "Bir web uygulamasını baştan sona,\nyalnızca Dart ile geliştirin.",
          decoration: Decoration(textAlign: .center, fontWeight: .bolder),
        ),
        .p("Tutisella! ile salt Dart kodu yazın!"),
        .sizedBox(height: 8),
        .column(
          decoration: Decoration(
            width: .px(300),
            backgroundColor: cardColor,
            padding: .px(12),
            borderRadius: .px(10),
            border: .of(color: secondaryColor, width: 2),
          ),
          contents: [
            for (final command in [
              "dart create -t console tutisella_app",
              "cd tutisella_app",
              "dart pub add tutisella",
            ])
              .row(
                decoration: Decoration(width: .percent(100)),
                contents: [
                  .icon(
                    Icons.terminal,
                    size: 18,
                    decoration: Decoration(color: Colors.greenYellow),
                  ),
                  .sizedBox(width: 2),
                  .p(
                    command,
                    decoration: Decoration(
                      highlightLanguage: "ubuntu",
                      fontSize: .px(12),
                      fontFamily: .named("Ubuntu Mono"),
                    ),
                  ),
                ],
              ),
          ],
        ),

        .sizedBox(height: 120),
        ...whyShouldYouUseIt(),
        .sizedBox(height: 22),
        ...bottomBar(),
        .sizedBox(height: 22),
      ];
    },
  );
}
