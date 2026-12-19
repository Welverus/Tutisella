# बड़ा प्रोजेक्ट ढांचा

एक पेज के छोटे प्रयोगों में सारा कोड `app.dart` में रखना आसान होता है। लेकिन जब प्रोजेक्ट बड़ा होता है और दर्जनों पेज, बार-बार आने वाले टॉप बार, फुटर और सर्वर रूट जुड़ते हैं, तो एक ही फ़ाइल जल्दी जटिल हो जाती है।

Tutisella! आपको सर्वर और क्लाइंट की सीमा तोड़े बिना अपने प्रोजेक्ट को साफ़ फ़ोल्डरों में बाँटने की सुविधा देता है।

## 1. सुझाया गया फ़ोल्डर ढांचा

बढ़ते हुए Tutisella! प्रोजेक्ट में सर्वर साइड, इंटरफ़ेस पेज, साझा स्कीमा और कॉन्स्टैंट्स को एक-दूसरे से अलग रखा जाना चाहिए।

```text
my_app/
├── assets/
│   ├── docs/
│   ├── images/
│   └── lang/
└── bin/
    ├── my_app.dart
    ├── app.dart
    ├── constants/
    │   ├── langs.dart
    │   └── route_names.dart
    ├── server/
    │   └── handles/
    │       └── docs.dart
    └── app/
        ├── pages/
        │   ├── home_page.dart
        │   └── docs_page.dart
        └── schemas/
            ├── top_bar.dart
            └── bottom_bar.dart
```

## 2. एंट्री और रजिस्ट्रेशन फ़ाइलें

### `my_app.dart`

यह केवल सर्वर कॉन्फ़िगरेशन, भाषा सूची, `handle` रूटिंग और `Tutisella().init(...)` कॉल को रखता है। पेज या ब्लॉक बनाने का कोड यहाँ नहीं होता।

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';
import 'constants/langs.dart';
import 'server/handles/docs.dart';

void main() {
  Tutisella().init(
    pages,
    isDebugMode: true,
    defaultLanguage: 'tr',
    languages: langs,
    handle: (request) async {
      final parts = request.url.pathSegments;
      if (parts.firstOrNull == 'docs' && parts.length == 2) {
        return handleDocs(request);
      }
      return null;
    },
  );
}
```

### `app.dart`

यह थीम परिभाषा और पेज सूची को एक्सपोर्ट करता है। यह मुख्य फ़ाइल है जहाँ सभी पेजों को एक ही `pages()` फ़ंक्शन में इकट्ठा किया जाता है।

```dart
import 'package:tutisella/tutisella.dart';

import 'app/pages/docs_page.dart';
import 'app/pages/home_page.dart';

final theme = TutisellaTheme(
  background: Color(0x0A0A0A),
  primary: Colors.turquoise,
);

List<Page> pages() => [
  homePage(),
  docsPage(),
];
```

## 3. स्कीमा (schemas) के साथ दोबारा इस्तेमाल होने वाले घटक

एक से अधिक पेजों पर दिखने वाले टॉप बार, फुटर, कार्ड या मॉडल विंडो को आप `app/schemas/` के अंतर्गत छोटे फ़ंक्शनों के रूप में लिख सकते हैं।

```dart
import 'package:tutisella/tutisella.dart';

