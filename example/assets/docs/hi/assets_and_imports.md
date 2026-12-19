# एसेट्स और इम्पोर्ट

किसी साइट में केवल Dart कोड ही नहीं होता; छवियाँ, JSON दस्तावेज़, Markdown फ़ाइलें, फ़ॉन्ट और बाहरी CSS/JS फ़ाइलें भी एप्लिकेशन का हिस्सा होती हैं।

Tutisella!, प्रोजेक्ट फ़ाइलों को पढ़ने और प्रकाशित करने के लिए `Assets`, तथा पेज के `head` भाग में बाहरी या स्थानीय संसाधन जोड़ने के लिए `Import` क्लास प्रदान करता है।

## 1. स्टैटिक फ़ाइलें प्रकाशित करना (`Assets.get`)

प्रोजेक्ट रूट का `assets/` फ़ोल्डर, सर्वर शुरू होने पर स्वचालित रूप से `/assets/...` पते के माध्यम से बाहर के लिए उपलब्ध हो जाता है।

```dart
Block.image(
  '/assets/images/logo.png',
  alt: 'Logo',
)
```

यदि फ़ाइल के नाम में रिक्त स्थान या विशेष वर्ण हों, तो पते को सुरक्षित रूप से एन्कोड करने के लिए आप `Assets.get` हेल्पर का उपयोग कर सकते हैं।

```dart
final url = Assets.get('images/kapak görseli.png');
```

यह कॉल `/assets/images/kapak%20g%C3%B6rseli.png` पता बनाता है।

## 2. फ़ाइल और JSON पढ़ना (`readFile` और `readJson`)

`Assets`, `assets/` फ़ोल्डर में मौजूद टेक्स्ट और JSON फ़ाइलों को पढ़ने के लिए दो एसिंक्रोनस मेथड प्रदान करता है।

```dart
final markdown = await Assets.readFile('docs/quick_started.md');
final items = await Assets.readJson('docs.json') as List;
```

| मेथड | रिटर्न | विवरण |
|---|---|---|
| `Assets.get(path)` | `String` | दिए गए फ़ाइल पथ के लिए सुरक्षित `/assets/...` पता बनाता है। |
| `Assets.readFile(path)` | `Future<String>` | फ़ाइल को टेक्स्ट के रूप में पढ़ता है। |
| `Assets.readJson(path)` | `Future<dynamic>` | फ़ाइल को पढ़कर `jsonDecode` से पार्स करता है। |

