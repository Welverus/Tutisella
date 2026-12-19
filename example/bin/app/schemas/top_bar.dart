import 'package:tutisella/tutisella.dart';

import '../../constants/country.dart';

String? hoveredPath;
Block _item(
  int page, {
  required String name,
  required int thisPage,
  required String path,
}) {
  return .strong(
    name,
    decoration: Decoration(
      color: thisPage == page
          ? hoveredPath == path
                ? Colors.paleTurquoise
                : Colors.turquoise
          : hoveredPath == path
          ? Colors.darkTurquoise
          : Colors.white,
      cursor: .pointer,
    ),
    attributes: Attributes(
      onMouseEnter: HtmlOnMouseEnter((details) {
        hoveredPath = path;
        setState();
        Navigator.preloadPage(path);
      }),
      onMouseLeave: HtmlOnMouseLeave((details) {
        hoveredPath = null;
        setState();
      }),
      onClick: HtmlOnClick((details) {
        Navigator.goPage(path);
      }),
    ),
  );
}

Block topBar({required int page, required PageInfo info}) {
  if (info.isMobile) {
    return .row(
      decoration: Decoration(padding: .px(20), width: .vw(100)),
      contents: [
        .h1(
          "Tutisella!",
          decoration: Decoration(
            gradient: .linear([Colors.turquoise, Colors.white], angle: 100),
          ),
        ),
        .row(
          isExpanded: true,
          mainAlignment: .end,
          contents: [
            .icon(
              Icons.list,
              size: 28,
              onClick: (details) {
                showDialog(
                  content: .column(
                    mainAlignment: .center,
                    crossAlignment: .center,
                    gap: .px(14),
                    decoration: Decoration(
                      scrollBar: ScrollBar(visible: false),
                      overflowX: .hidden,
                      overflowY: .auto,
                      width: .vw(90),
                      padding: .px(28),
                      backgroundColor: Color.rgba(18, 18, 18, 0.8),
                      backdropFilter: .blur(12),
                      borderRadius: .px(16),
                      border: .of(color: Color(0x262626), width: 1),
                    ),
                    contents: [
                      .h1(
                        "Tutisella!",
                        decoration: Decoration(
                          gradient: .linear([
                            Colors.turquoise,
                            Colors.white,
                          ], angle: 100),
                        ),
                      ),
                      _item(
                        page,
                        path: "/",
                        name: Lang.get("nav_home"),
                        thisPage: 0,
                      ),
                      _item(
                        page,
                        path: "/docs",
                        name: Lang.get("nav_docs"),
                        thisPage: 1,
                      ),

                      _item(
                        page,
                        path: "/welverus",
                        name: "Welverus",
                        thisPage: 3,
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ],
    );
  }
  return .row(
    decoration: Decoration(padding: .px(20), width: .vw(100)),
    contents: [
      .h1(
        "Tutisella!",
        decoration: Decoration(
          gradient: .linear([Colors.turquoise, Colors.white], angle: 100),
        ),
      ),
      .row(
        isExpanded: true,
        mainAlignment: .end,
        gap: .px(16),
        contents: [
          _item(page, path: "/", name: Lang.get("nav_home"), thisPage: 0),
          _item(page, path: "/docs", name: Lang.get("nav_docs"), thisPage: 1),
          _item(page, path: "/welverus", name: "Welverus", thisPage: 3),
          .row(
            gap: .px(12),
            contents: [
              .icon(Icons.githubLogo),
              .strong(
                langFlags[Lang.current] ?? "🏴‍☠️",
                decoration: Decoration(cursor: .pointer),
                attributes: Attributes(
                  onClick: HtmlOnClick((details) {
                    showModal(
                      decoration: Decoration(
                        alignSelf: .center,
                        width: .pxResponsive(
                          isDesktop: 500,
                          isMobile: Page.info.width * 0.9,
                          isTablet: 500,
                        ),
                      ),
                      title: "Bayrak Seç",
                      buttons: [
                        ...getCountryNames().map((e) {
                          return modalButton(
                            e,
                            onTap: () async {
                              await Lang.set(getLangCode(e) ?? Lang.current);
                            },
                          );
                        }),
                      ],
                    );
                  }),
                ),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
