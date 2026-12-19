# पेज संरचना

एक वेब एप्लिकेशन में उपयोगकर्ता अलग-अलग पतों पर जाकर अलग-अलग सामग्री तक पहुँचते हैं। किसी शॉपिंग वेबसाइट का होम पेज, उत्पाद विवरण, उपयोगकर्ता प्रोफ़ाइल और शॉपिंग कार्ट इसके उदाहरण हैं।

Tutisella! में इनमें से प्रत्येक पेज को `Page` क्लास द्वारा परिभाषित किया जाता है। पेज का पता, सामग्री, रूप-रंग, जीवनचक्र और ब्राउज़र के साथ होने वाली इंटरैक्शन इसी क्लास के माध्यम से प्रबंधित किए जाते हैं।

इस अनुभाग में हम `Page` क्लास की संरचना, इसके द्वारा लिए जा सकने वाले पैरामीटर और पेज कैसे बनाए जाते हैं, इसका अध्ययन करेंगे।

## 1. एक पेज परिभाषित करना

सबसे बुनियादी रूप में एक पेज को नीचे दिए गए तरीके से बनाया जा सकता है।

```dart
Page(
  path: '/',
  builder: (data) {
    return [
      Block.h1('Ana Sayfa'),
      Block.p('Web siteme hoş geldiniz.'),
    ];
  },
)
```

`Page` क्लास का एकमात्र अनिवार्य पैरामीटर `path` मान है। हालाँकि, कोई सामग्री प्रदर्शित करने के लिए हमें `builder` फ़ंक्शन को भी परिभाषित करना होगा।

किसी पेज को एक अलग Dart फ़ंक्शन के भीतर परिभाषित करना भी संभव है।

```dart
Page homePage() {
  return Page(
    path: '/',
    builder: (data) {
      return [
        .h1('Ana Sayfa'),
        .p('Web siteme hoş geldiniz.'),
      ];
    },
  );
}
```

इसके बाद हम अपने बनाए गए पेज को `app.dart` के भीतर पंजीकृत कर सकते हैं।

```dart
List<Page> pages() => [
  homePage(),
];
```

जैसे-जैसे आपका प्रोजेक्ट बढ़ता है, प्रत्येक पेज को एक अलग फ़ाइल में परिभाषित करने से सोर्स कोड की पठनीयता और रखरखाव क्षमता बढ़ेगी।

```text
bin/
├── my_app.dart
├── app.dart
└── app/
    └── pages/
        ├── home_page.dart
        ├── about_page.dart
        └── contact_page.dart
```

यह डायरेक्टरी संरचना एक सुझाव है। Tutisella! इस बात पर कोई बाध्यता नहीं लगाता कि आप अपने पेजों को किन सब-डायरेक्टरी में सहेजें।

## 2. Page पैरामीटर

`Page` क्लास किसी पेज की विभिन्न विशेषताओं को प्रबंधित करने के लिए कई पैरामीटर प्रदान करता है।

| पैरामीटर | प्रकार | विवरण |
|---|---|---|
| `path` | `String` | पेज का पता निर्धारित करता है। |
| `builder` | `Function` | पेज का इंटरफ़ेस बनाता है। |
| `decoration` | `Decoration?` | पेज बॉडी के CSS गुण निर्धारित करता है। |
| `theme` | `TutisellaTheme?` | पेज की सामान्य थीम निर्धारित करता है। |
| `isDarkTheme` | `bool?` | डार्क थीम से संबंधित ब्राउज़र सूचनाओं को प्रबंधित करता है। |
| `seo` | `Seo?` | पेज-विशिष्ट SEO जानकारी परिभाषित करता है। |
| `imports` | `List<Import>?` | पेज में बाहरी संसाधन जोड़ता है। |
| `pageStarted` | `Function?` | क्लाइंट साइड पर पेज शुरू होने पर चलता है। |
| `pageClosed` | `Function?` | इन-ऐप पेज ट्रांज़िशन में वर्तमान पेज बंद होने पर चलता है। |
| `exportStatic` | `bool?` | पेज को स्टैटिक रूप से एक्सपोर्ट करने में सक्षम बनाता है। |
| `cacheEnabled` | `bool` | पेज कैश को सक्रिय करता है। |
| `cacheDuration` | `Duration` | पेज को कैश में रखने की अवधि निर्धारित करता है। |
| `preloadEnabled` | `bool` | पेज को पहले से लोड करने में सक्षम बनाता है। |
| `windowEvents` | `Map<String, EventCallback>` | ब्राउज़र विंडो से संबंधित इवेंट्स को परिभाषित करता है। |
| `documentEvents` | `Map<String, EventCallback>` | HTML दस्तावेज़ से संबंधित इवेंट्स को परिभाषित करता है। |

