import 'dart:convert';

import '../helpers/print.dart' as log;
import '../lang/lang_core.dart';

/// [🇬🇧] Configures metadata, Open Graph, Twitter cards, sitemap, and robots rules for a site or page.
///
/// [🇹🇷] Site veya sayfa için üst veri, Open Graph, Twitter kartları, site haritası ve robot kurallarını ayarlar.
///
/// [🇮🇳] साइट या पेज के लिए मेटाडेटा, Open Graph, Twitter कार्ड, साइटमैप और रोबोट नियम सेट करता है।
///
/// Example:
/// ```dart
/// const Seo(title: "My App", description: "Built with Tutisella")
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class Seo {
  /// [🇬🇧] Base origin URL of the site used for canonical links, `sitemap.xml`, and `robots.txt`.
  ///
  /// [🇹🇷] Kanonik bağlantılar, `sitemap.xml` ve `robots.txt` için kullanılan temel site adresidir.
  ///
  /// [🇮🇳] कैनोनिकल लिंक, `sitemap.xml` और `robots.txt` के लिए उपयोग होने वाला साइट का मुख्य URL है।
  final String? siteUrl;
  /// [🇬🇧] Human-readable site name emitted as `og:site_name`.
  ///
  /// [🇹🇷] `og:site_name` etiketi olarak çıktı verilen site adıdır.
  ///
  /// [🇮🇳] `og:site_name` टैग के रूप में जोड़ा जाने वाला साइट का नाम है।
  final String? siteName;
  /// [🇬🇧] Document `<title>` and fallback social share title.
  ///
  /// [🇹🇷] Belge `<title>` başlığı ve yedek sosyal paylaşım başlığıdır.
  ///
  /// [🇮🇳] पेज `<title>` और फ़ॉलबैक सोशल शेयर शीर्षक है।
  final String? title;
  /// [🇬🇧] Meta description summary shown in search results and social previews.
  ///
  /// [🇹🇷] Arama sonuçlarında ve sosyal önizlemelerde gösterilen meta açıklamasıdır.
  ///
  /// [🇮🇳] खोज परिणामों और सोशल पूर्वावलोकन में दिखने वाला मेटा विवरण है।
  final String? description;
  /// [🇬🇧] Primary `<html lang="...">` language attribute for the page.
  ///
  /// [🇹🇷] Sayfa için birincil `<html lang="...">` dil niteliğidir.
  ///
  /// [🇮🇳] पेज के लिए मुख्य `<html lang="...">` भाषा कोड है।
  final String? language;
  /// [🇬🇧] Locale string (such as `"tr_TR"` or `"en_US"`) emitted as `og:locale`.
  ///
  /// [🇹🇷] `og:locale` olarak eklenen yerel ayar kodudur (`"tr_TR"` veya `"en_US"` gibi).
  ///
  /// [🇮🇳] `og:locale` के रूप में जोड़ा जाने वाला लोकेल कोड (`"tr_TR"` या `"en_US"`) है।
  final String? locale;
  /// [🇬🇧] Content author emitted in `<meta name="author">`.
  ///
  /// [🇹🇷] `<meta name="author">` etiketine yazılan yazar bilgisidir.
  ///
  /// [🇮🇳] `<meta name="author">` में दिया जाने वाला लेखक का नाम है।
  final String? author;
  /// [🇬🇧] Publisher name emitted in `<meta name="publisher">`.
  ///
  /// [🇹🇷] `<meta name="publisher">` etiketine yazılan yayıncı adıdır.
  ///
  /// [🇮🇳] `<meta name="publisher">` में दिया जाने वाला प्रकाशक का नाम है।
  final String? publisher;
  /// [🇬🇧] Copyright notice emitted in `<meta name="copyright">`.
  ///
  /// [🇹🇷] `<meta name="copyright">` etiketine yazılan telif hakkı metnidir.
  ///
  /// [🇮🇳] `<meta name="copyright">` में दी जाने वाली कॉपीराइट सूचना है।
  final String? copyright;
  /// [🇬🇧] Framework or tool name emitted in `<meta name="generator">`.
  ///
  /// [🇹🇷] `<meta name="generator">` etiketine yazılan üretici adıdır.
  ///
  /// [🇮🇳] `<meta name="generator">` में दिया जाने वाला जेनरेटर नाम है।
  final String? generator;
  /// [🇬🇧] Application name emitted in `<meta name="application-name">`.
  ///
  /// [🇹🇷] `<meta name="application-name">` etiketine yazılan uygulama adıdır.
  ///
  /// [🇮🇳] `<meta name="application-name">` में दिया जाने वाला एप्लिकेशन नाम है।
  final String? applicationName;
  /// [🇬🇧] Keyword list emitted in `<meta name="keywords">`.
  ///
  /// [🇹🇷] `<meta name="keywords">` etiketine yazılan anahtar sözcük listesidir.
  ///
  /// [🇮🇳] `<meta name="keywords">` में जोड़े जाने वाले कीवर्ड्स की सूची है।
  final List<String>? keywords;
  /// [🇬🇧] Canonical URL emitted as `<link rel="canonical">`.
  ///
  /// [🇹🇷] `<link rel="canonical">` olarak eklenen kanonik adrestir.
  ///
  /// [🇮🇳] `<link rel="canonical">` के रूप में जोड़ा जाने वाला कैनोनिकल URL है।
  final String? canonical;
  /// [🇬🇧] Adds `noindex` directive telling search engines not to index this page.
  ///
  /// [🇹🇷] Arama motorlarının bu sayfayı dizine eklememesi için `noindex` yönergesi ekler.
  ///
  /// [🇮🇳] सर्च इंजन को इस पेज को इंडेक्स न करने के लिए `noindex` निर्देश जोड़ता है।
  final bool? noIndex;
  /// [🇬🇧] Adds `nofollow` directive telling crawlers not to follow links on this page.
  ///
  /// [🇹🇷] Tarayıcıların bu sayfadaki bağlantıları izlememesi için `nofollow` yönergesi ekler.
  ///
  /// [🇮🇳] क्रॉलर्स को इस पेज के लिंक फ़ॉलो न करने के लिए `nofollow` निर्देश जोड़ता है।
  final bool? noFollow;
  /// [🇬🇧] Adds `noarchive` directive preventing cached search snapshots.
  ///
  /// [🇹🇷] Arama motorlarının sayfanın önbellek kopyasını saklamaması için `noarchive` ekler.
  ///
  /// [🇮🇳] कैश किए गए स्नैपशॉट रोकने के लिए `noarchive` निर्देश जोड़ता है।
  final bool? noArchive;
  /// [🇬🇧] Adds `nosnippet` directive hiding text snippets in search results.
  ///
  /// [🇹🇷] Arama sonuçlarında metin özeti gösterilmemesi için `nosnippet` ekler.
  ///
  /// [🇮🇳] खोज परिणामों में टेक्स्ट स्निपेट छिपाने के लिए `nosnippet` जोड़ता है।
  final bool? noSnippet;
  /// [🇬🇧] Adds `notranslate` directive disabling automatic search engine translation.
  ///
  /// [🇹🇷] Otomatik arama motoru çevirisini kapatmak için `notranslate` yönergesi ekler.
  ///
  /// [🇮🇳] स्वचालित अनुवाद अक्षम करने के लिए `notranslate` निर्देश जोड़ता है।
  final bool? noTranslate;
  /// [🇬🇧] Adds `noimageindex` directive preventing image indexing on this page.
  ///
  /// [🇹🇷] Bu sayfadaki görsellerin dizine eklenmesini engellemek için `noimageindex` ekler.
  ///
  /// [🇮🇳] इस पेज की छवियों को इंडेक्स होने से रोकने के लिए `noimageindex` जोड़ता है।
  final bool? noImageIndex;
  /// [🇬🇧] Adds `indexifembedded` allowing indexing when embedded via iframe.
  ///
  /// [🇹🇷] `iframe` içinde gömülü olduğunda dizine eklemeye izin veren `indexifembedded` ekler.
  ///
  /// [🇮🇳] iframe के माध्यम से एम्बेड होने पर इंडेक्सिंग की अनुमति के लिए `indexifembedded` जोड़ता है।
  final bool? indexIfEmbedded;
  /// [🇬🇧] Maximum snippet character length (`max-snippet`) allowed in search results.
  ///
  /// [🇹🇷] Arama sonuçlarında izin verilen en fazla özet karakter sayısıdır (`max-snippet`).
  ///
  /// [🇮🇳] खोज परिणामों में अनुमत अधिकतम स्निपेट अक्षर लंबाई (`max-snippet`) है।
  final int? maxSnippet;
  /// [🇬🇧] Maximum video preview duration in seconds (`max-video-preview`).
  ///
  /// [🇹🇷] Saniye cinsinden en fazla video önizleme süresidir (`max-video-preview`).
  ///
  /// [🇮🇳] सेकंड में अधिकतम वीडियो पूर्वावलोकन अवधि (`max-video-preview`) है।
  final int? maxVideoPreview;
  /// [🇬🇧] Maximum image preview size directive (`none`, `standard`, or `large`).
  ///
  /// [🇹🇷] En fazla görsel önizleme boyutu yönergesidir (`none`, `standard` veya `large`).
  ///
  /// [🇮🇳] अधिकतम छवि पूर्वावलोकन आकार निर्देश (`none`, `standard` या `large`) है।
  final String? maxImagePreview;
  /// [🇬🇧] Date/time string after which the page should leave search indexes (`unavailable_after`).
  ///
  /// [🇹🇷] Sayfanın dizinden çıkarılacağı tarih/saat bilgisidir (`unavailable_after`).
  ///
  /// [🇮🇳] वह दिनांक/समय जिसके बाद पेज को इंडेक्स से हटाया जाए (`unavailable_after`)।
  final String? unavailableAfter;
  /// [🇬🇧] Primary favicon URL emitted as `<link rel="icon">`.
  ///
  /// [🇹🇷] `<link rel="icon">` olarak eklenen ana site simgesi adresidir.
  ///
  /// [🇮🇳] `<link rel="icon">` के रूप में जोड़ा जाने वाला मुख्य फेविकॉन URL है।
  final String? favicon;
  /// [🇬🇧] MIME type of [favicon], such as `"image/svg+xml"` or `"image/png"`.
  ///
  /// [🇹🇷] [favicon] simgesinin MIME türüdür (`"image/svg+xml"` veya `"image/png"` gibi).
  ///
  /// [🇮🇳] [favicon] का MIME प्रकार (`"image/svg+xml"` या `"image/png"`) है।
  final String? faviconType;
  /// [🇬🇧] Size attribute for [favicon], such as `"32x32"` or `"any"`.
  ///
  /// [🇹🇷] [favicon] simgesinin boyut bilgisidir (`"32x32"` veya `"any"` gibi).
  ///
  /// [🇮🇳] [favicon] के लिए आकार मान (`"32x32"` या `"any"`) है।
  final String? faviconSizes;
  /// [🇬🇧] Apple touch icon URL emitted as `<link rel="apple-touch-icon">`.
  ///
  /// [🇹🇷] `<link rel="apple-touch-icon">` olarak eklenen Apple dokunmatik simge adresidir.
  ///
  /// [🇮🇳] `<link rel="apple-touch-icon">` के लिए Apple टच आइकन URL है।
  final String? appleTouchIcon;
  /// [🇬🇧] Safari pinned-tab SVG mask icon URL (`<link rel="mask-icon">`).
  ///
  /// [🇹🇷] Safari sabit sekme SVG maske simge adresidir (`<link rel="mask-icon">`).
  ///
  /// [🇮🇳] Safari पिन-टैब SVG मास्क आइकन URL (`<link rel="mask-icon">`) है।
  final String? maskIcon;
  /// [🇬🇧] Color attribute applied to Safari [maskIcon].
  ///
  /// [🇹🇷] Safari [maskIcon] simgesine uygulanan renk değeridir.
  ///
  /// [🇮🇳] Safari [maskIcon] पर लागू होने वाला रंग मान है।
  final String? maskIconColor;
  /// [🇬🇧] Web app manifest URL emitted as `<link rel="manifest">`.
  ///
  /// [🇹🇷] `<link rel="manifest">` olarak eklenen web uygulama bildirim dosyası adresidir.
  ///
  /// [🇮🇳] `<link rel="manifest">` के रूप में जोड़ा जाने वाला वेब मैनिफ़ेस्ट URL है।
  final String? manifest;
  /// [🇬🇧] Browser UI tint color emitted as `<meta name="theme-color">`.
  ///
  /// [🇹🇷] `<meta name="theme-color">` olarak eklenen tarayıcı tema rengidir.
  ///
  /// [🇮🇳] `<meta name="theme-color">` में दिया जाने वाला ब्राउज़र थीम रंग है।
  final String? themeColor;
  /// [🇬🇧] Open Graph share title (`og:title`).
  ///
  /// [🇹🇷] Open Graph paylaşım başlığıdır (`og:title`).
  ///
  /// [🇮🇳] Open Graph शेयर शीर्षक (`og:title`) है।
  final String? ogTitle;
  /// [🇬🇧] Open Graph share description (`og:description`).
  ///
  /// [🇹🇷] Open Graph paylaşım açıklamasıdır (`og:description`).
  ///
  /// [🇮🇳] Open Graph शेयर विवरण (`og:description`) है।
  final String? ogDescription;
  /// [🇬🇧] Open Graph object type (`og:type`), e.g. `"website"` or `"article"`.
  ///
  /// [🇹🇷] Open Graph içerik türüdür (`og:type`, örn. `"website"` veya `"article"`).
  ///
  /// [🇮🇳] Open Graph प्रकार (`og:type`, जैसे `"website"` या `"article"`) है।
  final String? ogType;
  /// [🇬🇧] Open Graph preview image URL (`og:image`).
  ///
  /// [🇹🇷] Open Graph önizleme görsel adresidir (`og:image`).
  ///
  /// [🇮🇳] Open Graph पूर्वावलोकन छवि URL (`og:image`) है।
  final String? ogImage;
  /// [🇬🇧] Alternative text describing [ogImage] (`og:image:alt`).
  ///
  /// [🇹🇷] [ogImage] görselini açıklayan alternatif metindir (`og:image:alt`).
  ///
  /// [🇮🇳] [ogImage] का वर्णन करने वाला वैकल्पिक टेक्स्ट (`og:image:alt`) है।
  final String? ogImageAlt;
  /// [🇬🇧] MIME type of [ogImage] (`og:image:type`).
  ///
  /// [🇹🇷] [ogImage] görselinin MIME türüdür (`og:image:type`).
  ///
  /// [🇮🇳] [ogImage] का MIME प्रकार (`og:image:type`) है।
  final String? ogImageType;
  /// [🇬🇧] Pixel width of [ogImage] (`og:image:width`).
  ///
  /// [🇹🇷] [ogImage] görselinin piksel genişliğidir (`og:image:width`).
  ///
  /// [🇮🇳] [ogImage] की पिक्सेल चौड़ाई (`og:image:width`) है।
  final int? ogImageWidth;
  /// [🇬🇧] Pixel height of [ogImage] (`og:image:height`).
  ///
  /// [🇹🇷] [ogImage] görselinin piksel yüksekliğidir (`og:image:height`).
  ///
  /// [🇮🇳] [ogImage] की पिक्सेल ऊँचाई (`og:image:height`) है।
  final int? ogImageHeight;
  /// [🇬🇧] Open Graph video URL (`og:video`).
  ///
  /// [🇹🇷] Open Graph video adresidir (`og:video`).
  ///
  /// [🇮🇳] Open Graph वीडियो URL (`og:video`) है।
  final String? ogVideo;
  /// [🇬🇧] Open Graph audio URL (`og:audio`).
  ///
  /// [🇹🇷] Open Graph ses adresidir (`og:audio`).
  ///
  /// [🇮🇳] Open Graph ऑडियो URL (`og:audio`) है।
  final String? ogAudio;
  /// [🇬🇧] Twitter card layout type (`twitter:card`), e.g. `"summary_large_image"`.
  ///
  /// [🇹🇷] Twitter kart türüdür (`twitter:card`, örn. `"summary_large_image"`).
  ///
  /// [🇮🇳] Twitter कार्ड प्रकार (`twitter:card`, जैसे `"summary_large_image"`) है।
  final String? twitterCard;
  /// [🇬🇧] Twitter share title (`twitter:title`).
  ///
  /// [🇹🇷] Twitter paylaşım başlığıdır (`twitter:title`).
  ///
  /// [🇮🇳] Twitter शेयर शीर्षक (`twitter:title`) है।
  final String? twitterTitle;
  /// [🇬🇧] Twitter share description (`twitter:description`).
  ///
  /// [🇹🇷] Twitter paylaşım açıklamasıdır (`twitter:description`).
  ///
  /// [🇮🇳] Twitter शेयर विवरण (`twitter:description`) है।
  final String? twitterDescription;
  /// [🇬🇧] Twitter preview image URL (`twitter:image`).
  ///
  /// [🇹🇷] Twitter önizleme görsel adresidir (`twitter:image`).
  ///
  /// [🇮🇳] Twitter पूर्वावलोकन छवि URL (`twitter:image`) है।
  final String? twitterImage;
  /// [🇬🇧] Alternative text describing [twitterImage] (`twitter:image:alt`).
  ///
  /// [🇹🇷] [twitterImage] görselini açıklayan alternatif metindir (`twitter:image:alt`).
  ///
  /// [🇮🇳] [twitterImage] का वर्णन करने वाला वैकल्पिक टेक्स्ट (`twitter:image:alt`) है।
  final String? twitterImageAlt;
  /// [🇬🇧] Site Twitter `@username` handle (`twitter:site`).
  ///
  /// [🇹🇷] Siteye ait Twitter `@kullaniciadi` bilgisidir (`twitter:site`).
  ///
  /// [🇮🇳] साइट का Twitter `@username` हैंडल (`twitter:site`) है।
  final String? twitterSite;
  /// [🇬🇧] Content creator Twitter `@username` handle (`twitter:creator`).
  ///
  /// [🇹🇷] İçerik üreticisinin Twitter `@kullaniciadi` bilgisidir (`twitter:creator`).
  ///
  /// [🇮🇳] सामग्री निर्माता का Twitter `@username` हैंडल (`twitter:creator`) है।
  final String? twitterCreator;
  /// [🇬🇧] Google Search Console verification token (`google-site-verification`).
  ///
  /// [🇹🇷] Google Search Console doğrulama kodudur (`google-site-verification`).
  ///
  /// [🇮🇳] Google Search Console सत्यापन टोकन (`google-site-verification`) है।
  final String? googleVerification;
  /// [🇬🇧] Bing Webmaster verification token (`msvalidate.01`).
  ///
  /// [🇹🇷] Bing Webmaster doğrulama kodudur (`msvalidate.01`).
  ///
  /// [🇮🇳] Bing Webmaster सत्यापन टोकन (`msvalidate.01`) है।
  final String? bingVerification;
  /// [🇬🇧] Yandex Webmaster verification token (`yandex-verification`).
  ///
  /// [🇹🇷] Yandex Webmaster doğrulama kodudur (`yandex-verification`).
  ///
  /// [🇮🇳] Yandex Webmaster सत्यापन टोकन (`yandex-verification`) है।
  final String? yandexVerification;
  /// [🇬🇧] Facebook domain verification token (`facebook-domain-verification`).
  ///
  /// [🇹🇷] Facebook alan adı doğrulama kodudur (`facebook-domain-verification`).
  ///
  /// [🇮🇳] Facebook डोमेन सत्यापन टोकन (`facebook-domain-verification`) है।
  final String? facebookVerification;
  /// [🇬🇧] Pinterest domain verification token (`p:domain_verify`).
  ///
  /// [🇹🇷] Pinterest alan adı doğrulama kodudur (`p:domain_verify`).
  ///
  /// [🇮🇳] Pinterest डोमेन सत्यापन टोकन (`p:domain_verify`) है।
  final String? pinterestVerification;
  /// [🇬🇧] Controls whether this page is included in the generated `sitemap.xml`.
  ///
  /// [🇹🇷] Bu sayfanın üretilen `sitemap.xml` dosyasına dahil edilip edilmeyeceğini belirler.
  ///
  /// [🇮🇳] यह पेज जनरेट किए गए `sitemap.xml` में शामिल हो या नहीं, यह तय करता है।
  final bool? includeInSitemap;
  /// [🇬🇧] Last modification timestamp emitted in `sitemap.xml` `<lastmod>`.
  ///
  /// [🇹🇷] `sitemap.xml` içindeki `<lastmod>` son güncelleme tarihidir.
  ///
  /// [🇮🇳] `sitemap.xml` `<lastmod>` में जोड़ा जाने वाला अंतिम संशोधन समय है।
  final DateTime? lastModified;
  /// [🇬🇧] Path patterns listed under `Allow:` in the generated `robots.txt`.
  ///
  /// [🇹🇷] Üretilen `robots.txt` içinde `Allow:` altına yazılan yol desenleridir.
  ///
  /// [🇮🇳] जनरेट किए गए `robots.txt` में `Allow:` के अंतर्गत दिए गए पथ पैटर्न हैं।
  final List<String>? robotsAllow;
  /// [🇬🇧] Path patterns listed under `Disallow:` in the generated `robots.txt`.
  ///
  /// [🇹🇷] Üretilen `robots.txt` içinde `Disallow:` altına yazılan yol desenleridir.
  ///
  /// [🇮🇳] जनरेट किए गए `robots.txt` में `Disallow:` के अंतर्गत दिए गए पथ पैटर्न हैं।
  final List<String>? robotsDisallow;
  /// [🇬🇧] Custom robot directives merged into `<meta name="robots">`.
  ///
  /// [🇹🇷] `<meta name="robots">` içine birleştirilen özel robot yönergeleridir.
  ///
  /// [🇮🇳] `<meta name="robots">` में मर्ज किए जाने वाले कस्टम रोबोट निर्देश हैं।
  final List<String>? robotsDirectives;
  /// [🇬🇧] Structured data objects rendered as `<script type="application/ld+json">`.
  ///
  /// [🇹🇷] `<script type="application/ld+json">` olarak eklenen yapısal veri nesneleridir.
  ///
  /// [🇮🇳] `<script type="application/ld+json">` के रूप में जोड़े जाने वाले स्ट्रक्चर्ड डेटा ऑब्जेक्ट्स हैं।
  final List<Map<String, dynamic>>? jsonLd;
  /// [🇬🇧] Additional size-to-URL favicon entries rendered as `<link rel="icon">`.
  ///
  /// [🇹🇷] `<link rel="icon">` olarak eklenen boyut-adres eşlemeli ek site simgeleridir.
  ///
  /// [🇮🇳] `<link rel="icon">` के रूप में जोड़े जाने वाले अतिरिक्त आकार-से-URL फेविकॉन हैं।
  final Map<String, String> favicons;
  /// [🇬🇧] Locale-to-URL map rendered as `<link rel="alternate" hreflang="...">`.
  ///
  /// [🇹🇷] `<link rel="alternate" hreflang="...">` olarak eklenen dil-adres eşlemesidir.
  ///
  /// [🇮🇳] `<link rel="alternate" hreflang="...">` के रूप में जोड़ा जाने वाला भाषा-URL मैप है।
  final Map<String, String> alternateLanguages;
  /// [🇬🇧] Bot-specific `<meta name="..." content="...">` overrides.
  ///
  /// [🇹🇷] Arama botlarına özel `<meta name="..." content="...">` kurallarıdır.
  ///
  /// [🇮🇳] बॉट-विशिष्ट `<meta name="..." content="...">` नियम हैं।
  final Map<String, String> botRules;
  /// [🇬🇧] Additional custom `<meta name="..." content="...">` tags.
  ///
  /// [🇹🇷] Ek özel `<meta name="..." content="...">` etiketleridir.
  ///
  /// [🇮🇳] अतिरिक्त कस्टम `<meta name="..." content="...">` टैग हैं।
  final Map<String, String> meta;
  /// [🇬🇧] Additional custom Open Graph `<meta property="..." content="...">` entries.
  ///
  /// [🇹🇷] Ek özel Open Graph `<meta property="..." content="...">` etiketleridir.
  ///
  /// [🇮🇳] अतिरिक्त कस्टम Open Graph `<meta property="..." content="...">` टैग हैं।
  final Map<String, String> openGraph;
  /// [🇬🇧] Additional custom Twitter `<meta name="..." content="...">` entries.
  ///
  /// [🇹🇷] Ek özel Twitter `<meta name="..." content="...">` etiketleridir.
  ///
  /// [🇮🇳] अतिरिक्त कस्टम Twitter `<meta name="..." content="...">` टैग हैं।
  final Map<String, String> twitter;
  const Seo({
    this.siteUrl,
    this.siteName,
    this.title,
    this.description,
    this.language,
    this.locale,
    this.author,
    this.publisher,
    this.copyright,
    this.generator,
    this.applicationName,
    this.keywords,
    this.canonical,
    this.noIndex,
    this.noFollow,
    this.noArchive,
    this.noSnippet,
    this.noTranslate,
    this.noImageIndex,
    this.indexIfEmbedded,
    this.maxSnippet,
    this.maxVideoPreview,
    this.maxImagePreview,
    this.unavailableAfter,
    this.favicon,
    this.faviconType,
    this.faviconSizes,
    this.appleTouchIcon,
    this.maskIcon,
    this.maskIconColor,
    this.manifest,
    this.themeColor,
    this.ogTitle,
    this.ogDescription,
    this.ogType,
    this.ogImage,
    this.ogImageAlt,
    this.ogImageType,
    this.ogImageWidth,
    this.ogImageHeight,
    this.ogVideo,
    this.ogAudio,
    this.twitterCard,
    this.twitterTitle,
    this.twitterDescription,
    this.twitterImage,
    this.twitterImageAlt,
    this.twitterSite,
    this.twitterCreator,
    this.googleVerification,
    this.bingVerification,
    this.yandexVerification,
    this.facebookVerification,
    this.pinterestVerification,
    this.includeInSitemap,
    this.lastModified,
    this.robotsAllow,
    this.robotsDisallow,
    this.robotsDirectives,
    this.jsonLd,
    this.favicons = const {},
    this.alternateLanguages = const {},
    this.botRules = const {},
    this.meta = const {},
    this.openGraph = const {},
    this.twitter = const {},
  });
  Seo merge(Seo? other) {
    if (other == null) return this;
    return Seo(
      siteUrl: other.siteUrl ?? siteUrl,
      siteName: other.siteName ?? siteName,
      title: other.title ?? title,
      description: other.description ?? description,
      language: other.language ?? language,
      locale: other.locale ?? locale,
      author: other.author ?? author,
      publisher: other.publisher ?? publisher,
      copyright: other.copyright ?? copyright,
      generator: other.generator ?? generator,
      applicationName: other.applicationName ?? applicationName,
      keywords: other.keywords ?? keywords,
      canonical: other.canonical ?? canonical,
      noIndex: other.noIndex ?? noIndex,
      noFollow: other.noFollow ?? noFollow,
      noArchive: other.noArchive ?? noArchive,
      noSnippet: other.noSnippet ?? noSnippet,
      noTranslate: other.noTranslate ?? noTranslate,
      noImageIndex: other.noImageIndex ?? noImageIndex,
      indexIfEmbedded: other.indexIfEmbedded ?? indexIfEmbedded,
      maxSnippet: other.maxSnippet ?? maxSnippet,
      maxVideoPreview: other.maxVideoPreview ?? maxVideoPreview,
      maxImagePreview: other.maxImagePreview ?? maxImagePreview,
      unavailableAfter: other.unavailableAfter ?? unavailableAfter,
      favicon: other.favicon ?? favicon,
      faviconType:
          other.faviconType ?? (other.favicon == null ? faviconType : null),
      faviconSizes:
          other.faviconSizes ?? (other.favicon == null ? faviconSizes : null),
      appleTouchIcon: other.appleTouchIcon ?? appleTouchIcon,
      maskIcon: other.maskIcon ?? maskIcon,
      maskIconColor: other.maskIconColor ?? maskIconColor,
      manifest: other.manifest ?? manifest,
      themeColor: other.themeColor ?? themeColor,
      ogTitle: other.ogTitle ?? (other.title == null ? ogTitle : null),
      ogDescription:
          other.ogDescription ??
          (other.description == null ? ogDescription : null),
      ogType: other.ogType ?? ogType,
      ogImage: other.ogImage ?? ogImage,
      ogImageAlt:
          other.ogImageAlt ?? (other.ogImage == null ? ogImageAlt : null),
      ogImageType:
          other.ogImageType ?? (other.ogImage == null ? ogImageType : null),
      ogImageWidth:
          other.ogImageWidth ?? (other.ogImage == null ? ogImageWidth : null),
      ogImageHeight:
          other.ogImageHeight ?? (other.ogImage == null ? ogImageHeight : null),
      ogVideo: other.ogVideo ?? ogVideo,
      ogAudio: other.ogAudio ?? ogAudio,
      twitterCard: other.twitterCard ?? twitterCard,
      twitterTitle:
          other.twitterTitle ??
          (other.title == null && other.ogTitle == null ? twitterTitle : null),
      twitterDescription:
          other.twitterDescription ??
          (other.description == null && other.ogDescription == null
              ? twitterDescription
              : null),
      twitterImage:
          other.twitterImage ?? (other.ogImage == null ? twitterImage : null),
      twitterImageAlt:
          other.twitterImageAlt ??
          (other.twitterImage == null && other.ogImage == null
              ? twitterImageAlt
              : null),
      twitterSite: other.twitterSite ?? twitterSite,
      twitterCreator: other.twitterCreator ?? twitterCreator,
      googleVerification: other.googleVerification ?? googleVerification,
      bingVerification: other.bingVerification ?? bingVerification,
      yandexVerification: other.yandexVerification ?? yandexVerification,
      facebookVerification: other.facebookVerification ?? facebookVerification,
      pinterestVerification:
          other.pinterestVerification ?? pinterestVerification,
      includeInSitemap: other.includeInSitemap ?? includeInSitemap,
      lastModified: other.lastModified ?? lastModified,
      robotsAllow: other.robotsAllow ?? robotsAllow,
      robotsDisallow: other.robotsDisallow ?? robotsDisallow,
      robotsDirectives: other.robotsDirectives ?? robotsDirectives,
      jsonLd: other.jsonLd ?? jsonLd,
      favicons: {...favicons, ...other.favicons},
      alternateLanguages: {...alternateLanguages, ...other.alternateLanguages},
      botRules: {...botRules, ...other.botRules},
      meta: {...meta, ...other.meta},
      openGraph: {...openGraph, ...other.openGraph},
      twitter: {...twitter, ...other.twitter},
    );
  }

  static String _escape(String value) {
    return const HtmlEscape().convert(value);
  }

  static bool _hasValue(String? value) {
    return value != null && value.trim().isNotEmpty;
  }

  String? resolveUrl(String? value, {bool absolute = false}) {
    if (!_hasValue(value)) return null;
    final uri = Uri.tryParse(value!.trim());
    if (uri == null) return null;
    if (uri.hasScheme) {
      if (!const {"https", "http"}.contains(uri.scheme) ||
          uri.host.isEmpty ||
          uri.userInfo.isNotEmpty) {
        return null;
      }
      return uri.toString();
    }
    final base = Uri.tryParse(siteUrl ?? "");
    if (base != null &&
        const {"https", "http"}.contains(base.scheme) &&
        base.host.isNotEmpty &&
        base.userInfo.isEmpty) {
      final resolved = base.resolveUri(uri);
      if (resolved.host.isEmpty || resolved.userInfo.isNotEmpty) {
        return null;
      }
      return resolved.toString();
    }
    if (absolute || uri.hasAuthority) return null;
    return uri.toString();
  }

  String? canonicalUrl(String path) {
    final url = resolveUrl(canonical ?? path, absolute: true);
    if (url == null) return null;
    return Uri.parse(url).removeFragment().toString();
  }

  String robotsValue({bool forceNoIndex = false}) {
    final rules = <String>{
      if (forceNoIndex || noIndex == true) "noindex",
      if (forceNoIndex || noFollow == true) "nofollow",
      if (noArchive == true) "noarchive",
      if (noSnippet == true) "nosnippet",
      if (noTranslate == true) "notranslate",
      if (noImageIndex == true) "noimageindex",
      if (indexIfEmbedded == true && !forceNoIndex) "indexifembedded",
      if (maxSnippet != null) "max-snippet:$maxSnippet",
      if (maxVideoPreview != null) "max-video-preview:$maxVideoPreview",
      if (const {"none", "standard", "large"}.contains(maxImagePreview))
        "max-image-preview:$maxImagePreview",
      if (_hasValue(unavailableAfter)) "unavailable_after:$unavailableAfter",
      ...?robotsDirectives,
    };
    if (forceNoIndex) {
      rules.removeWhere(
        (rule) => rule.trim().toLowerCase() == "indexifembedded",
      );
    }
    return rules.join(", ");
  }

  String toHTML({String path = "/", bool forceNoIndex = false}) {
    final html = StringBuffer();
    final pageTitle = title ?? siteName ?? "Tutisella";
    final pageUrl = canonicalUrl(path);
    final image = resolveUrl(ogImage, absolute: true);
    final socialTitle = ogTitle ?? pageTitle;
    final socialDescription = ogDescription ?? description;
    final xImage = resolveUrl(twitterImage, absolute: true) ?? image;
    final robots = robotsValue(forceNoIndex: forceNoIndex);
    void addMeta(String name, String? value, {bool property = false}) {
      if (!_hasValue(value)) return;
      final attr = property ? "property" : "name";
      html.writeln(
        '<meta $attr="${_escape(name)}" content="${_escape(value!)}">',
      );
    }

    void addLink(
      String rel,
      String? url, {
      String? type,
      String? sizes,
      String? hreflang,
      String? color,
    }) {
      if (!_hasValue(url)) return;
      final attributes = <String, String>{
        "rel": rel,
        "href": url!,
        if (_hasValue(type)) "type": type!,
        if (_hasValue(sizes)) "sizes": sizes!,
        if (_hasValue(hreflang)) "hreflang": hreflang!,
        if (_hasValue(color)) "color": color!,
      };
      final text = attributes.entries
          .map((entry) => '${entry.key}="${_escape(entry.value)}"')
          .join(" ");
      html.writeln('<link $text>');
    }

    html.writeln("<title>${_escape(pageTitle)}</title>");
    final metadata = <String, String?>{
      for (final entry in meta.entries) entry.key.toLowerCase(): entry.value,
      "description": description ?? meta["description"],
      "keywords": keywords?.join(", ") ?? meta["keywords"],
      "author": author ?? meta["author"],
      "publisher": publisher ?? meta["publisher"],
      "copyright": copyright ?? meta["copyright"],
      "generator": generator ?? meta["generator"] ?? "Tutisella",
      "application-name": applicationName,
      "apple-mobile-web-app-title": applicationName ?? siteName,
      "theme-color": themeColor ?? meta["theme-color"],
      "google-site-verification": googleVerification,
      "msvalidate.01": bingVerification,
      "yandex-verification": yandexVerification,
      "facebook-domain-verification": facebookVerification,
      "p:domain_verify": pinterestVerification,
    };
    metadata.removeWhere((key, value) => key.startsWith("twitter:"));
    final generalRobots = [
      if (_hasValue(meta["robots"])) meta["robots"]!,
      if (robots.isNotEmpty) robots,
    ].join(", ");
    metadata["robots"] = generalRobots;
    for (final entry in metadata.entries) {
      addMeta(entry.key, entry.value);
    }
    for (final entry in botRules.entries) {
      addMeta(entry.key, entry.value);
    }
    addLink("canonical", pageUrl);
    addLink(
      "icon",
      resolveUrl(favicon),
      type: faviconType,
      sizes: faviconSizes,
    );
    for (final entry in favicons.entries) {
      addLink("icon", resolveUrl(entry.value), sizes: entry.key);
    }
    addLink("apple-touch-icon", resolveUrl(appleTouchIcon));
    addLink("mask-icon", resolveUrl(maskIcon), color: maskIconColor);
    addLink("manifest", resolveUrl(manifest));
    for (final entry in alternateLanguages.entries) {
      addLink(
        "alternate",
        resolveUrl(entry.value, absolute: true),
        hreflang: entry.key,
      );
    }
    final graph = <String, String?>{
      "og:title": socialTitle,
      "og:description": socialDescription,
      "og:type": ogType ?? "website",
      "og:site_name": siteName,
      "og:locale": locale,
      "og:url": pageUrl,
      "og:image": image,
      "og:image:alt": image == null ? null : ogImageAlt,
      "og:image:type": image == null ? null : ogImageType,
      "og:image:width": image == null ? null : ogImageWidth?.toString(),
      "og:image:height": image == null ? null : ogImageHeight?.toString(),
      "og:video": resolveUrl(ogVideo, absolute: true),
      "og:audio": resolveUrl(ogAudio, absolute: true),
      ...openGraph,
    };
    for (final entry in graph.entries) {
      addMeta(entry.key, entry.value, property: true);
    }
    final cards = <String, String?>{
      "twitter:card":
          twitterCard ?? (xImage == null ? "summary" : "summary_large_image"),
      "twitter:title": twitterTitle ?? socialTitle,
      "twitter:description": twitterDescription ?? socialDescription,
      "twitter:image": xImage,
      "twitter:image:alt": xImage == null
          ? null
          : twitterImageAlt ?? (twitterImage == null ? ogImageAlt : null),
      "twitter:site": twitterSite,
      "twitter:creator": twitterCreator,
      ...twitter,
    };
    for (final entry in cards.entries) {
      addMeta(entry.key, entry.value);
    }
    for (final data in jsonLd ?? <Map<String, dynamic>>[]) {
      try {
        final json = jsonEncode(data)
            .replaceAll("<", r"\u003c")
            .replaceAll(">", r"\u003e")
            .replaceAll("&", r"\u0026");
        html.writeln('<script type="application/ld+json">$json</script>');
      } catch (e) {
        log.warning("JSON-LD oluşturulamadı: $e", sender: "SEO");
      }
    }
    return html.toString();
  }

  String robotsTxt({bool isDebugMode = false}) {
    if (isDebugMode) {
      return "User-agent: *\nDisallow: /\n";
    }
    final text = StringBuffer("User-agent: *\n");
    final disallow = robotsDisallow ?? [];
    for (final path in robotsAllow ?? <String>[]) {
      if (!path.contains(RegExp(r"[\r\n]"))) {
        text.writeln("Allow: $path");
      }
    }
    for (final path in disallow) {
      if (!path.contains(RegExp(r"[\r\n]"))) {
        text.writeln("Disallow: $path");
      }
    }
    if (disallow.isEmpty) text.writeln("Disallow:");
    final sitemap = resolveUrl("/sitemap.xml", absolute: true);
    if (sitemap != null) {
      text.writeln("\nSitemap: $sitemap");
    }
    return text.toString();
  }

  String sitemapXml(
    Iterable<(String, Seo?)> pages, {
    List<String> languages = const [],
  }) {
    final xml = StringBuffer(
      '<?xml version="1.0" encoding="UTF-8"?>\n'
      '<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n',
    );
    final urls = <String>{};
    final base = resolveUrl("/", absolute: true);
    final prefixes = languages.isEmpty ? <String?>[null] : languages;
    for (final (path, settings) in pages) {
      final seo = merge(settings);
      if (seo.includeInSitemap != true || seo.noIndex == true || base == null) {
        continue;
      }
      final rules = seo.robotsValue().toLowerCase().split(",");
      if (rules.any((rule) {
        final value = rule.trim();
        return value == "noindex" || value == "none";
      })) {
        continue;
      }
      for (final lang in prefixes) {
        final targetPath = lang == null ? path : joinLangPath(lang, path);
        final url = seo.canonicalUrl(targetPath);
        if (url == null ||
            Uri.parse(url).origin != Uri.parse(base).origin ||
            !urls.add(url)) {
          continue;
        }
        xml.writeln("  <url>");
        xml.writeln("    <loc>${_escape(url)}</loc>");
        if (seo.lastModified != null) {
          xml.writeln(
            "    <lastmod>${seo.lastModified!.toUtc().toIso8601String()}</lastmod>",
          );
        }
        xml.writeln("  </url>");
      }
    }
    xml.writeln("</urlset>");
    return xml.toString();
  }
}
