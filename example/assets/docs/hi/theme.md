# थीम

किसी वेब एप्लिकेशन में हर शीर्षक, हर बटन और हर कार्ड पर अलग-अलग वही रंग और फ़ॉन्ट लिखना न केवल थकाऊ होता है, बल्कि रखरखाव को भी कठिन बना देता है। जब आप कोई रंग बदलना चाहते हैं, तो आपको दर्जनों फ़ाइलें अपडेट करनी पड़ती हैं।

Tutisella! इस समस्या को `TutisellaTheme` क्लास के साथ हल करता है। आप एक ही जगह से पृष्ठ की पृष्ठभूमि, मुख्य रंग, फ़ॉन्ट, डार्क या लाइट मोड और सभी बुनियादी ब्लॉकों के सामान्य रूप को प्रबंधित कर सकते हैं।

## 1. थीम बनाना और पृष्ठ को देना

सबसे बुनियादी रूप में, आप एक थीम परिभाषित कर सकते हैं और उसे `theme` पैरामीटर के माध्यम से पृष्ठ को दे सकते हैं।

```dart
import 'package:tutisella/tutisella.dart';

final theme = TutisellaTheme(
  background: Color(0x0A0A0A),
  primary: Colors.turquoise,
  onPrimary: Color(0x171717),
  surface: Color(0x171717),
  secondSurface: Color(0x262626),
  textColor: Color(0xFAFAFA),
  secondaryTextColor: Color(0xA1A1A1),
  colorScheme: .dark,
);
```

इसके बाद आप इस थीम का उपयोग अपने मनचाहे पृष्ठों पर कर सकते हैं।

```dart
Page(
  path: '/',
  theme: theme,
  builder: (_) => [
    .h1('मुख्य पृष्ठ'),
    .p('थीम के रंग अपने आप लागू होते हैं।'),
    .button(text: 'आगे बढ़ें'),
  ],
)
```

आप थीम को एक साझा फ़ाइल में या `app.dart` के अंदर परिभाषित कर सकते हैं और अपने सभी पृष्ठों को दे सकते हैं। इस तरह, रंग में किया गया एक भी बदलाव आपके पूरे एप्लिकेशन पर लागू हो जाता है।

## 2. रंग पैरामीटर

`TutisellaTheme` आठ मुख्य रंग पैरामीटर प्रदान करता है जो एप्लिकेशन की रंग योजना बनाते हैं।

| पैरामीटर | प्रकार | विवरण |
|---|---|---|
| `background` | `Color?` | पृष्ठ की पृष्ठभूमि का रंग। |
| `primary` | `Color?` | मुख्य हाइलाइट रंग। बटन और लिंक में उपयोग किया जाता है। |
| `onPrimary` | `Color?` | मुख्य हाइलाइट रंग के ऊपर टेक्स्ट का रंग। |
| `surface` | `Color?` | कार्ड, विंडो और सूचनाओं की पृष्ठभूमि का रंग। |
| `secondSurface` | `Color?` | द्वितीयक क्षेत्रों, कोड ब्लॉकों और हाइलाइट की गई पंक्तियों की पृष्ठभूमि। |
| `textColor` | `Color?` | मुख्य टेक्स्ट का रंग। |
| `secondaryTextColor` | `Color?` | सहायक टेक्स्ट और प्लेसहोल्डर का रंग। |
| `borderColor` | `Color?` | बॉर्डर और विभाजक रेखा का रंग। |

ये मान पृष्ठ में CSS वेरिएबल के रूप में जोड़े जाते हैं। यदि आप कोई मान नहीं देते हैं, तो Tutisella! उन डिफ़ॉल्ट मानों का उपयोग करता है जो लाइट और डार्क दोनों मोड के अनुकूल होते हैं।

| पैरामीटर | उत्पन्न CSS वेरिएबल |
|---|---|
| `background` | `--tutisella-background` |
| `primary` | `--tutisella-primary` |
| `onPrimary` | `--tutisella-on-primary` |
| `surface` | `--tutisella-surface` |
| `secondSurface` | `--tutisella-second-surface` |
| `textColor` | `--tutisella-text` |
| `secondaryTextColor` | `--tutisella-secondary-text` |
| `borderColor` | `--tutisella-border` |

