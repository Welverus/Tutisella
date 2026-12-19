# SEO और Manifest

किसी वेबसाइट के खोज इंजनों में सही शीर्षक के साथ दिखने, सोशल मीडिया पर साझा किए जाने पर छवि और सारांश दिखाने, तथा डिवाइसों में ऐप की तरह जोड़े जा सकने के लिए मेटा जानकारी और कॉन्फ़िगरेशन फ़ाइलों की आवश्यकता होती है।

Tutisella!, यह सब `Seo` वर्ग और `manifestData` के माध्यम से स्वचालित रूप से बनाता और प्रदान करता है।

| आउटपुट | कहां से प्रबंधित होता है? | किस काम आता है? |
|---|---|---|
| HTML मेटा टैग | `Seo` | शीर्षक, विवरण, खोज इंजन नियम, सोशल मीडिया कार्ड। |
| `manifest.json` | `Seo` और `manifestData` | ब्राउज़र और मोबाइल डिवाइसों के लिए ऐप जानकारी। |
| `robots.txt` | `Seo` | खोज इंजन क्रॉलर किन पतों पर जा सकते हैं। |
| `sitemap.xml` | `Seo` और `Page` | खोज इंजनों को सूचित किए जाने वाले पृष्ठों की सूची। |

## 1. वैश्विक और पृष्ठ-आधारित SEO

आप एप्लिकेशन की सामान्य जानकारी `Tutisella().init()` में, और पृष्ठ-विशिष्ट जानकारी प्रत्येक `Page` में परिभाषित करते हैं।

```dart
void main(List<String> arguments) {
  Tutisella().init(
    pages,
    seo: const Seo(
      siteUrl: 'https://ornek.com',
      siteName: 'मेरी साइट',
      language: 'hi',
      locale: 'hi_IN',
      author: 'टीम',
      themeColor: '#171717',
      favicon: '/assets/favicon.png',
      faviconType: 'image/png',
    ),
  );
}
```

पृष्ठ में परिभाषित `Seo`, वैश्विक सेटिंग्स के ऊपर लागू (मर्ज) होता है।

```dart
Page(
  path: '/about',
  seo: const Seo(
    title: 'हमारे बारे में',
    description: 'हमारी टीम और परियोजनाओं के बारे में जानकारी।',
    keywords: ['Tutisella', 'Dart', 'Web'],
    includeInSitemap: true,
  ),
  builder: (_) => [
    .h1('हमारे बारे में'),
  ],
)
```

> वैश्विक `Seo` में `siteUrl` परिभाषित करना बहुत महत्वपूर्ण है। निरपेक्ष पते (`canonical`, `og:image`, `sitemap.xml`) इसी फ़ील्ड के आधार पर हल किए जाते हैं।

### मर्ज व्यवहार

यदि आप किसी पृष्ठ में केवल `title` या `description` बदलते हैं, तो Tutisella! वैश्विक सेटिंग से आने वाले पुराने `ogTitle` या `ogDescription` मानों को रीसेट कर देता है। इससे सोशल मीडिया कार्ड पुराने पृष्ठ शीर्षक के साथ नहीं रहता। यदि आप पृष्ठ के लिए कोई अलग `ogTitle` देना चाहते हैं, तो आप इसे सीधे परिभाषित कर सकते हैं।

## 2. बुनियादी मेटा टैग और आइकन

| पैरामीटर | विवरण |
|---|---|
| `siteUrl` | साइट का मुख्य पता (`https://ornek.com`)। |
| `siteName` | साइट का सामान्य नाम। |
| `title` | ब्राउज़र टैब और खोज परिणाम का शीर्षक। |
| `description` | पृष्ठ विवरण। |
| `language` | HTML `lang` विशेषता (`hi`, `en` आदि)। |
| `locale` | Open Graph भाषा और क्षेत्र कोड (`hi_IN`)। |
| `keywords` | कीवर्ड सूची। |
| `canonical` | पृष्ठ का प्राथमिक पता। न दिए जाने पर `siteUrl` और पृष्ठ पथ से बनाया जाता है। |
| `author`, `publisher`, `copyright` | लेखक, प्रकाशक और कॉपीराइट जानकारी। |
| `applicationName`, `themeColor` | एप्लिकेशन का नाम और थीम रंग। |
| `favicon`, `faviconType`, `faviconSizes` | मुख्य साइट आइकन। |
| `favicons` | आकार के अनुसार एकाधिक आइकन (`{'32x32': '/assets/icon-32.png'}`)। |
| `appleTouchIcon`, `maskIcon`, `maskIconColor` | Apple और Safari आइकन सेटिंग्स। |
| `alternateLanguages` | विभिन्न भाषाओं में पृष्ठ (`{'en': '/en/about'}`)। |
| `meta` | अतिरिक्त कस्टम मेटा टैग (`Map<String, String>`)। |

