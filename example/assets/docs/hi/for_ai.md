# AI के लिए Tutisella!

नमस्ते! यदि आपसे Tutisella! का उपयोग करके एक वेब एप्लिकेशन बनाने को कहा गया है, तो आप सही जगह पर हैं। यह संक्षिप्त गाइड आपको एक ही पृष्ठ पर फ़्रेमवर्क की सभी सुविधाओं को तेज़ी से देखने के लिए तैयार की गई है।

## 1. Tutisella! क्या है और इंस्टॉलेशन

Tutisella! पूरी तरह से Dart में लिखा गया एक फ़ुल-स्टैक वेब फ़्रेमवर्क है जो सर्वर और ब्राउज़र दोनों पक्षों पर काम करता है। यह सर्वर पर HTML/CSS उत्पन्न करता है और क्लाइंट Dart कोड को JavaScript में संकलित (compile) करता है। इसके लिए Flutter, Node.js या किसी अलग SDK की आवश्यकता नहीं होती (Dart SDK `3.14.2`+ पर्याप्त है)।

```bash
dart create -t console my_app
cd my_app
dart pub add tutisella
dart run bin/my_app.dart
```

अनुशंसित प्रोजेक्ट संरचना:

```text
my_app/
├── assets/
│   ├── docs/
│   └── lang/
└── bin/
    ├── my_app.dart
    ├── app.dart
    ├── app/
    │   ├── pages/
    │   ├── schemas/
    │   └── constants/
    └── server/
        └── handles/
```

सामान्य इम्पोर्ट: `import 'package:tutisella/tutisella.dart';` (`src/` के अंतर्गत सीधे इम्पोर्ट न करें)। `app.dart` को एंट्री फ़ाइल के समान निर्देशिका में होना चाहिए। डिफ़ॉल्ट पता `http://localhost:8884` है।

## 2. शुरुआत (`Tutisella().init`)

```dart
import 'package:tutisella/tutisella.dart';
import 'app.dart';

Future<void> main() => Tutisella().init(
  pages,
  isDebugMode: true,
  systemLanguage: .trTR,
  defaultLanguage: 'tr',
  languages: ['tr', 'en'],
  sharedFiles: ['app/constants/shared.dart'],
  seo: const Seo(title: 'मेरा ऐप', description: 'विवरण', language: 'tr'),
  handle: (request) async => null,
);
```

- `init()` के अंदर `pages()` का परिणाम नहीं, बल्कि `pages` फ़ंक्शन दें।
- `isDebugMode: true`: 500 ms फ़ाइल निगरानी, स्वचालित पुनः संकलन, `/_tutisella/version` के साथ लाइव रीलोड और सर्च इंजन के लिए `noindex`।
- `isDebugMode: false` (या `TUTISELLA_CONTAINER=1`): प्रोडक्शन मोड।
- अन्य महत्वपूर्ण पैरामीटर: `fileUpload`, `generateDocker`, `gzip`, अनुरोध कतार (`RequestQueue`), `onClientLOG`, `onClientError`।

## 3. `Page` और `Block`

प्रत्येक पृष्ठ एक `Page` ऑब्जेक्ट है और प्रत्येक UI तत्व एक `Block` ऑब्जेक्ट है। जब संदर्भ `Block` हो, तो Dart dot shorthand (`.h1()`, `.column()`) का उपयोग किया जा सकता है।

```dart
Page homePage() => Page(
  path: '/',
  exportStatic: true,
  cacheEnabled: true,
  preloadEnabled: true,
  cacheDuration: const Duration(minutes: 5),
  pageStarted: () {},
  pageClosed: () {},
  builder: (data) => [
    .column(
      mainAlignment: .center,
      crossAlignment: .center,
      gap: .px(12),
      contents: [
        .h1('स्वागत है!'),
        .p('Tutisella Framework'),
        .button(text: 'आगे बढ़ें', onClick: (_) => Navigator.goPage('/about')),
      ],
    ),
  ],
);
```

मुख्य घटक:

| श्रेणी | घटक |
|---|---|
| लेआउट | `.row`, `.column`, `.stack`, `.positioned`, `.wrap`, `.grid`, `.center`, `.spacer`, `.sizedBox` |
| टेक्स्ट | `.h1`–`.h6`, `.p`, `.span`, `.strong`, `.code`, `.pre`, `.rich`, `.markdown` |
| मीडिया | `.image`, `.video`, `.audio`, `.icon`, `.svg`, `.canvas`, `.iframe` |
| फ़ॉर्म | `.form`, `.inputText`, `.password`, `.email`, `.checkbox`, `.select`, `.textarea` |
| बटन | `.button`, `.submit`, `.reset` |
| सूची और तालिका | `.ordered`, `.unordered`, `.item`, `.listView`, `.table`, `.tableRow`, `.tableCell`, `.tableHeader` |
| नेविगेशन | `.link`, `.nav`, `.download` |

कस्टम टैग के लिए `Block(tag: 'section', id: 'hero', contents: [...])` का उपयोग करें, और पुन: उपयोग करने योग्य भागों के लिए `Block` या `List<Block>` लौटाने वाले Dart फ़ंक्शन लिखें।

## 4. `Decoration`, `TutisellaTheme` और रिस्पॉन्सिव डिज़ाइन

`Decoration` के साथ CSS नियमों को Dart ऑब्जेक्ट के रूप में परिभाषित किया जाता है:

```dart
Decoration(
  width: .pxResponsive(isDesktop: 960, isTablet: 680, isMobile: 340),
  padding: .pxResponsive(isDesktop: 24, isMobile: 12),
  backgroundColor: Color(0x171717),
  color: Colors.white,
  borderRadius: .px(12),
  cursor: .pointer,
  raw: {'user-select': 'none'},
)
```

- माप इकाइयाँ: `.px()`, `.percent()`, `.vw()`, `.vh()` और पिक्सेल-आधारित वर्गों में `.pxResponsive(isDesktop: ..., isTablet: ..., isMobile: ...)`।
- समृद्ध स्टाइल टूल: `Colors`, `Gradient`, `ScrollBar`, `boxShadow`, `backdropFilter`, `transition`, `transform`, `copyWith()`, `merge()`।
- पृष्ठ-स्तरीय थीम: `TutisellaTheme(background: ..., primary: ..., surface: ..., textColor: ..., colorScheme: .dark)` ऑब्जेक्ट को `Page.theme` पैरामीटर में दें।
- `Page.info` ब्रेकपॉइंट: `isMobile` (`<768`), `isTablet` (`768..1023`), `isDesktop` (`>=1024`)। इसके अलावा `width`, `height`, `isPortrait`, `isBrowser`, `isDebugMode`, `isStatic`, `path`, `queryParameters`, `prefersDarkMode`, `seo`। सर्वर डिफ़ॉल्ट `1024x768` माना जाता है।

## 5. `Attributes` और ईवेंट

HTML एट्रिब्यूट्स और ईवेंट `attributes: Attributes(...)` या समर्थित ब्लॉक में सीधे पैरामीटर (`onClick`, `onInput` आदि) के माध्यम से दिए जाते हैं:

```dart
Block.inputText(
  id: 'username',
  placeholder: 'उपयोगकर्ता नाम',
  attributes: Attributes(
    onMouseEnter: HtmlOnMouseEnter((_) => print('ऊपर है')),
  ),
  onInput: (details) => print(details.value),
)
```

`EventDetails` के माध्यम से `value`, `checked`, `key`, `clientX`, `clientY`, `target`, `currentTarget` और `preventDefault()` का उपयोग किया जा सकता है।

## 6. स्टेट प्रबंधन (`setState` और `State`)

- `setState()`: बिना पैरामीटर के कॉल किया जाता है; Dart वेरिएबल बदलने के बाद पृष्ठ ट्री का पुनर्मूल्यांकन करता है और बदले हुए DOM नोड्स को अपडेट करता है।
- `State(id)`: एक निश्चित ID वाले एकल घटक को सीधे प्रबंधित करता है: `setText()`, `setValue()`, `getValue()`, `getText()`, `setVisible()`, `setDecoration()`, `setAttributes()`, `setContents()`, `setBlock()`, `setChecked()`, `setEnabled()`, `addContent()`, `removeContent()`, `getWidth()`, `getHeight()`, `focus()`, `blur()`, `remove()`, `reset()`।