इन पैरामीटरों के अलावा कई ब्राउज़र इवेंट्स को सीधे `Page` क्लास के माध्यम से परिभाषित किया जा सकता है।

आप क्लास के सभी पैरामीटर और डिफ़ॉल्ट मानों को [Page सोर्स कोड](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page.dart) से देख सकते हैं।

## 3. Path और पेज पते

`path` यह निर्धारित करता है कि कोई पेज किस URL पथ के माध्यम से सुलभ होगा।

```dart
Page(
  path: '/about',
  builder: (data) => [
    .h1('Hakkımızda'),
  ],
)
```

डेवलपमेंट एनवायरनमेंट में इस पेज तक `http://localhost:8884/about` पते से पहुँचा जा सकता है।

आइए एक से अधिक पेज परिभाषित करें।

```dart
List<Page> pages() => [
  Page(
    path: '/',
    builder: (_) => [
      .h1('Ana Sayfa'),
    ],
  ),
  Page(
    path: '/about',
    builder: (_) => [
      .h1('Hakkımızda'),
    ],
  ),
  Page(
    path: '/contact',
    builder: (_) => [
      .h1('İletişim'),
    ],
  ),
];
```

Tutisella! आने वाले अनुरोध के पते की तुलना पंजीकृत पेजों से करके यह तय करता है कि कौन सा पेज बनाया जाएगा।

| अनुरोध पता | प्रदर्शित होने वाला पेज |
|---|---|
| `/` | होम पेज |
| `/about` | हमारे बारे में |
| `/contact` | संपर्क |
| `/example` | 404 पेज नहीं मिला |

पेज पते परिभाषित करते समय बड़े और छोटे अक्षरों के उपयोग, तथा पते के अंत में मौजूद `/` कैरेक्टर का ध्यान रखें। वर्तमान रूटिंग सिस्टम में `/about` और `/about/` को अलग-अलग पते माना जाता है।

### डायनामिक पेज पते

मान लीजिए कि किसी पुस्तक बिक्री एप्लिकेशन में हजारों अलग-अलग पुस्तकें हैं। प्रत्येक पुस्तक के लिए अलग `Page` परिभाषित करने के बजाय हम एक वेरिएबल पते का उपयोग कर सकते हैं।

```dart
Page(
  path: '/books/:id',
  builder: (data) {
    final id = data['routeParams']['id'] as String;

    return [
      .h1('Kitap Detayları'),
      .p('Kitap numarası: $id'),
    ];
  },
)
```

पते के भीतर `:id` अभिव्यक्ति एक डायनामिक पैरामीटर परिभाषित करती है।

| विज़िट किया गया पता | `id` मान |
|---|---|
| `/books/1` | `1` |
| `/books/42` | `42` |
| `/books/abc` | `abc` |

डायनामिक पता पैरामीटर `String` प्रकार में पास किए जाते हैं। यदि आप संख्यात्मक मान की अपेक्षा कर रहे हैं, तो रूपांतरण और सत्यापन प्रक्रियाएँ आपको स्वयं करनी होंगी।

```dart
final id = int.tryParse(data['routeParams']['id']);
```

आप एक से अधिक डायनामिक पैरामीटर भी परिभाषित कर सकते हैं।

```dart
Page(
  path: '/categories/:category/books/:id',
  builder: (data) {
    final params = data['routeParams'];

    return [
      .h1('Kategori: ${params['category']}'),
      .p('Kitap: ${params['id']}'),
    ];
  },
)
```

जब `/categories/history/books/25` पते पर जाया जाता है, तो `routeParams` में नीचे दिया गया डेटा होता है।

```json
{
  "category": "history",
  "id": "25"
}
```