## 3. सोशल मीडिया कार्ड (Open Graph और Twitter)

आप तय कर सकते हैं कि किसी लिंक को साझा करने पर कौन सा शीर्षक, विवरण और छवि दिखाई देगी।

```dart
Page(
  path: '/blog/merhaba',
  seo: const Seo(
    title: 'नमस्ते Tutisella!',
    description: 'Dart के साथ शुरू से अंत तक वेब विकास।',
    ogType: 'article',
    ogImage: '/assets/kapak.png',
    ogImageAlt: 'कवर छवि',
    ogImageWidth: 1200,
    ogImageHeight: 630,
    twitterCard: 'summary_large_image',
    twitterSite: '@welverus',
  ),
  builder: (_) => [
    .h1('नमस्ते Tutisella!'),
  ],
)
```

यदि `ogTitle` नहीं दिया गया है तो `title`, और यदि `ogDescription` नहीं दिया गया है तो `description` का उपयोग होता है। यदि `twitterImage` नहीं दिया गया है तो `ogImage` का उपयोग होता है।

कस्टम कुंजियां जोड़ने के लिए `openGraph` और `twitter` मैप भी उपलब्ध हैं।

## 4. खोज इंजन सत्यापन और JSON-LD

### साइट सत्यापन

आप खोज इंजनों के स्वामित्व सत्यापन कोड सीधे दे सकते हैं।

| पैरामीटर | बनाया गया टैग |
|---|---|
| `googleVerification` | `google-site-verification` |
| `bingVerification` | `msvalidate.01` |
| `yandexVerification` | `yandex-verification` |
| `facebookVerification` | `facebook-domain-verification` |
| `pinterestVerification` | `p:domain_verify` |

### संरचित डेटा (jsonLd)

खोज इंजनों को लेख, उत्पाद या संगठन जैसा संरचित डेटा प्रदान करने के लिए `jsonLd` सूची का उपयोग किया जाता है।

```dart
Page(
  path: '/',
  seo: const Seo(
    jsonLd: [
      {
        '@context': 'https://schema.org',
        '@type': 'WebSite',
        'name': 'Tutisella!',
        'url': 'https://ornek.com',
      },
    ],
  ),
  builder: (_) => [
    .h1('मुख्य पृष्ठ'),
  ],
)
```

Tutisella! इस मैप को सुरक्षित रूप से `<script type="application/ld+json">` टैग में बदल देता है।

## 5. क्रॉलिंग नियम और robots.txt

### पृष्ठ-स्तरीय नियम

आप नियंत्रित कर सकते हैं कि कोई पृष्ठ खोज इंजनों में अनुक्रमित हो या नहीं, या लिंक का अनुसरण किया जाए या नहीं।

| पैरामीटर | विवरण |
|---|---|
| `noIndex` | `true` होने पर पृष्ठ खोज परिणामों में नहीं दिखता। |
| `noFollow` | `true` होने पर पृष्ठ के लिंक का अनुसरण नहीं किया जाता। |
| `noArchive` | कैश किए जाने से रोकता है। |
| `noSnippet` | खोज परिणाम में टेक्स्ट सारांश दिखने से रोकता है। |
| `noTranslate` | अनुवाद सुझाव को रोकता है। |
| `noImageIndex` | पृष्ठ की छवियों को अनुक्रमित होने से रोकता है। |
| `maxSnippet`, `maxVideoPreview`, `maxImagePreview` | पूर्वावलोकन आकार सीमाएं। |
| `botRules` | विशिष्ट बॉट के लिए कस्टम नियम (`{'googlebot': 'noindex'}`)। |

### robots.txt फ़ाइल

प्रारंभ होने के दौरान `build/robots.txt` फ़ाइल बनाई जाती है और `/robots.txt` पते से परोसी जाती है।

```dart
seo: const Seo(
  siteUrl: 'https://ornek.com',
  robotsAllow: ['/'],
  robotsDisallow: ['/admin', '/private'],
),
```

जब `isDebugMode: true` चालू होता है, तो Tutisella! विकास साइटों को खोज इंजनों में जाने से रोकने के लिए स्वचालित रूप से सभी क्रॉलिंग बंद कर देता है (`Disallow: /`) और सभी पृष्ठों में `noindex` जोड़ देता है। यही स्थिति न मिलने वाले (`/404`) पृष्ठों पर भी लागू होती है।