## 7. रूटिंग और `handle`

पृष्ठों को `pages()` सूची में जोड़ें। डायनामिक रूट (`/product/:id` -> `data['routeParams']['id']`) का मूल्यांकन स्थिर रूट के बाद किया जाता है।

- नेविगेशन: `Navigator.goPage()`, `replacePage()`, `backPage()`, `forwardPage()`, `reloadPage()`, `preloadPage()`, `clearPageCache()` और `.link()`।
- `handle(request)`: सर्वर पर कस्टम API या डायनामिक पृष्ठ प्रतिक्रिया लौटाने के लिए उपयोग किया जाता है। सामान्य प्रवाह जारी रखने के लिए `null` लौटाएं।
- `Server.getPage('/product/123', data: {...})`: केवल `handle` के अंदर उपयोग किया जाता है; दिया गया पता अनुरोध पते से मेल खाना चाहिए। चूंकि `data` ब्राउज़र को भेजा जाता है, इसलिए इसमें गोपनीय जानकारी न डालें।

## 8. सर्वर-क्लाइंट संचार और सुरक्षा

```dart
final result = await Client.send('/api/hello', {'name': 'JeaFriday'});
```

सर्वर पक्ष पर `Server.read(request)` (जो विधि, मूल, सामग्री प्रकार, आकार और टाइमआउट की जांच करता है) और `Server.reply({...})` का उपयोग किया जाता है। डेटा स्थानांतरण त्रुटियों के लिए `TransferException` उपलब्ध है।

सुरक्षा और अलगाव (isolation):

