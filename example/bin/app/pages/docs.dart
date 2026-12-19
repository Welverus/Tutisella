import 'package:tutisella/tutisella.dart';

import '../../app.dart';
import '../schemas/bottom_bar.dart';
import '../schemas/top_bar.dart';

Page docPage() {
  return Page(
    path: "/docs",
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
        topBar(page: 1, info: Page.info),
        .sizedBox(height: 40),
        .h2(
          Lang.get("docs_welcome_title"),
          decoration: Decoration(textAlign: .center, fontWeight: .bolder),
        ),
        .p(
          Lang.get("docs_welcome_description"),
          decoration: Decoration(maxWidth: .px(500), textAlign: .center),
        ),
        .sizedBox(height: 22),
        .center(content: .icon(Icons.caretDown, size: 46)),
        .sizedBox(height: 22),
        if (!Page.info.isMobile)
          .row(
            mainAlignment: .center,
            gap: .px(12),
            decoration: Decoration(width: .percent(100), padding: .px(20)),
            contents: [
              _selectCard(
                Icons.user,
                Lang.get("docs_human_card_title"),
                Lang.get("docs_human_card_description"),
                "/docs/human",
              ),
              _selectCard(
                Icons.robot,
                Lang.get("docs_ai_card_title"),
                Lang.get("docs_ai_card_description"),
                "/docs/ai",
              ),
            ],
          ),
        if (Page.info.isMobile)
          .column(
            crossAlignment: .center,
            gap: .px(12),
            decoration: Decoration(width: .percent(100), padding: .px(20)),
            contents: [
              _selectCard(
                Icons.user,
                Lang.get("docs_human_card_title"),
                Lang.get("docs_human_card_description"),
                "/docs/human",
              ),
              _selectCard(
                Icons.robot,
                Lang.get("docs_ai_card_title"),
                Lang.get("docs_ai_card_description"),
                "/docs/for-ai",
              ),
            ],
          ),

        .sizedBox(height: 22),
        .h2(Lang.get("docs_ai_hint_title")),
        .p(
          Lang.get("docs_ai_hint_description"),
          decoration: Decoration(maxWidth: .px(500), textAlign: .center),
        ),
        .sizedBox(height: 120),
        ...bottomBar(),
        .sizedBox(height: 22),
      ];
    },
  );
}

Block _selectCard(IconData icon, String title, String about, String path) {
  var info = Page.info;
  return .column(
    mainAlignment: .center,
    crossAlignment: .center,
    decoration: Decoration(
      padding: .px(12),
      minWidth: .px(info.isMobile ? info.width * 0.9 : info.width * 0.25),
      maxWidth: .px(info.isMobile ? info.width * 0.9 : info.width * 0.25),
      border: .of(color: secondaryColor, width: 2),
      borderRadius: .px(12),
      backgroundColor: cardColor.withOpacity(0.5),
    ),
    contents: [
      .icon(icon, size: 46),
      .sizedBox(height: 4),
      .strong(title),
      .p(
        about,
        decoration: Decoration(textAlign: .center, fontSize: .px(12)),
      ),
      .sizedBox(height: 4),
      .p(
        Lang.get("continue"),
        decoration: Decoration(
          paddingLeft: .px(10),
          paddingRight: .px(10),
          paddingTop: .px(4),
          paddingBottom: .px(4),
          borderRadius: .px(1020),
          fontSize: .px(12),
          fontWeight: .bolder,
          backgroundColor: secondaryColor,
          cursor: .pointer,
        ),
        attributes: Attributes(
          onClick: HtmlOnClick((details) {
            Navigator.goPage(path);
          }),
          onMouseEnter: HtmlOnMouseEnter((details) {
            Navigator.preloadPage(path);
          }),
        ),
      ),
    ],
  );
}
