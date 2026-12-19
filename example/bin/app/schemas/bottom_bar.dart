import 'package:tutisella/tutisella.dart';

import '../../app.dart';

String? _hoveredPath;
Block _menuButton(String name, String path) {
  return .p(
    name,
    decoration: Decoration(
      color: _hoveredPath == path ? defaultColor : textColor,
      fontWeight: .bolder,
      cursor: Cursor.pointer,
    ),
    attributes: Attributes(
      onClick: HtmlOnClick((_) {
        Navigator.goPage(path);
      }),
      onMouseEnter: HtmlOnMouseEnter((_) {
        _hoveredPath = path;
        Navigator.preloadPage(path);
        setState();
      }),
      onMouseLeave: HtmlOnMouseLeave((_) {
        _hoveredPath = null;
        setState();
      }),
    ),
  );
}

List<Block> bottomBar() {
  String github = "https://github.com/Welverus/Tutisella/blob/main";
  return [
    if (!Page.info.isMobile)
      .row(
        decoration: Decoration(width: .percent(100)),
        contents: [
          .column(
            decoration: Decoration(
              width: .px(300),
              maxWidth: .px(300),
              minWidth: .px(300),
            ),
            contents: [
              .image(
                "/assets/logo.svg",
                width: 70,
                height: 70,
                decoration: Decoration(filter: .grayscale(1)),
              ),
              .strong(
                "Tutisella! | 2026",
                decoration: Decoration(fontSize: .px(20), fontWeight: .bolder),
              ),
            ],
          ),
          .spacer(),
          .column(
            decoration: Decoration(
              width: .px(300),
              maxWidth: .px(300),
              minWidth: .px(300),
            ),
            contents: [
              _menuButton(Lang.get("nav_home"), "/"),
              _menuButton(Lang.get("nav_docs"), "/docs"),
            ],
          ),
          .column(
            decoration: Decoration(
              width: .px(300),
              maxWidth: .px(300),
              minWidth: .px(300),
            ),
            contents: [
              _menuButton(Lang.get("footer_privacy"), "$github/privacy.md"),
              _menuButton(
                Lang.get("footer_open_source"),
                "https://github.com/Welverus/Tutisella",
              ),
              _menuButton(Lang.get("footer_licenses"), "$github/LICENSE"),
            ],
          ),
        ],
      ),
    if (Page.info.isMobile)
      .column(
        gap: .px(20),
        decoration: Decoration(width: .percent(100)),
        contents: [
          .column(
            decoration: Decoration(width: .percent(100)),
            contents: [
              .image(
                "assets/logo.svg",
                width: 70,
                height: 70,
                decoration: Decoration(filter: .grayscale(1)),
              ),
              .strong(
                "Tutisella! | 2026",
                decoration: Decoration(fontSize: .px(20), fontWeight: .bolder),
              ),
            ],
          ),
          .column(
            decoration: Decoration(width: .percent(100)),
            contents: [
              _menuButton(Lang.get("nav_home"), "/"),
              _menuButton(Lang.get("nav_docs"), "/docs"),
            ],
          ),
          .column(
            decoration: Decoration(width: .percent(100)),
            contents: [
              _menuButton(Lang.get("footer_privacy"), "$github/privacy.md"),
              _menuButton(
                Lang.get("footer_open_source"),
                "https://github.com/Welverus/Tutisella",
              ),
              _menuButton(Lang.get("footer_licenses"), "$github/LICENSE"),
            ],
          ),
        ],
      ),
  ];
}
