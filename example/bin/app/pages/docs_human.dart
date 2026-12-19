import 'package:tutisella/tutisella.dart';

import '../../app.dart';
import '../schemas/bottom_bar.dart';
import '../schemas/top_bar.dart';

List<Block> docsBlocks = [];
Page docsHuman() {
  return Page(
    path: "/docs/human",
    cacheEnabled: true,
    preloadEnabled: true,
    theme: theme,
    decoration: Decoration(
      scrollBar: ScrollBar(visible: false),
      justifyContent: .center,
      justifyItems: .center,
      overflowX: .clip,
      overflowY: .scroll,
    ),
    pageStarted: () async {
      docsBlocks.clear();
      final docs = await Assets.readJson("docs.json") as List;
      Set<String> categories = {};
      for (Map<String, dynamic> element in docs) {
        categories.add(element["category"] ?? "Unknown");
      }
      for (var category in categories) {
        docsBlocks.add(.h2(category));
        for (Map<String, dynamic> element in docs) {
          if (category == element["category"]) {
            docsBlocks.add(
              .item(
                decoration: Decoration(marginLeft: .px(30)),
                contents: [
                  .link("/docs/${element["id"]}", text: element["title"]),
                ],
              ),
            );
          }
        }
      }
      setState();
    },
    pageClosed: () {
      docsBlocks.clear();
    },
    builder: (data) => [
      topBar(page: 1, info: Page.info),
      .sizedBox(height: 40),
      .h2(
        "Tutisella! Dökümanları",
        decoration: Decoration(textAlign: .center, fontWeight: .bolder),
      ),
      .p("İnsanlar için!"),
      .column(
        crossAlignment: .start,
        mainAlignment: .start,
        decoration: Decoration(
          padding: .px(20),
          width: .pxResponsive(
            isMobile: Page.info.width,
            isDesktop: 600,
            isTablet: 600,
          ),
        ),
        contents: docsBlocks,
      ),
      ...bottomBar(),
    ],
  );
}