यदि आप चाहें, तो आप किसी कस्टम `Decoration` के अंदर भी सीधे इन वेरिएबल्स का उपयोग कर सकते हैं।

## 3. डार्क और लाइट मोड

Tutisella! में लाइट और डार्क लेआउट को प्रबंधित करने के लिए दो सेटिंग्स हैं: `TutisellaTheme` में `colorScheme` और `Page` में `isDarkTheme`।

### ColorScheme

`colorScheme` ब्राउज़र और डिफ़ॉल्ट रंगों को सूचित करता है कि पृष्ठ किस रंग योजना में काम करेगा।

| मान | विवरण |
|---|---|
| `.dark` | डार्क लेआउट को बाध्य करता है। डिफ़ॉल्ट रूप से सक्रिय रहता है। |
| `.light` | लाइट लेआउट को बाध्य करता है। |
| `.lightDark` | उपयोगकर्ता के ऑपरेटिंग सिस्टम की प्राथमिकता के अनुसार बदलता है। |
| `.normal` | ब्राउज़र के डिफ़ॉल्ट व्यवहार का उपयोग करता है। |
| `.onlyLight` | केवल लाइट लेआउट लागू करता है। |
| `.onlyDark` | केवल डार्क लेआउट लागू करता है। |

### isDarkTheme

`Page` क्लास में `isDarkTheme` पैरामीटर का डिफ़ॉल्ट मान `true` होता है। जब पृष्ठ को डार्क के रूप में चिह्नित किया जाता है, तो HTML दस्तावेज़ के `head` अनुभाग में ब्राउज़र और डार्क मोड एक्सटेंशन के लिए संबंधित मेटाडेटा जोड़ा जाता है।

यदि आप लाइट थीम सेट कर रहे हैं, तो आपको `colorScheme` और `isDarkTheme` दोनों सेटिंग्स को एक साथ अपडेट करना चाहिए।

```dart
final lightTheme = TutisellaTheme(
  background: Color(0xFFFFFF),
  primary: Color(0x111111),
  onPrimary: Color(0xFFFFFF),
  surface: Color(0xF5F5F5),
  textColor: Color(0x111111),
  secondaryTextColor: Color(0x666666),
  borderColor: Color(0xE5E5E5),
  colorScheme: .light,
);

Page(
  path: '/',
  isDarkTheme: false,
  theme: lightTheme,
  builder: (_) => [
    .h1('लाइट थीम'),
    .p('पृष्ठ हल्के रंग की योजना में दिखाई देता है।'),
  ],
)
```

उपयोगकर्ता की सिस्टम प्राथमिकता के अनुकूल होने के लिए आप `colorScheme: .lightDark` दे सकते हैं और बिना कोई रंग दिए Tutisella! के अंतर्निर्मित लाइट/डार्क रंग ट्रांज़िशन का लाभ उठा सकते हैं।

## 4. फ़ॉन्ट

Tutisella! डिफ़ॉल्ट रूप से अपने अंदर से `Geist Sans`, `Geist Mono` और `Poppins` फ़ॉन्ट प्रदान करता है। इनके लिए किसी बाहरी पते की आवश्यकता नहीं होती।

पृष्ठ का सामान्य फ़ॉन्ट बदलने के लिए आप `fontFamily` पैरामीटर का उपयोग कर सकते हैं।

```dart
final theme = TutisellaTheme(
  fontFamily: .sansSerif,
);
```

यदि आप कोई कस्टम फ़ॉन्ट नाम देना चाहते हैं, तो आप `FontFamily.named` का उपयोग कर सकते हैं। फ़ॉलबैक के साथ एक से अधिक फ़ॉन्ट परिभाषित करने के लिए `FontFamily.fallbacks` उपलब्ध है।

```dart
final theme = TutisellaTheme(
  fontFamily: .fallbacks([
    .named('Ubuntu Mono'),
    .monospace,
  ]),
);
```

यदि आप किसी ऐसे फ़ॉन्ट का उपयोग करने जा रहे हैं जो सिस्टम में इंस्टॉल नहीं है, तो उसे `imports` के माध्यम से पृष्ठ में लोड करना न भूलें।