Tutisella! पहले स्थिर पतों का मूल्यांकन करता है, और उसके बाद डायनामिक पतों का। इसलिए जब `/books/new` और `/books/:id` एक साथ परिभाषित होते हैं, तो `/books/new` पते पर किया गया अनुरोध स्थिर पेज से मेल खाता है।

ये प्रक्रियाएँ `Page` क्लास में `isDynamic`, `matchPath()` और `find()` मेथड्स द्वारा की जाती हैं।

[सोर्स कोड देखें | पेज मिलान एल्गोरिथ्म](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/page.dart#L144-L186)

## 4. Builder फ़ंक्शन

`builder` वह फ़ंक्शन है जो उपयोगकर्ता को दिखाए जाने वाले पेज की सामग्री बनाता है।

सोर्स कोड में इसकी परिभाषा इस प्रकार है।

```dart
final List<Block> Function(Map<String, dynamic> data)? builder;
```

इस परिभाषा से हम तीन महत्वपूर्ण निष्कर्ष निकाल सकते हैं।

- `builder` पैरामीटर के रूप में एक `Map<String, dynamic>` लेता है।
- यह बदले में एक `List<Block>` लौटाता है।
- यह एक सिंक्रोनस रूप से चलने वाला फ़ंक्शन है।

Builder के भीतर आप Dart के कंडीशनल स्टेटमेंट्स, लूप्स, वेरिएबल्स और फ़ंक्शंस का उपयोग कर सकते हैं।

```dart
Page(
  path: '/books',
  builder: (data) {
    final books = [
      'Çalıkuşu',
      'Kürk Mantolu Madonna',
      'İnce Memed',
    ];

    return [
      .h1('Kitaplığım'),

      if (books.isEmpty)
        .p('Henüz bir kitap bulunmuyor.'),

      for (final book in books)
        .p(book),
    ];
  },
)
```

इस उदाहरण में हमने Dart के कलेक्शंस के भीतर उपयोग किए जा सकने वाले `if` और `for` स्टेटमेंट्स का उपयोग किया है।

जब हम सूची में एक नई पुस्तक जोड़ते हैं और इंटरफ़ेस का पुनर्मूल्यांकन होता है, तो नई पुस्तक भी स्वचालित रूप से सामग्री में शामिल हो जाएगी।

इन भाषा विशेषताओं के बारे में अधिक जानकारी के लिए आप [Dart Collections](https://dart.dev/language/collections) दस्तावेज़ देख सकते हैं।

### Builder कब चलता है?

एप्लिकेशन के चलने के दौरान `builder` फ़ंक्शन को कई बार कॉल किया जा सकता है।

उदाहरण के लिए:

- जब सर्वर पहला HTML दस्तावेज़ बना रहा हो,
- जब ब्राउज़र क्लाइंट साइड पर इंटरफ़ेस तैयार कर रहा हो,
- जब `setState()` कॉल किया जाए,
- जब पेज द्वारा उपयोग की जाने वाली स्क्रीन जानकारी बदल जाए,
- जब इन-ऐप पेज ट्रांज़िशन हो।

इसलिए आपको `builder` के भीतर ऐसी प्रक्रियाएँ करने से बचना चाहिए जिन्हें आप हर कॉल पर दोहराना नहीं चाहते।

नीचे दिया गया उपयोग इसका एक उदाहरण है।

```dart
builder: (data) {
  Client.send('/api/visit', {});

  return [
    .h1('Ana Sayfa'),
  ];
},
```

इस दृष्टिकोण से इंटरफ़ेस के बार-बार बनने पर वही HTTP अनुरोध दोहराया जा सकता है।

एक बार चलने वाली क्लाइंट प्रक्रियाओं के लिए `pageStarted`, और उपयोगकर्ता द्वारा शुरू की गई प्रक्रियाओं के लिए संबंधित इवेंट फ़ंक्शंस को प्राथमिकता दी जा सकती है।

## 5. Builder के भीतर data पैरामीटर

`builder` फ़ंक्शन को पास किया गया `data`, पेज बनाते समय आवश्यक डेटा को वहन करता है।

यह डेटा सर्वर द्वारा निर्धारित किया जा सकता है।

उदाहरण के लिए, मान लें कि सर्वर नीचे दिया गया रिस्पॉन्स बनाता है।

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': 'JeaFriday',
    'age': 25,
    'isPremium': true,
  },
);
```

हम इस डेटा का उपयोग सीधे पेज के भीतर कर सकते हैं।

```dart
Page(
  path: '/profile',
  builder: (data) {
    final username = data['username'] as String? ?? 'Misafir';
    final age = data['age'] as int?;
    final isPremium = data['isPremium'] == true;

    return [
      .h1(username),

      if (age != null)
        .p('Yaş: $age'),

      if (isPremium)
        .strong('Premium üye'),
    ];
  },
)
```

`Server.getPage()` का उपयोग सर्वर के `handle` फ़ंक्शन के भीतर किया जाना चाहिए और दिया गया पता अनुरोध पते से मेल खाना चाहिए।

पास किया जाने वाला डेटा JSON फ़ॉर्मेट में परिवर्तित होने योग्य होना चाहिए।

### डेटा ब्राउज़र तक कैसे पहुँचाया जाता है?

Tutisella! सर्वर से आने वाले पेज डेटा को JSON फ़ॉर्मेट में बदलता है। इसके बाद वह UTF-8 और Base64 का उपयोग करके इसे HTML दस्तावेज़ में एक `meta` एलिमेंट में रखता है।

```html
<meta name="tutisella-page-data" content="...">
```

क्लाइंट साइड पर JavaScript कोड इस डेटा को पढ़ता है और इसे वापस Dart ऑब्जेक्ट्स में बदलता है। इस प्रकार सर्वर और क्लाइंट एक ही प्रारंभिक डेटा का उपयोग कर सकते हैं।

**सुरक्षा के दृष्टिकोण से महत्वपूर्ण:** Base64 एक एनकोडिंग विधि है और यह गोपनीयता प्रदान नहीं करती है। `data` के भीतर आपके द्वारा जोड़ी गई सभी जानकारी ब्राउज़र द्वारा पढ़ी जा सकती है। जो मान आप इंटरफ़ेस में नहीं दिखाते, वह भी HTML सोर्स में मौजूद हो सकता है।

इसलिए आपको पासवर्ड, निजी API कुंजियाँ और केवल सर्वर पर रहने वाली जानकारी को `data` में शामिल नहीं करना चाहिए।

संबंधित इम्प्लीमेंटेशन:

- [सर्वर साइड पर पेज डेटा की तैयारी](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart)
- [क्लाइंट साइड पर पेज डेटा को पढ़ना](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart)

## 6. पेज के रूप-रंग को कॉन्फ़िगर करना

Tutisella! किसी पेज के रूप-रंग को प्रबंधित करने के लिए `decoration` और `theme` पैरामीटर प्रदान करता है।

### Decoration

पेज को दिया गया `Decoration`, HTML दस्तावेज़ में `body` एलिमेंट की स्टाइल प्रॉपर्टीज़ निर्धारित करता है।

```dart
Page(
  path: '/',
  decoration: Decoration(
    display: .flex,
    flexDirection: .column,
    alignItems: .center,
    justifyContent: .center,
    minHeight: .vh(100),
    backgroundColor: Color(0x171717),
    scrollBar: ScrollBar(visible: false),
  ),
  builder: (_) => [
    .h1('Merhaba Dünya!'),
    .p('Sayfanın merkezindeyim.'),
  ],
)
```

इस उदाहरण में पेज के सीधे नीचे मौजूद कॉम्पोनेंट्स को क्षैतिज और लंबवत रूप से केंद्रित किया गया है।

### Theme

`TutisellaTheme` पेज के भीतर उपयोग किए जाने वाले कॉम्पोनेंट्स के सामान्य रूप-रंग को निर्धारित करता है।

```dart
final theme = TutisellaTheme(
  background: Color(0x0A0A0A),
  primary: Colors.turquoise,
  surface: Color(0x171717),
  textColor: Color(0xFAFAFA),
  secondaryTextColor: Color(0xA1A1A1),
  colorScheme: .dark,
);
```

हम अपनी बनाई गई थीम का उपयोग एक से अधिक पेजों पर कर सकते हैं।

```dart
Page(
  path: '/',
  theme: theme,
  builder: (_) => [
    .h1('Ana Sayfa'),
  ],
)
```

`isDarkTheme` पैरामीटर का डिफ़ॉल्ट मान `true` निर्धारित किया गया है। यह पैरामीटर ब्राउज़र को डार्क कलर स्कीम से संबंधित मेटाडेटा भेजने को नियंत्रित करता है। थीम के रंग `TutisellaTheme` के माध्यम से कॉन्फ़िगर किए जाते हैं।

[सोर्स कोड देखें | TutisellaTheme](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/theme.dart)

## 7. बाहरी संसाधन और SEO

### Imports

आप किसी पेज के भीतर बाहरी फ़ॉन्ट्स, CSS फ़ाइलें या JavaScript लाइब्रेरी का उपयोग करना चाह सकते हैं।

इन संसाधनों को `imports` पैरामीटर के साथ परिभाषित किया जा सकता है।

```dart
Page(
  path: '/',
  imports: [
    Import.googleFont('Ubuntu Mono'),
    Import.css('/assets/styles.css'),
    Import.js('/assets/script.js'),
  ],
  builder: (_) => [
    .h1('Ana Sayfa'),
  ],
)
```

Tutisella! परिभाषित संसाधनों को HTML दस्तावेज़ के `head` अनुभाग में जोड़ता है।

समर्थित संसाधन प्रकारों में `googleFont`, `localFont`, `css`, `js` और `favicon` शामिल हैं।

[सोर्स कोड देखें | Import](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/assets/import.dart)

### SEO

प्रत्येक पेज के पास अपनी विशिष्ट सर्च इंजन और सोशल मीडिया जानकारी हो सकती है।

```dart
Page(
  path: '/about',
  seo: const Seo(
    title: 'Hakkımızda',
    description: 'Ekibimiz ve çalışmalarımız hakkında bilgiler.',
    language: 'tr',
    keywords: [
      'Tutisella',
      'Dart',
      'Web geliştirme',
    ],
    includeInSitemap: true,
  ),
  builder: (_) => [
    .h1('Hakkımızda'),
  ],
)
```

Tutisella!, `Tutisella().init()` के भीतर परिभाषित सामान्य SEO सेटिंग्स को पेज-विशिष्ट सेटिंग्स के साथ मर्ज करता है।

इस प्रकार आपको सभी पेजों में समान रहने वाली जानकारी को हर बार फिर से परिभाषित नहीं करना पड़ता।

[सोर्स कोड देखें | Seo](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/seo.dart)

## 8. पेज जीवनचक्र

किसी पेज का दिखना शुरू होना और उपयोगकर्ता के दूसरे पेज पर जाने पर वर्तमान पेज का बंद होना, ये दो महत्वपूर्ण चरण हैं जिन्हें एप्लिकेशन को प्रबंधित करना होता है।

Tutisella! इन प्रक्रियाओं के लिए `pageStarted` और `pageClosed` फ़ंक्शंस प्रदान करता है।

```dart
Page(
  path: '/profile',

  pageStarted: () {
    print('Profil sayfası başlatıldı.');
  },

  pageClosed: () {
    print('Profil sayfasından ayrılındı.');
  },

  builder: (_) => [
    .h1('Profil'),
  ],
)
```

### pageStarted

यह क्लाइंट साइड पर पेज का इंटरफ़ेस तैयार होने के बाद चलाया जाता है।

इसका उपयोग नीचे दी गई प्रक्रियाओं के लिए किया जा सकता है।

- HTTP अनुरोध करना।
- लोकल डेटाबेस से जानकारी पढ़ना।
- एनीमेशन शुरू करना।
- टाइमर बनाना।
- किसी विशिष्ट कॉम्पोनेंट की स्थिति को अपडेट करना।

```dart
Page(
  path: '/profile',

  pageStarted: () async {
    final result = await Client.send('/api/profile', {});

    if (result == null) {
      State('username').setText('Bilgiler alınamadı.');
      return;
    }

    State('username').setText(
      result['username'] as String? ?? 'Misafir',
    );
  },

  builder: (_) => [
    .h1('Profil'),
    .p('Yükleniyor...', id: 'username'),
  ],
)
```

इस उदाहरण में पेज पहली बार बनने पर उपयोगकर्ता को एक लोडिंग टेक्स्ट दिखाया जाता है। सर्वर से रिस्पॉन्स मिलने पर संबंधित कॉम्पोनेंट की सामग्री अपडेट हो जाती है।

### pageClosed

Tutisella! द्वारा प्रबंधित इन-ऐप पेज ट्रांज़िशन में, यह वर्तमान पेज से बाहर निकलते समय चलाया जाता है।

यह विशेष रूप से आपके द्वारा बनाए गए संसाधनों को मुक्त करने के लिए उपयोगी है।

```dart
import 'dart:async';
import 'package:tutisella/tutisella.dart';

