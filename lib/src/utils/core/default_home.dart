import 'package:tutisella/tutisella.dart';

int count = 0;
String image = "";
String assetImg = "images/logo/tutisella-logo-4096x4096.svg";
Page get defaultHomePage => Page(
  path: "/",
  exportStatic: true,
  pageStarted: () async {
    image = (await getTutisellaAsset(assetImg)) ?? "";
    setState();
  },
  decoration: Decoration(
    display: .flex,
    flexDirection: .column,
    alignItems: .center,
    justifyContent: .center,
    minHeight: .vh(100),
  ),
  builder: (data) {
    return [
      .stack(
        decoration: Decoration(
          display: .flex,
          flexDirection: .column,
          alignItems: .center,
          justifyContent: .center,
          minHeight: .vh(100),
          minWidth: .vw(100),
        ),
        contents: [
          .center(
            decoration: Decoration(
              alignItems: .center,
              justifyContent: .center,
              minHeight: .vh(100),
              minWidth: .vw(100),
            ),
            content: .column(
              mainAlignment: .center,
              crossAlignment: .center,
              contents: [
                .sizedBox(height: 12),
                .strong(
                  count.toString(),
                  decoration: Decoration(fontSize: .px(46)),
                ),
                .h1(
                  "Tutisella Counter!",
                  decoration: Decoration(fontSize: .px(12)),
                ),
                .sizedBox(height: 12),
                .normal(
                  "Click Me Please!",
                  attirbutes: Attirbutes(
                    onClick: HtmlOnClick((details) {
                      count++;
                      setState();
                    }),
                  ),
                ),

                .sizedBox(height: 12),
                .column(
                  decoration: Decoration(fontSize: .px(16)),
                  contents: [
                    .rich(
                      contents: [
                        .span("Bu örnek bir "),
                        .span(
                          "Tutisella!",
                          decoration: Decoration(
                            fontWeight: .bold,
                            gradient: .linear([
                              Color(0x0735C9),
                              Color(0x008AF5),
                              Color(0x00E8C6),
                            ], angle: 135),
                          ),
                        ),
                        .span(" sayfasıdır."),
                      ],
                    ),
                    .p(
                      "Bu sayfayı kaldırmak için '/' rotasına bir sayfa tasarlayın!",
                      decoration: Decoration(fontSize: .px(12)),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (image.isNotEmpty)
            .positioned(
              content: .column(
                decoration: Decoration(opacity: .number(0.9)),
                contents: [
                  .image(image, width: 40, height: 40),
                  .strong(
                    "Tutisella!",
                    decoration: Decoration(
                      fontSize: .px(12),
                      gradient: .linear([
                        Color(0x0735C9),
                        Color(0x008AF5),
                        Color(0x00E8C6),
                      ], angle: 135),
                    ),
                  ),
                ],
              ),
              bottom: 20,
              right: 20,
            ),
        ],
      ),
    ];
  },
);