```dart
Page(
  path: '/',
  imports: [
    Import.googleFont('Ubuntu Mono', weights: [400, 700]),
  ],
  theme: TutisellaTheme(
    fontFamily: .fallbacks([
      .named('Ubuntu Mono'),
      .monospace,
    ]),
  ),
  builder: (_) => [
    .h1('कस्टम फ़ॉन्ट'),
  ],
)
```

किसी स्थानीय फ़ॉन्ट फ़ाइल को लोड करने के लिए आप `Import.localFont('फ़ॉन्टनाम', 'fonts/font.woff2')` का उपयोग कर सकते हैं।

### तैयार FontFamily मान

| मान | समतुल्य |
|---|---|
| `FontFamily.systemUi` | ऑपरेटिंग सिस्टम फ़ॉन्ट |
| `FontFamily.sansSerif` | सामान्य सैंस-सेरिफ़ फ़ॉन्ट |
| `FontFamily.serif` | सेरिफ़ फ़ॉन्ट |
| `FontFamily.monospace` | निश्चित चौड़ाई वाला फ़ॉन्ट |
| `FontFamily.uiSansSerif` | इंटरफ़ेस सैंस-सेरिफ़ फ़ॉन्ट |
| `FontFamily.uiSerif` | इंटरफ़ेस सेरिफ़ फ़ॉन्ट |
| `FontFamily.uiMonospace` | इंटरफ़ेस निश्चित चौड़ाई वाला फ़ॉन्ट |
| `FontFamily.uiRounded` | गोल किनारों वाला इंटरफ़ेस फ़ॉन्ट |

## 5. ब्लॉकों को एक साथ स्टाइल करना

रंगों के अलावा, आप `TutisellaTheme` के माध्यम से सभी शीर्षकों, सभी बटनों या सभी इनपुट फ़ील्ड के रूप को अलग-अलग कस्टमाइज़ कर सकते हैं।

```dart
final theme = TutisellaTheme(
  primary: Colors.turquoise,
  onPrimary: Color(0x0A0A0A),
  h1: Decoration(
    fontSize: .px(40),
    letterSpacing: .px(-1),
  ),
  button: Decoration(
    borderRadius: .px(10),
    padding: .symmetric(vertical: 10, horizontal: 20),
  ),
  input: Decoration(
    borderRadius: .px(8),
  ),
);
```

यहाँ दी गई स्टाइल कम प्राथमिकता वाले सेलेक्टर के साथ लागू होती हैं। यानी जब आप किसी ब्लॉक को उसका अपना `decoration` पैरामीटर देते हैं, तो ब्लॉक की अपनी स्टाइल हमेशा थीम की स्टाइल को ओवरराइड कर देती है।

### कस्टमाइज़ किए जा सकने वाले फ़ील्ड

| श्रेणी | पैरामीटर |
|---|---|
| सामान्य | `body`, `text` |
| टेक्स्ट | `h1`, `h2`, `h3`, `h4`, `h5`, `h6`, `paragraph` |
| मीडिया | `image`, `video`, `audio` |
| फ़ॉर्म और इंटरैक्शन | `button`, `input`, `checkbox`, `radio`, `range`, `select`, `textarea`, `form`, `label` |
| तालिका | `table`, `tableHeader`, `tableRow`, `tableCell` |
| नेविगेशन और सूची | `link`, `navigation`, `list`, `listItem` |
| विंडो और कार्ड | `dialog`, `modal`, `toast`, `popup`, `card` |

### कस्टम CSS नियम (cssRules)

जहाँ तैयार फ़ील्ड पर्याप्त न हों, वहाँ आप क्लास नामों या सेलेक्टर के लिए `cssRules` मैप का उपयोग कर सकते हैं।

```dart
final theme = TutisellaTheme(
  cssRules: {
    '.ozel-kart': Decoration(
      backgroundColor: Color(0x1E1E1E),
      padding: .px(16),
      borderRadius: .px(12),
    ),
    '.ozel-kart:hover': Decoration(
      borderColor: Colors.turquoise,
    ),
  },
);
```

### डिफ़ॉल्ट स्टाइल बंद करना (useDefaults)

Tutisella! शुरुआत में `button`, `input`, `h1`, `p` और विंडो क्लास के लिए एक आधुनिक बेस स्टाइल पैकेज और डिफ़ॉल्ट फ़ॉन्ट लोड करता है। यदि आप शुरू से पूरी तरह से अपनी खुद की CSS संरचना बनाना चाहते हैं, तो आप `useDefaults: false` दे सकते हैं।