Timer? timer;

Page clockPage() {
  return Page(
    path: '/clock',

    pageStarted: () {
      timer = Timer.periodic(
        const Duration(seconds: 1),
        (_) {
          State('clock').setText(
            DateTime.now().toString(),
          );
        },
      );
    },

    pageClosed: () {
      timer?.cancel();
      timer = null;
    },

    builder: (_) => [
      .h1('Saat'),
      .p('Hazırlanıyor...', id: 'clock'),
    ],
  );
}
```

जब उपयोगकर्ता किसी दूसरे पेज पर जाता है तो टाइमर रोक दिया जाता है। इस प्रकार ऐसे पेज के लिए अनावश्यक प्रक्रियाएँ जारी नहीं रहतीं जो अब दिखाई नहीं दे रहा है।

ब्राउज़र टैब बंद होने या पेज के पूरी तरह से रीलोड होने के दौरान `pageClosed` फ़ंक्शन के चलने की गारंटी नहीं है। आपको महत्वपूर्ण डेटा सेव करने के कार्यों को केवल इस फ़ंक्शन पर निर्भर नहीं रखना चाहिए।

## 9. पेज इवेंट्स

जीवनचक्र फ़ंक्शंस के साथ-साथ आप ब्राउज़र द्वारा उत्पन्न होने वाले इवेंट्स को भी सीधे सुन सकते हैं।

```dart
Page(
  path: '/',

  onResize: (details) {
    print('Ekran genişliği: ${Page.info.width}');
  },

  onOnline: (details) {
    print('İnternet bağlantısı sağlandı.');
  },

  onOffline: (details) {
    print('İnternet bağlantısı kesildi.');
  },

  builder: (_) => [
    .h1('Ana Sayfa'),
  ],
)
```

अक्सर उपयोग किए जाने वाले पेज इवेंट्स नीचे दिए गए हैं।

| इवेंट | घटित होने की स्थिति |
|---|---|
| `onLoad` | जब पेज और संबंधित संसाधनों की लोडिंग पूरी हो जाए |
| `onResize` | जब ब्राउज़र विंडो का आकार बदल जाए |
| `onScroll` | जब दस्तावेज़ स्क्रॉल किया जाए |
| `onFocus` | जब ब्राउज़र विंडो फ़ोकस प्राप्त करे |
| `onBlur` | जब ब्राउज़र विंडो अपना फ़ोकस खो दे |
| `onOnline` | जब ब्राउज़र ऑनलाइन स्थिति में आए |
| `onOffline` | जब ब्राउज़र ऑफ़लाइन स्थिति में जाए |
| `onVisibilityChange` | जब दस्तावेज़ की दृश्यता स्थिति बदल जाए |
| `onHashChange` | जब URL के भीतर फ़्रैगमेंट बदल जाए |
| `onPopState` | जब ब्राउज़र इतिहास में सक्रिय रिकॉर्ड बदल जाए |
| `onBeforeUnload` | जब दस्तावेज़ बंद होने या रीलोड होने वाला हो |

अधिक विशिष्ट इवेंट परिभाषाओं के लिए आप `windowEvents` और `documentEvents` पैरामीटर का उपयोग कर सकते हैं।

ब्राउज़र इवेंट्स के कार्य करने के सिद्धांतों के बारे में विस्तृत जानकारी आप [MDN Web Events](https://developer.mozilla.org/en-US/docs/Web/Events) दस्तावेज़ से प्राप्त कर सकते हैं।

## 10. Page.info के साथ पेज जानकारी तक पहुँचना

`Page.info` एक स्टैटिक प्रॉपर्टी है जो वर्तमान पेज और कार्य वातावरण के बारे में जानकारी प्रदान करती है।

इस प्रॉपर्टी तक पहुँचने के लिए आपको नया `Page` ऑब्जेक्ट बनाने की आवश्यकता नहीं है।

```dart
final info = Page.info;
```

उदाहरण के लिए हम उपयोगकर्ता की स्क्रीन की चौड़ाई के अनुसार पेज की सामग्री बदल सकते हैं।

```dart
Page(
  path: '/',
  builder: (data) {
    final info = Page.info;

    return [
      .h1('Ana Sayfa'),

      if (info.isMobile)
        .p('Mobil görünüm'),

      if (info.isTablet)
        .p('Tablet görünümü'),

      if (info.isDesktop)
        .p('Masaüstü görünümü'),
    ];
  },
)
```

Tutisella!, `builder` के भीतर पढ़ी गई स्क्रीन जानकारी को ट्रैक करता है। जब संबंधित मानों में से कोई एक बदलता है, तो वह इंटरफ़ेस का पुनर्मूल्यांकन सुनिश्चित करता है।

| विशेषता | विवरण |
|---|---|
| `width`, `height` | ब्राउज़र के व्यूपोर्ट का माप |
| `screenWidth`, `screenHeight` | स्क्रीन का माप |
| `isMobile` | यदि चौड़ाई 768 पिक्सेल से कम है |
| `isTablet` | यदि चौड़ाई 768 से 1024 पिक्सेल के बीच है |
| `isDesktop` | यदि चौड़ाई कम से कम 1024 पिक्सेल है |
| `isBrowser` | यदि कोड ब्राउज़र वातावरण में चल रहा है |
| `isDebugMode` | यदि डेवलपमेंट मोड सक्रिय है |
| `isStatic` | यदि स्टैटिक रूप से बनाए गए पेज पर है |
| `path` | वर्तमान पेज का पता पथ |
| `queryParameters` | URL क्वेरी पैरामीटर |
| `seo` | वर्तमान पेज की SEO जानकारी |

चूँकि सर्वर साइड पर उपयोगकर्ता की वास्तविक स्क्रीन का माप अभी ज्ञात नहीं होता, इसलिए डिफ़ॉल्ट रूप से 1024×768 मानों का उपयोग किया जाता है। जब ब्राउज़र काम करना शुरू करता है, तो वास्तविक माप प्राप्त हो जाते हैं।

`Page.info` प्लेटफ़ॉर्म के अनुसार अलग-अलग इम्प्लीमेंटेशन का उपयोग करता है।

- [PageInfo क्लास](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page_info.dart)
- [सर्वर इम्प्लीमेंटेशन](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page_info_server.dart)
- [ब्राउज़र इम्प्लीमेंटेशन](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page_info_web.dart)

## 11. कैश और प्रीलोडिंग

Tutisella! पेजों के बीच ट्रांज़िशन को तेज़ करने के उद्देश्य से एक वैकल्पिक कैश सिस्टम प्रदान करता है।

```dart
Page(
  path: '/about',
  cacheEnabled: true,
  preloadEnabled: true,
  cacheDuration: const Duration(minutes: 10),
  builder: (_) => [
    .h1('Hakkımızda'),
  ],
)
```

इन विशेषताओं के डिफ़ॉल्ट मान इस प्रकार हैं।

| पैरामीटर | डिफ़ॉल्ट मान |
|---|---|
| `cacheEnabled` | `false` |
| `preloadEnabled` | `false` |
| `cacheDuration` | 5 मिनट |

### कैश

कैश सक्रिय होने पर Tutisella! उपयुक्त पेज रिस्पॉन्स को क्लाइंट मेमोरी में सहेज सकता है।

सर्वर साइड पर बनाए गए पेजों के लिए `ETag` और `If-None-Match` तंत्र का उपयोग किया जाता है। यदि सामग्री नहीं बदली है, तो सर्वर `304 Not Modified` रिस्पॉन्स लौटा सकता है।

इस प्रकार एक ही HTML सामग्री को बार-बार ट्रांसफ़र होने से रोका जा सकता है।

### प्रीलोडिंग

जिस पेज पर उपयोगकर्ता के जाने की संभावना है, उसे पहले से लोड करने के लिए नीचे दिए गए मेथड का उपयोग किया जा सकता है।

```dart
Navigator.preloadPage('/about');
```

प्रीलोडिंग के काम करने के लिए लक्ष्य पेज की `cacheEnabled` और `preloadEnabled` दोनों विशेषताएँ सक्रिय होनी चाहिए।

सेशन सिस्टम का उपयोग करने वाले पेजों को उपयोगकर्ता-विशिष्ट डेटा की सुरक्षा के उद्देश्य से कैश नहीं किया जाता है।

आप इस तंत्र का विवरण नीचे दिए गए स्रोतों से देख सकते हैं।

- [Tutisella! Navigator](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigator_web.dart)
- [सर्वर कैश रिस्पॉन्स](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigation_response.dart)
- [MDN | HTTP Caching](https://developer.mozilla.org/en-US/docs/Web/HTTP/Guides/Caching)

## 12. स्टैटिक पेज

जिन पेजों की सामग्री बार-बार नहीं बदलती और जिन्हें प्रत्येक विज़िटर के लिए एक ही तरीके से बनाया जा सकता है, उन्हें स्टैटिक रूप से एक्सपोर्ट किया जा सकता है।

```dart
Page(
  path: '/about',
  exportStatic: true,
  builder: (_) => [
    .h1('Hakkımızda'),
    .p('Ekibimiz hakkında bilgiler.'),
  ],
)
```

प्रोडक्शन बिल्ड के दौरान इस पेज को नीचे दिए गए स्थान पर एक्सपोर्ट किया जाता है।

```text
build/static/about/index.html
```

स्टैटिक रूप से बनाए गए पेज भी JavaScript के माध्यम से उपयोगकर्ता इंटरैक्शन का समर्थन कर सकते हैं। हालाँकि, सर्वर साइड पर की जाने वाली प्रक्रियाओं के लिए एक अलग से चलने वाले सर्वर की आवश्यकता होती है।

`/products/:id` जैसे डायनामिक पतों को सीधे स्टैटिक रूप से एक्सपोर्ट नहीं किया जा सकता। स्टैटिक एक्सपोर्ट के दौरान पेज का पता पहले से निर्धारित होना आवश्यक है।

[सोर्स कोड देखें | StaticExport](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/static_export.dart)

## 13. पेज न मिलने पर क्या होता है?

जब Tutisella! को विज़िट किए गए पते से मेल खाने वाला कोई पेज नहीं मिलता, तो वह एक डिफ़ॉल्ट 404 पेज बनाता है।

अपना स्वयं का एरर पेज डिज़ाइन करने के लिए आप `/404` पते वाला एक Page परिभाषित कर सकते हैं।

```dart
Page notFoundPage() {
  return Page(
    path: '/404',
    seo: const Seo(
      title: 'Sayfa bulunamadı',
      noIndex: true,
    ),
    builder: (_) => [
      .column(
        mainAlignment: .center,
        crossAlignment: .center,
        gap: .px(12),
        decoration: Decoration(
          minHeight: .vh(100),
        ),
        contents: [
          .h1('404'),
          .p('Aradığınız sayfa bulunamadı.'),
          .link('/', text: 'Ana sayfaya dön'),
        ],
      ),
    ],
  );
}
```

इस पेज को अपने अन्य पेजों की तरह `pages()` फ़ंक्शन में जोड़ना पर्याप्त है।

```dart
List<Page> pages() => [
  homePage(),
  aboutPage(),
  notFoundPage(),
];
```

Tutisella! मेल न खाने वाले पतों के लिए इस पेज का उपयोग करता है और HTTP स्टेटस कोड को `404` के रूप में निर्धारित करता है।

डायनामिक पतों में एक महत्वपूर्ण विवरण होता है। जब `/books/:id` रूट परिभाषित किया जाता है, तो `/books/999` पता एक मान्य रूट मिलान होता है। हालाँकि, डेटा स्रोत में संख्या 999 वाली पुस्तक मौजूद है या नहीं, यह फ्रेमवर्क अपने आप नहीं जान सकता।

ऐसे मामलों में सर्वर साइड पर रिकॉर्ड के अस्तित्व की जाँच करना और उपयुक्त HTTP रिस्पॉन्स बनाना एप्लिकेशन की जिम्मेदारी है।