Block topBar({required int activePage}) {
  return .row(
    mainAlignment: .spaceBetween,
    decoration: Decoration(
      width: .percent(100),
      padding: .symmetric(vertical: 14, horizontal: 24),
    ),
    contents: [
      .h2('Tutisella!'),
      .row(
        gap: .px(16),
        contents: [
          .link('/', text: Lang.get('nav_home')),
          .link('/docs', text: Lang.get('nav_docs')),
        ],
      ),
    ],
  );
}
```

किसी पेज के अंदर इस्तेमाल करते समय बस फ़ंक्शन को कॉल करना काफ़ी है। एक से अधिक ब्लॉक लौटाने वाले स्कीमा को आप स्प्रेड ऑपरेटर से `...bottomBar()` के रूप में जोड़ सकते हैं।

## 4. पेज (pages) और हैंडलर (handles)

हर पेज अपनी फ़ाइल में `Page` लौटाने वाले फ़ंक्शन के रूप में लिखा जाता है।

- `app/pages/` के अंदर की फ़ाइलें ब्राउज़र के लिए भी कंपाइल होती हैं। इसलिए यहाँ कभी भी `dart:io`, डेटाबेस ड्राइवर या गुप्त API कुंजी नहीं होनी चाहिए।
- `server/handles/` के अंदर की फ़ाइलें केवल `my_app.dart` द्वारा इम्पोर्ट की जाती हैं। डेटाबेस क्वेरी, `Assets.readFile(...)` रीडिंग या `Session` जाँच यहाँ की जाती है और परिणाम `Server.getPage(path, data: ...)` के साथ पेज को भेजा जाता है।

## 5. कॉन्स्टैंट्स और साझा फ़ाइलें

सर्वर और क्लाइंट दोनों को जिन शुद्ध कॉन्स्टैंट सूचियों (जैसे `langs.dart`) की ज़रूरत होती है, उन्हें अलग `constants/` फ़ोल्डर में रखा जा सकता है।

लेकिन अगर एक ही फ़ाइल को `my_app.dart` (या `server/`) और `app.dart` (या `app/`) दोनों इम्पोर्ट करते हैं, तो सुरक्षा जाँच इसे टकराने वाली फ़ाइल मानकर रोक देती है। अगर आपके पास सच में ऐसी सुरक्षित कॉन्स्टैंट फ़ाइल है जिसे दोनों को पढ़ना ज़रूरी है, तो आपको इसे `sharedFiles` के साथ स्पष्ट रूप से बताना होगा।

```dart
Tutisella().init(
  pages,
  sharedFiles: ['constants/langs.dart'],
);
```

## 6. आम गलतियाँ

**मैंने गलती से पेज फ़ाइल से `server/` के अंतर्गत की एक फ़ाइल इम्पोर्ट कर ली।**
कंपाइलर क्लाइंट में लीक रोकने के लिए बिल्ड को रोक देता है। सर्वर हैंडलर और पेज के बीच डेटा प्रवाह `import` से नहीं, बल्कि `Server.getPage(..., data: ...)` या `Client.send(...)` से बनाएँ।

**मैंने स्कीमा में `Page.info` इस्तेमाल किया, लेकिन स्क्रीन बड़ी होने पर वह अपडेट नहीं हुआ।**
स्कीमा को एक फ़ंक्शन के रूप में परिभाषित करें और पेज के `builder` कॉल के दौरान `Page.info` का मान ताज़ा रूप से पढ़वाएँ।

**मैंने `app.dart` फ़ाइल को किसी दूसरे फ़ोल्डर में ले जाया, प्रोजेक्ट नहीं खुल रहा है।**
Tutisella!, कंपाइलेशन के समय एंट्री पॉइंट के बगल में `app.dart` फ़ाइल ढूँढता है। आप उप-पेजों को जितने चाहें फ़ोल्डरों में बाँट सकते हैं, लेकिन `app.dart` फ़ाइल मुख्य एंट्री फ़ाइल के बगल में ही रहनी चाहिए।

## सारांश

| फ़ोल्डर / फ़ाइल | भूमिका | कहाँ चलता है? |
|---|---|---|
| `bin/my_app.dart` | सर्वर शुरू करना और रूट पकड़ना | केवल सर्वर |
| `bin/server/handles/` | बिज़नेस लॉजिक, डेटा तैयारी, प्रमाणीकरण | केवल सर्वर |
| `bin/app.dart` | थीम और `pages()` रजिस्ट्रेशन बिंदु | सर्वर और क्लाइंट |
| `bin/app/pages/` | पेज परिभाषाएँ | सर्वर और क्लाइंट |
| `bin/app/schemas/` | साझा इंटरफ़ेस हिस्से | सर्वर और क्लाइंट |
| `bin/constants/` | कॉन्स्टैंट मान (`sharedFiles` की ज़रूरत हो सकती है) | आवश्यकता के अनुसार |
