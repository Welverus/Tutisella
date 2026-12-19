import 'dart:async';

import 'package:tutisella/tutisella.dart';

import 'page_info_server.dart'
    if (dart.library.js_interop) 'page_info_web.dart'
    as page_info_platform;

/// [🇬🇧] Represents a routable web page with layout, theme, SEO, and lifecycle callbacks.
///
/// [🇹🇷] Düzen, tema, SEO ve yaşam döngüsü geri çağrılarıyla yönlendirilebilir bir web sayfasını temsil eder.
///
/// [🇮🇳] लेआउट, थीम, SEO और लाइफसाइकिल कॉलबैक के साथ एक रूट करने योग्य वेब पेज को दर्शाता है।
///
/// Example:
/// ```dart
/// Page(
///   path: "/",
///   builder: (data) => [.h1("Hello Tutisella")],
/// )
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class Page {
  /// [🇬🇧] Route URL path matched by this page (supports dynamic segments like `/docs/:id`).
  ///
  /// [🇹🇷] Bu sayfanın eşleştiği adres yolu (`/docs/:id` gibi dinamik bölümleri destekler).
  ///
  /// [🇮🇳] इस पेज द्वारा मिलान किया जाने वाला रूट URL पथ (`/docs/:id` जैसे डायनामिक पथ सहित)।
  final String path;
  /// [🇬🇧] Builds the list of [Block] widgets rendered as this page's body content.
  ///
  /// [🇹🇷] Sayfanın gövde içeriği olarak çizilecek [Block] listesini oluşturan işlevdir.
  ///
  /// [🇮🇳] इस पेज की मुख्य सामग्री के रूप में रेंडर होने वाले [Block] विजेट्स की सूची बनाता है।
  final List<Block> Function(Map<String, dynamic> data)? builder;
  /// [🇬🇧] Map of `window` DOM event listeners attached while this page is active.
  ///
  /// [🇹🇷] Sayfa etkinken `window` nesnesine bağlanan DOM olay dinleyicileri haritasıdır.
  ///
  /// [🇮🇳] पेज सक्रिय रहने पर `window` से जुड़े DOM इवेंट लिसनर्स का मैप है।
  final Map<String, EventCallback> windowEvents;
  /// [🇬🇧] Map of `document` DOM event listeners attached while this page is active.
  ///
  /// [🇹🇷] Sayfa etkinken `document` nesnesine bağlanan DOM olay dinleyicileri haritasıdır.
  ///
  /// [🇮🇳] पेज सक्रिय रहने पर `document` से जुड़े DOM इवेंट लिसनर्स का मैप है।
  final Map<String, EventCallback> documentEvents;
  /// [🇬🇧] External or local stylesheets, scripts, fonts, and icons injected into `<head>`.
  ///
  /// [🇹🇷] Sayfanın `<head>` bölümüne eklenen harici veya yerel stil, betik, yazı tipi ve simgelerdir.
  ///
  /// [🇮🇳] पेज के `<head>` में जोड़े जाने वाले फ़ॉन्ट, CSS, स्क्रिप्ट और फेविकॉन की सूची है।
  final List<Import>? imports;
  /// [🇬🇧] Sets the default dark or light page theme hint when [theme] does not override it.
  ///
  /// [🇹🇷] [theme] tarafından ezilmediğinde sayfanın varsayılan koyu/açık tema kipini belirler.
  ///
  /// [🇮🇳] जब [theme] इसे ओवरराइड न करे तब पेज का डिफ़ॉल्ट डार्क या लाइट थीम मोड तय करता है।
  final bool? isDarkTheme;
  /// [🇬🇧] Visual theme applied to this page (`null` uses default theme).
  ///
  /// [🇹🇷] Bu sayfaya uygulanan görsel temadır (`null` verilirse varsayılan tema kullanılır).
  ///
  /// [🇮🇳] इस पेज पर लागू होने वाली विज़ुअल थीम है (`null` होने पर डिफ़ॉल्ट थीम चलती है)।
  final TutisellaTheme? theme;
  /// [🇬🇧] Lifecycle callback invoked once after the page is mounted or navigated to on the client.
  ///
  /// [🇹🇷] İstemcide sayfa açıldığında veya sayfaya geçildiğinde çağrılan yaşam döngüsü işlevidir.
  ///
  /// [🇮🇳] क्लाइंट पर पेज खुलने या नेविगेट होने के बाद कॉल होने वाला लाइफसाइकिल कॉलबैक है।
  final FutureOr<void> Function()? pageStarted;
  /// [🇬🇧] Page-level SEO overrides merged on top of the global [Tutisella.init] SEO settings.
  ///
  /// [🇹🇷] Genel [Tutisella.init] SEO ayarlarının üzerine birleştirilen sayfa düzeyi SEO ayarlarıdır.
  ///
  /// [🇮🇳] ग्लोबल [Tutisella.init] SEO सेटिंग्स के ऊपर मर्ज होने वाले पेज-स्तरीय SEO विकल्प हैं।
  final Seo? seo;
  /// [🇬🇧] CSS styling and layout properties applied directly to the page `<body>`.
  ///
  /// [🇹🇷] Doğrudan sayfanın `<body>` öğesine uygulanan CSS stil ve düzen özellikleridir.
  ///
  /// [🇮🇳] पेज के `<body>` एलिमेंट पर सीधे लागू होने वाली CSS स्टाइल और लेआउट सेटिंग्स हैं।
  final Decoration? decoration;
  /// [🇬🇧] Includes this static route in `build/static` output when running in release mode.
  ///
  /// [🇹🇷] Yayın kipinde çalışırken bu statik yolu `build/static` çıktısına dahil eder.
  ///
  /// [🇮🇳] रिलीज़ मोड में चलते समय इस स्टैटिक रूट को `build/static` आउटपुट में शामिल करता है।
  final bool? exportStatic;
  /// [🇬🇧] Enables client-side navigation caching for faster repeat visits to this page.
  ///
  /// [🇹🇷] Bu sayfaya tekrar geçişleri hızlandırmak için istemci önbelleğini açar.
  ///
  /// [🇮🇳] इस पेज पर दोबारा तेज़ नेविगेशन के लिए क्लाइंट-साइड कैशिंग सक्षम करता है।
  final bool cacheEnabled;
  /// [🇬🇧] Allows [Navigator.preloadPage] to fetch and cache this page before navigation.
  ///
  /// [🇹🇷] [Navigator.preloadPage] ile sayfanın önceden yüklenip önbelleğe alınmasına izin verir.
  ///
  /// [🇮🇳] नेविगेशन से पहले [Navigator.preloadPage] द्वारा पेज प्रीलोड और कैश करने की अनुमति देता है।
  final bool preloadEnabled;
  /// [🇬🇧] Duration for which a cached client navigation snapshot remains valid.
  ///
  /// [🇹🇷] İstemcide önbelleğe alınan sayfa kopyasının geçerli kalacağı süredir.
  ///
  /// [🇮🇳] क्लाइंट नेविगेशन कैश स्नैपशॉट के वैध रहने की अवधि है।
  final Duration cacheDuration;
  /// [🇬🇧] Lifecycle callback invoked when navigating away from this page on the client.
  ///
  /// [🇹🇷] İstemcide bu sayfadan çıkıldığında temizlik için çağrılan yaşam döngüsü işlevidir.
  ///
  /// [🇮🇳] क्लाइंट पर इस पेज से बाहर जाते समय सफ़ाई के लिए कॉल होने वाला लाइफसाइकिल कॉलबैक है।
  final FutureOr<void> Function()? pageClosed;
  /// [🇬🇧] Creates a routable [Page] with optional window/document lifecycle event handlers (`onLoad`, `onResize`, `onScroll`, etc.), [theme], [seo], [decoration], caching, and [builder].
  ///
  /// [🇹🇷] İsteğe bağlı pencere/belge olay dinleyicileri (`onLoad`, `onResize`, `onScroll` vb.), [theme], [seo], [decoration], önbellek ve [builder] ile yönlendirilebilir bir [Page] oluşturur.
  ///
  /// [🇮🇳] वैकल्पिक विंडो/डॉक्यूमेंट इवेंट हैंडलर (`onLoad`, `onResize`, `onScroll` आदि), [theme], [seo], [decoration], कैशिंग और [builder] के साथ एक रूट करने योग्य [Page] बनाता है।
  Page({
    required this.path,
    EventCallback? onLoad,
    EventCallback? onUnload,
    EventCallback? onBeforeUnload,
    EventCallback? onResize,
    EventCallback? onFocus,
    EventCallback? onBlur,
    EventCallback? onOnline,
    EventCallback? onOffline,
    EventCallback? onLanguageChange,
    EventCallback? onStorage,
    EventCallback? onHashChange,
    EventCallback? onPopState,
    EventCallback? onPageShow,
    EventCallback? onPageHide,
    EventCallback? onPageSwap,
    EventCallback? onPageReveal,
    EventCallback? onMessage,
    EventCallback? onMessageError,
    EventCallback? onError,
    EventCallback? onUnhandledRejection,
    EventCallback? onRejectionHandled,
    EventCallback? onBeforePrint,
    EventCallback? onAfterPrint,
    EventCallback? onAppInstalled,
    EventCallback? onBeforeInstallPrompt,
    EventCallback? onDeviceMotion,
    EventCallback? onDeviceOrientation,
    EventCallback? onDeviceOrientationAbsolute,
    EventCallback? onOrientationChange,
    EventCallback? onGamepadConnected,
    EventCallback? onGamepadDisconnected,
    EventCallback? onDOMContentLoaded,
    EventCallback? onReadyStateChange,
    EventCallback? onVisibilityChange,
    EventCallback? onFullscreenChange,
    EventCallback? onFullscreenError,
    EventCallback? onPointerLockChange,
    EventCallback? onPointerLockError,
    EventCallback? onSelectionChange,
    EventCallback? onSecurityPolicyViolation,
    EventCallback? onPrerenderingChange,
    EventCallback? onBeforeScriptExecute,
    EventCallback? onAfterScriptExecute,
    EventCallback? onScroll,
    EventCallback? onScrollEnd,
    EventCallback? onScrollSnapChange,
    EventCallback? onScrollSnapChanging,
    Map<String, EventCallback> windowEvents = const {},
    Map<String, EventCallback> documentEvents = const {},
    this.imports = const [],
    this.isDarkTheme = true,
    this.theme = const TutisellaTheme(),
    this.pageStarted,
    this.builder,
    this.seo,
    this.decoration,
    this.exportStatic = false,
    this.cacheEnabled = false,
    this.preloadEnabled = false,
    this.cacheDuration = const Duration(minutes: 5),
    this.pageClosed,
  }) : windowEvents = {
         'load': ?onLoad,
         'unload': ?onUnload,
         'beforeunload': ?onBeforeUnload,
         'resize': ?onResize,
         'focus': ?onFocus,
         'blur': ?onBlur,
         'online': ?onOnline,
         'offline': ?onOffline,
         'languagechange': ?onLanguageChange,
         'storage': ?onStorage,
         'hashchange': ?onHashChange,
         'popstate': ?onPopState,
         'pageshow': ?onPageShow,
         'pagehide': ?onPageHide,
         'pageswap': ?onPageSwap,
         'pagereveal': ?onPageReveal,
         'message': ?onMessage,
         'messageerror': ?onMessageError,
         'error': ?onError,
         'unhandledrejection': ?onUnhandledRejection,
         'rejectionhandled': ?onRejectionHandled,
         'beforeprint': ?onBeforePrint,
         'afterprint': ?onAfterPrint,
         'appinstalled': ?onAppInstalled,
         'beforeinstallprompt': ?onBeforeInstallPrompt,
         'devicemotion': ?onDeviceMotion,
         'deviceorientation': ?onDeviceOrientation,
         'deviceorientationabsolute': ?onDeviceOrientationAbsolute,
         'orientationchange': ?onOrientationChange,
         'gamepadconnected': ?onGamepadConnected,
         'gamepaddisconnected': ?onGamepadDisconnected,
         ...windowEvents,
       },
       documentEvents = {
         'DOMContentLoaded': ?onDOMContentLoaded,
         'readystatechange': ?onReadyStateChange,
         'visibilitychange': ?onVisibilityChange,
         'fullscreenchange': ?onFullscreenChange,
         'fullscreenerror': ?onFullscreenError,
         'pointerlockchange': ?onPointerLockChange,
         'pointerlockerror': ?onPointerLockError,
         'selectionchange': ?onSelectionChange,
         'securitypolicyviolation': ?onSecurityPolicyViolation,
         'prerenderingchange': ?onPrerenderingChange,
         'beforescriptexecute': ?onBeforeScriptExecute,
         'afterscriptexecute': ?onAfterScriptExecute,
         'scroll': ?onScroll,
         'scrollend': ?onScrollEnd,
         'scrollsnapchange': ?onScrollSnapChange,
         'scrollsnapchanging': ?onScrollSnapChanging,
         ...documentEvents,
       };
  bool get isDynamic {
    return path.split("/").any((e) => e.startsWith(":"));
  }

  Map<String, String>? matchPath(String actualPath) {
    final parts = path.split("/");
    final actualParts = actualPath.split("/");
    if (parts.length != actualParts.length) return null;
    final params = <String, String>{};
    for (int i = 0; i < parts.length; i++) {
      final part = parts[i];
      final value = actualParts[i];
      if (part.startsWith(":")) {
        final name = part.substring(1);
        if (name.isEmpty || value.isEmpty || params.containsKey(name)) {
          return null;
        }
        try {
          params[name] = Uri.decodeComponent(value);
        } catch (_) {
          return null;
        }
      } else if (part != value) {
        return null;
      }
    }
    return params;
  }

  /// [🇬🇧] Finds the matching [Page] for a given request [path].
  ///
  /// [🇹🇷] Verilen istek yoluna uyan [Page] nesnesini bulur.
  ///
  /// [🇮🇳] दिए गए अनुरोध पथ से मेल खाने वाला [Page] ढूँढता है।
  ///
  /// Example:
  /// ```dart
  /// final page = Page.find(pages(), "/docs");
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static Page? find(List<Page> pages, String path) {
    for (final page in pages) {
      if (!page.isDynamic && page.path == path) {
        return page;
      }
    }
    if (path == "/" || path == "/404") return null;
    for (final page in pages) {
      if (page.isDynamic && page.matchPath(path) != null) {
        return page;
      }
    }
    return null;
  }

  /// [🇬🇧] Provides reactive screen, browser, URL, and SEO info for the current page.
  ///
  /// [🇹🇷] Geçerli sayfa için tepkisel ekran, tarayıcı, URL ve SEO bilgilerini sunar.
  ///
  /// [🇮🇳] वर्तमान पेज के लिए स्क्रीन, ब्राउज़र, URL और SEO की रिएक्टिव जानकारी प्रदान करता है।
  ///
  /// Example:
  /// ```dart
  /// final isMobile = Page.info.isMobile;
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  static const PageInfo info = PageInfo();
  List<Block> buildContents(
    Map<String, dynamic> data, {
    Seo? effectiveSeo,
    bool staticExport = false,
    bool isDebugMode = false,
    String? actualPath,
  }) {
    return page_info_platform.withPageInfo(
      () => builder?.call(data) ?? <Block>[],
      path: actualPath ?? path,
      seo: effectiveSeo ?? seo ?? const Seo(),
      isStatic: staticExport,
      isDebugMode: isDebugMode,
    );
  }
}