- `DependencyCheck`: AST के साथ सर्वर और क्लाइंट डिपेंडेंसी ट्री को स्कैन करता है; यदि `app.dart` के अंदर `dart:io`, `dart:isolate`, `dart:ffi`, `shelf` या सर्वर मॉड्यूल पाए जाते हैं, तो संकलन रद्द कर देता है।
- साझा शुद्ध स्थिरांक/मॉडल फ़ाइलें `sharedFiles` के साथ निर्दिष्ट की जाती हैं।
- `Assets.readFile` / `Assets.readJson` केवल `assets/` के अंतर्गत पढ़ता है; `..`, `.`, `\`, `:` वाले पथों को अस्वीकार करता है।

## 9. बहु-भाषा (`Lang`)

- `assets/lang/<lang>.json` फ़ाइलें (`tr.json`, `en.json`...) कुंजी-मान शब्दकोश रखती हैं (`{name}` प्लेसहोल्डर समर्थित हैं)।
- जब `init()` में `languages` और `defaultLanguage` दिए जाते हैं, तो पते स्वचालित रूप से `/<lang>/...` उपसर्ग प्राप्त करते हैं, रूट `/` डिफ़ॉल्ट भाषा पर रीडायरेक्ट होता है, और प्रत्येक भाषा के लिए `sitemap.xml` उत्पन्न होता है।
- क्लाइंट और सर्वर पर: `Lang.current`, `Lang.defaultCode`, `Lang.supported`, `Lang.get('key')`, `Lang.set('en')`।
- कंसोल भाषा (`systemLanguage`): `.trTR`, `.enEN`, `.deDE`, `.frFR`, `.zhCN`, `.ptPT`, `.arSA`, `.hiIN`, `.azAZ`, `.koKR`, `.jaJP`।

## 10. एसेट्स, इम्पोर्ट, Markdown और कोड

- `Assets.get('logo.png')`, `await Assets.readFile('...')`, `await Assets.readJson('...')`।
- `Page.imports`: `Import.googleFont('Ubuntu Mono')`, `Import.css('/assets/style.css')`, `Import.js('/assets/script.js')`।
- `Block.markdown(text)` और `Block.code(source, decoration: Decoration(highlightLanguage: 'dart'))`।

## 11. सत्र और संग्रहण

- सर्वर पर कुकी-आधारित `Session`: `Session.setSession()`, `Session.getSession()`, `Session.removeSession()` (प्राधिकरण में सर्वर सत्यापन करें)।
- ब्राउज़र में IndexedDB-आधारित `TutisellaDB('my_app')`: `add()`, `get()`, `getBox()`, `contains()`, `remove()`, `removeBox()`, `clear()`।

## 12. अंतर्निहित सिस्टम, फ़ाइल अपलोड और आइकन

| आवश्यकता | API |
|---|---|
| अधिसूचना | `showToast`, `showSuccessToast`, `showErrorToast`, `showWarningToast`, `showInfoToast` |
| डायलॉग और मोडल | `showDialog`, `closeDialog`, `showModal`, `modalButton`, `closeModal` |
| क्लिपबोर्ड | `Clipboard.copy`, `Clipboard.paste`, `Clipboard.clear` |
| पिकर | `showColorPicker`, `showDatePicker`, `showTimePicker`, `showDateTimePicker`, `showDateRangePicker`, `showNumberPicker`, `showItemPicker`, `showMultiItemPicker`, `showDurationPicker`, `showFilePicker`, `showFilesPicker`, `showImagePicker` |
| फ़ाइल अपलोड | `pickFile`, `FileUpload` (`onAuthorize`, `onApprove`, `onAccess`), `FileRules` |
| आइकन | `Block.icon`, `Icons`, `IconWeight` |

## 13. एनीमेशन और गेम इंजन

- ट्रांज़िशन ब्लॉक: `animatedOpacity`, `animatedScale`, `animatedRotation`, `animatedSlide`, `animatedContainer`, व्यवहार के लिए `Motion`।
- टाइमलाइन: `animate()`, `MotionFrame`, `MotionTimeline`।
- 2D गेम: `gameSurface()`, `startGame()`, `GameLoop`, `PhysicsWorld`, `PhysicsBody`, `ParticleEmitter`।

## 14. SEO, परिनियोजन और डिबगिंग

- `Seo`: शीर्षक, विवरण, canonical URL, favicon, Open Graph, Twitter कार्ड, robots और JSON-LD (`Tutisella().init()` वैश्विक, `Page` पृष्ठ-स्तरीय)।
- आउटपुट: `robots.txt`, `sitemap.xml`, `manifest.json`, स्टैटिक एक्सपोर्ट (`exportStatic: true` -> `build/static/`, केवल स्थिर रूट), Docker (`generateDocker`), स्वास्थ्य जांच (`/_tutisella/health`)।
- डिबगिंग: ब्राउज़र में `print()` और त्रुटियां `/_tutisella/log` के माध्यम से सर्वर टर्मिनल (`[CLIENT]`) पर भेजी जाती हैं; इन्हें `onClientLOG` और `onClientError` के साथ पकड़ा जा सकता है।

## 15. आंतरिक आर्किटेक्चर और AI के लिए महत्वपूर्ण नियम

- **प्रवाह:** सर्वर (`Shelf` -> `RequestQueue` -> `SessionMiddleware` -> `Server.dispatch` -> `Page.find` -> `Block.toHTML`, अनुरोध अलगाव के लिए Dart `Zone`) और क्लाइंट (`DependencyCheck` -> `Dart->JS` -> `initClient` -> `initReactiveClient` -> DOM diff)।
- Flutter विजेट (`BuildContext`, `StatelessWidget`, `StatefulWidget`) का उपयोग न करें।
- `app.dart` के अंदर `dart:io` या सर्वर-विशिष्ट कोड न जोड़ें।
- `Page.builder` सिंक्रोनस है; इसके अंदर `await`, निरंतर HTTP अनुरोध या टाइमर का उपयोग न करें (डेटा लोडिंग `handle`, `pageStarted` या ईवेंट में करें)।
- `setState()` बिना पैरामीटर के होता है; `State` के लिए एक अद्वितीय स्थिर ID दें।
- उपयोगकर्ता-विशिष्ट डेटा को सर्वर ग्लोबल वेरिएबल में संग्रहीत न करें।
- `/_tutisella/` पथों और उत्पन्न `main.js` फ़ाइल को न छुएं।
- किसी अज्ञात API को गढ़ें नहीं; सिग्नेचर जांचें और `dart analyze` से कोड सत्यापित करें।