```dart
final rawTheme = TutisellaTheme(
  useDefaults: false,
);
```

जब `useDefaults: false` होता है, तो डिफ़ॉल्ट फ़ॉन्ट और तैयार घटक स्टाइल पृष्ठ में नहीं जोड़े जाते हैं। केवल आपके द्वारा परिभाषित रंग वेरिएबल, घटक स्टाइल और `cssRules` ही उत्पन्न किए जाते हैं।

## 6. पिकर थीम और टेक्स्ट

यदि आप दिनांक, समय, रंग या मान पिकर का उपयोग करते हैं, तो आप उनके रूप और भाषा सेटिंग्स को भी थीम से जोड़ सकते हैं।

```dart
final theme = TutisellaTheme(
  pickerTheme: PickerTheme(
    primaryColor: Colors.turquoise,
    borderRadius: 12,
  ),
  pickerTexts: PickerTexts(
    cancel: 'रद्द करें',
    confirm: 'चुनें',
  ),
  pickerSettings: PickerSettings(
    language: 'tr',
    mondayFirst: true,
    use24HourFormat: true,
  ),
);
```

| पैरामीटर | प्रकार | विवरण |
|---|---|---|
| `pickerTheme` | `PickerTheme` | पिकर के रंग, फ़ॉन्ट और कॉर्नर रेडियस निर्धारित करता है। |
| `pickerTexts` | `PickerTexts` | रद्द करें, पुष्टि करें, महीने और दिन के नाम जैसे टेक्स्ट कस्टमाइज़ करता है। |
| `pickerSettings` | `PickerSettings` | भाषा, 24-घंटे का प्रारूप, सप्ताह का पहला दिन और दिनांक का क्रम सेट करता है। |

## 7. सामान्य गलतियाँ

**मैंने लाइट थीम बनाई, लेकिन फ़ॉर्म फ़ील्ड या स्क्रॉलबार डार्क ही रह गए।**
सुनिश्चित करें कि आपने `Page` में `isDarkTheme: false` और `TutisellaTheme` में `colorScheme: .light` दोनों सेटिंग्स दी हैं।

**कस्टम फ़ॉन्ट लोड नहीं हो रहा है।**
`FontFamily.named` केवल ब्राउज़र को बताता है कि कौन सा फ़ॉन्ट खोजना है। यदि फ़ॉन्ट अंतर्निर्मित नहीं है, तो इसे `Import.googleFont(...)` या `Import.localFont(...)` के साथ पृष्ठ में जोड़ना न भूलें।

**मैंने थीम में बटन का रंग बदला, लेकिन मेरा बटन नहीं बदला।**
यदि आपने बटन के अपने `decoration` पैरामीटर में `backgroundColor` परिभाषित किया है, तो वह रंग थीम की स्टाइल को ओवरराइड कर देता है। सामान्य स्टाइल लागू होने के लिए ब्लॉक पर दी गई कस्टम पृष्ठभूमि को हटा दें।

**मुझे हर पृष्ठ पर बार-बार थीम लिखनी पड़ रही है।**
एक ही `TutisellaTheme` ऑब्जेक्ट या गेटर परिभाषित करें और अपने सभी पृष्ठों के `theme` पैरामीटर को वही ऑब्जेक्ट दें।

## सारांश

| आवश्यकता | उपयोग करें |
|---|---|
| एप्लिकेशन के रंग निर्धारित करना | `background`, `primary`, `surface`, `textColor` |
| डार्क या लाइट मोड चुनना | `colorScheme` और `Page.isDarkTheme` |
| फ़ॉन्ट बदलना | `fontFamily` और आवश्यकतानुसार `Page.imports` |
| सभी शीर्षकों या बटनों को स्टाइल करना | `h1`, `button`, `input` जैसे `Decoration` फ़ील्ड |
| कस्टम सेलेक्टर नियम लिखना | `cssRules` |
| अंतर्निर्मित स्टाइल को अक्षम करना | `useDefaults: false` |
| पिकर को थीम के अनुरूप बनाना | `pickerTheme`, `pickerTexts`, `pickerSettings` |
