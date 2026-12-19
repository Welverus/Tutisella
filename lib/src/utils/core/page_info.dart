import 'page_info_server.dart'
    if (dart.library.js_interop) 'page_info_web.dart'
    as platform;

/// [🇬🇧] Exposes reactive viewport, device, browser, environment, and URL details via [Page.info].
///
/// [🇹🇷] [Page.info] üzerinden ekran boyutu, cihaz, tarayıcı, ortam ve URL bilgilerini sunar.
///
/// [🇮🇳] [Page.info] के माध्यम से स्क्रीन आकार, डिवाइस, ब्राउज़र, एनवायरनमेंट और URL की जानकारी देता है।
///
/// Example:
/// ```dart
/// if (Page.info.isMobile) {
///   print(Page.info.width);
/// }
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class PageInfo {
  const PageInfo();
  int get width => platform.readInfo("screen:width") as int;
  int get height => platform.readInfo("screen:height") as int;
  int get screenWidth => platform.readInfo("screen:screenWidth") as int;
  int get screenHeight => platform.readInfo("screen:screenHeight") as int;
  double get devicePixelRatio =>
      platform.readInfo("screen:pixelRatio") as double;
  bool get isMobile => platform.readInfo("screen:mobile") as bool;
  bool get isTablet => platform.readInfo("screen:tablet") as bool;
  bool get isDesktop => platform.readInfo("screen:desktop") as bool;
  bool get isLandscape => platform.readInfo("screen:landscape") as bool;
  bool get isPortrait => platform.readInfo("screen:portrait") as bool;
  bool get isTouch => platform.readInfo("screen:touch") as bool;
  bool get prefersDarkMode => platform.readInfo("media:dark") as bool;
  bool get prefersReducedMotion => platform.readInfo("media:reduced") as bool;
  bool get isOnline => platform.readInfo("browser:online") as bool;
  bool get isVisible => platform.readInfo("browser:visible") as bool;
  bool get isFocused => platform.readInfo("browser:focused") as bool;
  String get language => platform.readInfo("browser:language") as String;
  String get userAgent => platform.readInfo("browser:userAgent") as String;
  bool get isBrowser => platform.readInfo("environment:browser") as bool;
  bool get isStatic => platform.readInfo("environment:static") as bool;
  bool get isDebugMode => platform.readInfo("environment:debug") as bool;
  String get url => platform.readInfo("url:href") as String;
  String get path => platform.readInfo("url:path") as String;
  String get origin => platform.readInfo("url:origin") as String;
  String get host => platform.readInfo("url:host") as String;
  String get hash => platform.readInfo("url:hash") as String;
  String get query => platform.readInfo("url:query") as String;
  Uri get uri => Uri.parse(url);
  Map<String, String> get queryParameters => Uri(query: query).queryParameters;
  Map<String, List<String>> get queryParametersAll =>
      Uri(query: query).queryParametersAll;
  PageSeoInfo get seo => const PageSeoInfo();
}

/// [🇬🇧] Provides read access to SEO meta, Open Graph, and link tags of the active page.
///
/// [🇹🇷] Etkin sayfanın SEO meta, Open Graph ve bağlantı etiketlerine okuma erişimi sağlar.
///
/// [🇮🇳] सक्रिय पेज के SEO मेटा, Open Graph और लिंक टैग पढ़ने की सुविधा देता है।
///
/// Example:
/// ```dart
/// final title = Page.info.seo.title;
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class PageSeoInfo {
  const PageSeoInfo();
  String? get title => platform.readInfo("seo:title") as String?;
  String? get language => platform.readInfo("seo:language") as String?;
  String? get description => meta("description");
  String? get author => meta("author");
  String? get publisher => meta("publisher");
  String? get copyright => meta("copyright");
  String? get generator => meta("generator");
  String? get applicationName => meta("application-name");
  String? get themeColor => meta("theme-color");
  String? get robots => meta("robots");
  String? get canonical => link("canonical");
  String? get favicon => link("icon");
  String? get manifest => link("manifest");
  String? get siteName => property("og:site_name");
  String? get ogTitle => property("og:title");
  String? get ogDescription => property("og:description");
  String? get ogImage => property("og:image");
  String? get twitterTitle => meta("twitter:title");
  String? get twitterImage => meta("twitter:image");
  List<String> get keywords => (meta("keywords") ?? "")
      .split(",")
      .map((value) => value.trim())
      .where((value) => value.isNotEmpty)
      .toList();
  bool get noIndex {
    final rules = (robots ?? "").toLowerCase().split(",");
    return rules.any((rule) => const {"noindex", "none"}.contains(rule.trim()));
  }

  String? meta(String name) => platform.readInfo("seo:meta:$name") as String?;
  String? property(String name) =>
      platform.readInfo("seo:property:$name") as String?;
  String? link(String name) => platform.readInfo("seo:link:$name") as String?;
}
