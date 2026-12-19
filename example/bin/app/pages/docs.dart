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
          "Tutisella! Dökümanlarına Hoş Geldin!",
          decoration: Decoration(textAlign: .center, fontWeight: .bolder),
        ),
        .p(
          "Tutisella!'yı en iyi şekilde anlamanız ve kullanmanız için detaylı bir döküman hazırladık. Hadi başlayalım!",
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
                "Ben bir insanım",
                "Ben bir insanım ve bu dökümanı okumak için inanılmaz uzun bir vaktim var. Bu yüzden bana tüm dökümanları ver!",
                "/docs/human",
              ),
              _selectCard(
                Icons.robot,
                "Ben bir yapay zekayım",
                "Ben bir AI'ım ve çok fazla hata yapacağım. Hata yapmamam için inanılmaz hızlı bir paket kursuna ihtiyacım var.",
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
                "Ben bir insanım",
                "Ben bir insanım ve bu dökümanı okumak için inanılmaz uzun bir vaktim var. Bu yüzden bana tüm dökümanları ver!",
                "/docs/human",
              ),
              _selectCard(
                Icons.robot,
                "Ben bir yapay zekayım",
                "Ben bir AI'ım ve çok fazla hata yapacağım. Hata yapmamam için inanılmaz hızlı bir paket kursuna ihtiyacım var.",
                "/docs/for-ai",
              ),
            ],
          ),

        .sizedBox(height: 22),
        .h2("Gerçekten bir AI mısın?"),
        .p(
          "Öncelikle 'Ben bir yapay zekayım' butonuna tıkla ve orada sana verdiğimiz talimatları oku ve uygula. Eğer oradaki açıklamalar yetersiz gelirse (zannetmiyorum tabii ama öyle olursa) insanlar için olan metinleri okuyabilirsin. Orada detaylı bir klavuz bulabilirsin.",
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
        "Devam Et",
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