> सुरक्षा कारणों से `..`, `.`, `\` या `:` वाले पथों की अनुमति नहीं है; अमान्य पथ देने पर `ArgumentError` फेंका जाता है।

### सर्वर और क्लाइंट में `Assets` का अंतर

`Assets.readFile` और `Assets.readJson` दोनों वातावरणों में काम करते हैं, लेकिन पृष्ठभूमि में अलग-अलग तरीकों का उपयोग करते हैं:

- **सर्वर पर:** सीधे `assets/` फ़ोल्डर से फ़ाइल सिस्टम पढ़कर जवाब देता है। पेज रेंडर होने से पहले `handle` के अंदर डेटा पढ़कर `Server.getPage(..., data: ...)` से भेजना तेज़ भी होता है और सर्च इंजन के लिए शुरुआती HTML में तैयार सामग्री भी देता है।
- **क्लाइंट पर (ब्राउज़र में):** `/assets/...` पते पर `GET` अनुरोध (`fetch`) भेजकर फ़ाइल डाउनलोड करता है।

क्लाइंट साइड पर हर बार पेज रेंडर होने पर दोबारा `fetch` न करने के लिए, पढ़ने का काम `initState` के अंदर करके `setState()` कॉल करें या डेटा सीधे सर्वर के `handle` से `data` के माध्यम से भेजें।

## 3. बिल्ट-इन पैकेज एसेट्स (`getTutisellaAsset`)

Tutisella! पैकेज के अपने अंदर आने वाले लोगो या बिल्ट-इन एसेट्स को सर्वर से एक्सेस करने के लिए `getTutisellaAsset` का उपयोग किया जाता है।

```dart
final path = await getTutisellaAsset('images/logo/tutisella-logo-4096x4096.svg');
```

ब्राउज़र की तरफ़ ये बिल्ट-इन फ़ाइलें `/_tutisella/assets/...` उपसर्ग के साथ परोसी जाती हैं। उदाहरण के लिए डिफ़ॉल्ट लोगो पते को `/_tutisella/assets/images/logo/tutisella-logo-4096x4096.svg` से एक्सेस किया जा सकता है।

## 4. पेज में संसाधन जोड़ना (`Import`)

किसी पेज में कस्टम Google Font, स्थानीय फ़ॉन्ट, बाहरी CSS, JavaScript या आइकन जोड़ने के लिए आप `Page` के अंदर `imports` सूची का उपयोग कर सकते हैं।

```dart
Page(
  path: '/',
  imports: [
    Import.googleFont('Ubuntu Mono', weights: [400, 700]),
    Import.localFont('OzelFont', 'fonts/ozel.woff2', weight: 600),
    Import.css('/assets/styles/custom.css'),
    Import.js('/assets/scripts/analytics.js'),
    Import.favicon('/assets/favicon.ico'),
  ],
  builder: (_) => [
    .h1('Özel Kaynaklar'),
  ],
)
```

| कंस्ट्रक्टर | विवरण |
|---|---|
| `Import.googleFont(name, {weights})` | Google Fonts के माध्यम से `display=swap` के साथ फ़ॉन्ट लोड करता है। |
| `Import.localFont(name, path, {weight, italic})` | `assets/` के अंदर की स्थानीय फ़ॉन्ट फ़ाइल के लिए `@font-face` बनाता है। |
| `Import.css(url)` | पेज से बाहरी या स्थानीय CSS स्टाइल फ़ाइल जोड़ता है। |
| `Import.js(url, {defer = true})` | JavaScript फ़ाइल जोड़ता है। डिफ़ॉल्ट रूप से `defer` जोड़ता है। |
| `Import.favicon(url)` | पेज के लिए कस्टम टैब आइकन जोड़ता है। |

`Import.localFont` दूसरे पैरामीटर के रूप में `assets/` फ़ोल्डर के सापेक्ष फ़ाइल पथ लेता है (जैसे `fonts/ozel.woff2`) और `Assets.get` से पता स्वचालित रूप से बनाता है।

## 5. आम गलतियाँ

**मैंने `Assets.readFile('/assets/docs/a.md')` लिखा, लेकिन फ़ाइल नहीं मिली।**
`Assets.readFile` और `Assets.readJson` पहले से ही `assets/` फ़ोल्डर के अंदर से शुरू होते हैं। शुरुआत में `/assets/` जोड़े बिना `'docs/a.md'` या `'docs.json'` के रूप में लिखें।

**ब्राउज़र में हर क्लिक पर `Assets.readJson` कॉल फिर से चल रहा है।**
यदि आप पढ़ने का काम सीधे `builder` बॉडी में लिखते हैं, तो हर `setState()` के दौरान फिर से नेटवर्क अनुरोध होता है। पढ़ने का काम सर्वर पर `handle` के अंदर करके `data` से दें या `initState` में एक बार लोड करें।

**मैंने `Import.localFont` जोड़ा, लेकिन फ़ॉन्ट दिखाई नहीं दे रहा है।**
`Import.localFont` केवल पेज को फ़ाइल से परिचित कराता है। टेक्स्ट द्वारा इस फ़ॉन्ट का उपयोग करने के लिए आपको `TutisellaTheme` या `Decoration` में `fontFamily: .named('OzelFont')` परिभाषा भी जोड़नी होगी।

**मैंने `assets/` फ़ोल्डर में नई छवि रखी, लेकिन सर्वर 404 लौटा रहा है।**
सर्वर शुरू होने पर `assets/` फ़ोल्डर का मौजूद होना ज़रूरी है। सुनिश्चित करें कि नए जोड़े गए फ़ोल्डर पहचाने गए हैं और `assets/` के बाद पथ केस-सेंसिटिव रूप से सही लिखा गया है।

## सारांश

| आवश्यकता | उपयोग करें |
|---|---|
| छवि या मीडिया पता बनाना | `Assets.get('images/a.png')` |
| टेक्स्ट या Markdown फ़ाइल पढ़ना | `await Assets.readFile('docs/giris.md')` |
| JSON डेटा पढ़ना | `await Assets.readJson('data.json')` |
| पैकेज के अंदर का बिल्ट-इन एसेट पथ पाना | `await getTutisellaAsset('...')` |
| Google Fonts लोड करना | `Import.googleFont('...')` |
| स्थानीय फ़ॉन्ट लोड करना | `Import.localFont('Ad', 'fonts/a.woff2')` |
| कस्टम CSS या JS जोड़ना | `Import.css(...)` / `Import.js(...)` |
