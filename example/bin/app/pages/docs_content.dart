import 'package:tutisella/tutisella.dart';

import '../../app.dart';
import '../schemas/bottom_bar.dart';
import '../schemas/top_bar.dart';

Page docContentPage({String? path}) {
  return Page(
    path: path ?? "/docs/null",
    cacheEnabled: true,
    preloadEnabled: true,
    imports: [],
    theme: theme,
    decoration: Decoration(
      scrollBar: ScrollBar(visible: false),
      justifyContent: .center,
      justifyItems: .center,
      overflowX: .clip,
      overflowY: .scroll,
    ),
    builder: (data) {
      return [
        topBar(page: 1, info: Page.info),
        .column(
          mainAlignment: .center,
          crossAlignment: .center,
          decoration: Decoration(
            padding: .px(20),
            maxWidth: .vw(100),
            width: .vw(100),
            minWidth: .vw(100),
          ),
          contents: [
            .markdown(
              data["md"] as String? ?? "",
              decoration: Decoration(
                width: Page.info.isMobile ? .percent(90) : .px(900),
                display: .flex,
                flexDirection: .column,
                gap: .px(16),
              ),
            ),
          ],
        ),
        .sizedBox(height: 120),
        ...bottomBar(),
        .sizedBox(height: 22),
      ];
    },
  );
}