## 6. साइटमैप (sitemap.xml)

Tutisella!, स्थिर पथ वाले पृष्ठों को स्कैन करके `build/sitemap.xml` फ़ाइल बनाता है। किसी पृष्ठ को साइटमैप में शामिल करने के लिए इन तीन शर्तों का पूरा होना आवश्यक है।

1. वैश्विक `Seo` में एक वैध `siteUrl` परिभाषित होना चाहिए।
2. पृष्ठ की `Seo` सेटिंग में `includeInSitemap: true` होना चाहिए।
3. पृष्ठ में `noIndex: true` नहीं होना चाहिए और पृष्ठ का पथ गतिशील (जैसे `/docs/:id`) नहीं होना चाहिए।

```dart
Page(
  path: '/pricing',
  seo: Seo(
    title: 'मूल्य निर्धारण',
    includeInSitemap: true,
    lastModified: DateTime.utc(2026, 12, 18),
  ),
  builder: (_) => [
    .h1('मूल्य निर्धारण'),
  ],
)
```

> जब `isDebugMode: true` हो या `siteUrl` परिभाषित न हो, तो `/sitemap.xml` अनुरोध `404` लौटाता है।

## 7. वेब ऐप मैनिफ़ेस्ट (manifest.json)

Tutisella!, प्रारंभ होने के दौरान `build/manifest.json` फ़ाइल बनाता है और डिफ़ॉल्ट रूप से पृष्ठों में `<link rel="manifest" href="/manifest.json">` टैग जोड़ता है।

बुनियादी फ़ील्ड (`name`, `short_name`, `description`, `lang`, `theme_color`, `icons`) स्वचालित रूप से `Seo` सेटिंग्स से लिए जाते हैं। आप जिन फ़ील्ड को जोड़ना या बदलना चाहते हैं, उन्हें `Tutisella().init()` में `manifestData` मैप के माध्यम से दे सकते हैं।

```dart
Tutisella().init(
  pages,
  seo: const Seo(
    siteName: 'मेरा पुस्तकालय',
    language: 'hi',
    themeColor: '#171717',
    favicon: '/assets/icon.png',
    faviconSizes: '512x512',
    faviconType: 'image/png',
  ),
  manifestData: {
    'short_name': 'पुस्तकालय',
    'display': 'standalone',
    'background_color': '#0A0A0A',
    'start_url': '/',
  },
);
```

`manifestData` में दिए गए मान स्वचालित रूप से बनाए गए फ़ील्ड के ऊपर लागू होते हैं।

## 8. सामान्य त्रुटियां

**`/sitemap.xml` पते पर जाने पर मुझे 404 मिल रहा है।**
इसके दो कारण हो सकते हैं: `isDebugMode: true` चालू है या वैश्विक `Seo` में `siteUrl` परिभाषित नहीं है। दोनों की जांच करें।

**मेरा पृष्ठ `sitemap.xml` में नहीं दिख रहा है।**
सुनिश्चित करें कि आपने पृष्ठ के `seo` फ़ील्ड में `includeInSitemap: true` दिया है। साथ ही `/docs/:id` जैसे गतिशील मार्ग स्वचालित रूप से नहीं जोड़े जाते।

**`robots.txt` में लगातार `Disallow: /` लिखा आ रहा है।**
आप विकास मोड (`isDebugMode: true`) में हैं। उत्पादन में तैनात करते समय `isDebugMode: false` करें।

**सोशल मीडिया साझा करने पर छवि नहीं दिख रही है।**
`ogImage` का पता `https://...` के रूप में खुलने के लिए वैश्विक `Seo` में `siteUrl` परिभाषित होना आवश्यक है।

## सारांश

| आवश्यकता | उपयोग करें |
|---|---|
| साइट-व्यापी मेटा सेटिंग्स | `Tutisella().init(pages, seo: Seo(...))` |
| पृष्ठ-विशिष्ट शीर्षक और विवरण | `Page(seo: Seo(...))` |
| सोशल मीडिया साझाकरण कार्ड | `ogImage`, `ogTitle`, `twitterCard` |
| खोज इंजन से छिपाना | `noIndex: true`, `noFollow: true` |
| `robots.txt` नियम | `robotsAllow`, `robotsDisallow` |
| `sitemap.xml` पंजीकरण | `siteUrl` + `includeInSitemap: true` |
| `manifest.json` अनुकूलित करना | `Tutisella().init(..., manifestData: {...})` |