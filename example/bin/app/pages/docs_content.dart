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
        topBar(page: 0, info: Page.info),
        .column(
          mainAlignment: .start,
          crossAlignment: .start,
          decoration: Decoration(
            padding: .px(20),
            maxWidth: .vw(100),
            width: .vw(100),
            minWidth: .vw(100),
          ),
          contents: [.markdown(data["content"] as String? ?? "")],
        ),
        .sizedBox(height: 120),
        ...bottomBar(),
        .sizedBox(height: 22),
      ];
    },
  );
}
