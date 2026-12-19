# प्रारंभिक फ़ंक्शन

एक Dart एप्लिकेशन के चलने की शुरुआत `main()` फ़ंक्शन से होती है। Tutisella! एप्लिकेशन में, हम इस फ़ंक्शन के अंदर एक `Tutisella` ऑब्जेक्ट बनाते हैं और `init()` मेथड को कॉल करते हैं।

`init()` मेथड एप्लिकेशन को कॉन्फ़िगर करने से लेकर क्लाइंट कोड को कंपाइल करने, HTTP सर्वर शुरू करने से लेकर आने वाले अनुरोधों को प्रबंधित करने तक कई कार्यों को संभालती है।

इस भाग में, हम `init()` मेथड के पैरामीटर और एप्लिकेशन शुरू होने के दौरान होने वाली प्रक्रियाओं की जांच करेंगे।

## 1. एप्लिकेशन शुरू करना

Tutisella! एप्लिकेशन शुरू करने का सबसे बुनियादी तरीका नीचे दिया गया है।

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

void main() {
  Tutisella().init(pages);
}
```

इस उपयोग में, Tutisella! सभी कॉन्फ़िगरेशन विकल्पों के लिए डिफ़ॉल्ट मानों का उपयोग करता है।

डेवलपमेंट प्रक्रिया के दौरान, हम आमतौर पर नीचे दिए गए कॉन्फ़िगरेशन का उपयोग करने की सलाह देते हैं।

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

void main() {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
  );
}
```

`init()` एक एसिंक्रोनस मेथड है जो `Future<void>` लौटाती है। यदि आप इनिशियलाइज़ेशन प्रक्रिया के पूरा होने की प्रतीक्षा करना चाहते हैं, तो आप `await` का उपयोग कर सकते हैं।

```dart
Future<void> main() async {
  await Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
  );
}
```

[सोर्स कोड देखें | Tutisella क्लास और init मेथड](https://github.com/Welverus/Tutisella/blob/main/lib/src/services/initialize.dart)

## 2. Init पैरामीटर

सोर्स कोड में `init()` मेथड की परिभाषा नीचे दी गई है।

```dart
Future<void> init(
  List<Page> Function() pages, {
  PrintLang systemLanguage = PrintLang.enEN,
  List<String> languages = const [],
  String? defaultLanguage,
  bool iWorkJustDesign = false,
  bool isDebugMode = false,
  List<String> sharedFiles = const [],
  Seo seo = const Seo(),
  Map<String, dynamic> manifestData = const {},
  bool generateDocker = true,
  String? dockerImage,
  FileUpload? fileUpload,
  int maxConcurrentRequests = 100,
  int maxQueuedRequests = 1000,
  Duration requestQueueTimeout = const Duration(seconds: 5),
  bool gzipEnabled = true,
  int gzipLevel = 6,
  int gzipMinSize = 1024,
  FutureOr<Response?> Function(Request request)? handle,
  Function(String e)? onClientError,
  Function(String log)? onClientLOG,
})
```

इन पैरामीटर में से केवल पहला पैरामीटर अनिवार्य है। अन्य पैरामीटर एप्लिकेशन की आवश्यकताओं के अनुसार कॉन्फ़िगर किए जा सकते हैं।

| पैरामीटर | डिफ़ॉल्ट | कार्य |
|---|---|---|
| `pages` | अनिवार्य | यह वह फ़ंक्शन है जो एप्लिकेशन के पेज प्रदान करता है। |
| `systemLanguage` | `.enEN` | सिस्टम संदेशों की भाषा निर्धारित करता है। |
| `languages` | `[]` | समर्थित एप्लिकेशन भाषाएं। खाली सूची बहुभाषी रूटिंग को बंद कर देती है। |
| `defaultLanguage` | `null` | डिफ़ॉल्ट एप्लिकेशन भाषा। यदि नहीं दी गई है या समर्थित नहीं है, तो सूची की पहली भाषा का उपयोग किया जाता है। |
| `iWorkJustDesign` | `false` | पिछले बिल्ड का उपयोग करने के लिए एक पुराना कॉन्फ़िगरेशन विकल्प है। |
| `isDebugMode` | `false` | डेवलपमेंट मोड को नियंत्रित करता है। |
| `sharedFiles` | `[]` | सर्वर और क्लाइंट के बीच साझा करने की अनुमति वाली फ़ाइलों को निर्धारित करता है। |
| `seo` | `Seo()` | एप्लिकेशन का सामान्य SEO कॉन्फ़िगरेशन निर्धारित करता है। |
| `manifestData` | `{}` | वेब एप्लिकेशन मैनिफेस्ट को कस्टमाइज़ करता है। |
| `generateDocker` | `true` | Docker कॉन्फ़िगरेशन फ़ाइलों के निर्माण को नियंत्रित करता है। |
| `dockerImage` | `null` | Docker बेस इमेज निर्धारित करता है। |
| `fileUpload` | `null` | फ़ाइल अपलोड सिस्टम को कॉन्फ़िगर करता है। |
| `maxConcurrentRequests` | `100` | एक साथ प्रोसेस किए जा सकने वाले अनुरोधों की संख्या निर्धारित करता है। |
| `maxQueuedRequests` | `1000` | कतार में प्रतीक्षा कर सकने वाले अनुरोधों की संख्या निर्धारित करता है। |
| `requestQueueTimeout` | `5 सेकंड` | यह निर्धारित करता है कि कोई अनुरोध कतार में कितने समय तक प्रतीक्षा कर सकता है। |
| `gzipEnabled` | `true` | Gzip संपीड़न को नियंत्रित करता है। |
| `gzipLevel` | `6` | संपीड़न स्तर निर्धारित करता है। |
| `gzipMinSize` | `1024` | संपीड़न के लिए बाइट्स में न्यूनतम प्रतिक्रिया आकार निर्धारित करता है। |
| `handle` | `null` | आने वाले HTTP अनुरोधों को प्रोसेस करने के लिए उपयोग किया जाता है। |
| `onClientError` | `null` | क्लाइंट से रिपोर्ट की गई त्रुटियों को कैप्चर करता है। |
| `onClientLOG` | `null` | क्लाइंट से भेजे गए अन्य लॉग रिकॉर्ड को कैप्चर करता है। |

## 3. Pages फ़ंक्शन

`init()` मेथड के पहले पैरामीटर का प्रकार नीचे दिया गया है।

```dart
List<Page> Function() pages
```

यह अभिव्यक्ति एक ऐसे फ़ंक्शन का प्रतिनिधित्व करती है जो कोई पैरामीटर नहीं लेता है और `List<Page>` लौटाता है।

इसे `app.dart` के अंदर नीचे दिए अनुसार परिभाषित किया जा सकता है।

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      .h1('Ana Sayfa'),
    ],
  ),
  Page(
    path: '/about',
    builder: (data) => [
      .h1('Hakkımızda'),
    ],
  ),
];
```

यहां एक महत्वपूर्ण विवरण है जिस पर आपको ध्यान देना चाहिए।

```dart
Tutisella().init(pages);
```

उपरोक्त उपयोग सही है।

```dart
Tutisella().init(pages());
```

यह उपयोग प्रकार असंगति का कारण बनता है।

| अभिव्यक्ति | प्रकार |
|---|---|
| `pages` | `List<Page> Function()` |
| `pages()` | `List<Page>` |

`pages` अभिव्यक्ति स्वयं फ़ंक्शन का प्रतिनिधित्व करती है, जबकि `pages()` अभिव्यक्ति फ़ंक्शन को निष्पादित करने के परिणामस्वरूप प्राप्त सूची का प्रतिनिधित्व करती है।

Tutisella! आवश्यकता पड़ने पर पेज सूची को फिर से बनाने में सक्षम होने के लिए स्वयं फ़ंक्शन को लेता है।

इस कारण से, आपको `pages()` के अंदर डेटाबेस कनेक्शन स्थापित करने या फ़ाइल बनाने जैसे कार्यों से बचना चाहिए जिन्हें आप केवल एक बार निष्पादित करना चाहते हैं।

Tutisella! क्लाइंट कोड को कंपाइल करते समय एंट्री फ़ाइल की डायरेक्टरी में स्थित `app.dart` फ़ाइल को भी इम्पोर्ट करता है और उसके अंदर के `pages` फ़ंक्शन का उपयोग करता है। इसलिए, इस फ़ाइल का नाम, स्थान और फ़ंक्शन का नाम महत्वपूर्ण है।

[Dart | फ़ंक्शन और फ़ंक्शन प्रकार](https://dart.dev/language/functions)

[सोर्स कोड देखें | क्लाइंट कंपाइलर](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile.dart)

## 4. डेवलपमेंट और रिलीज़ मोड

Tutisella! में दो बुनियादी वर्किंग मोड हैं। किस मोड का उपयोग किया जाएगा यह `isDebugMode` पैरामीटर द्वारा निर्धारित होता है।

### डेवलपमेंट मोड

```dart
Tutisella().init(
  pages,
  isDebugMode: true,
);
```

जब डेवलपमेंट मोड सक्षम होता है, तो Tutisella! प्रोजेक्ट के अंदर Dart फ़ाइलों में होने वाले बदलावों को ट्रैक करता है।

जब कोई बदलाव का पता चलता है, तो क्लाइंट कोड फिर से कंपाइल हो जाता है। जब कंपाइलेशन सफल होता है, तो ब्राउज़र नए संस्करण का पता लगाता है और पेज को रीफ़्रेश करता है।

इस तंत्र को **Live Reload** कहा जाता है।

Tutisella! 500 मिलीसेकंड के अंतराल पर फ़ाइल परिवर्तनों की जांच करता है।

सर्वर साइड पर चलने वाले `handle`, `init()` कॉन्फ़िगरेशन, या अन्य सर्वर कोड में किए गए परिवर्तनों को लागू करने के लिए आपको एप्लिकेशन को फिर से शुरू करना होगा।

### रिलीज़ मोड

```dart
Tutisella().init(
  pages,
  isDebugMode: false,
);
```

रिलीज़ मोड डिफ़ॉल्ट वर्किंग मोड है। क्लाइंट कोड कंपाइल किया जाता है, डिप्लॉयमेंट फ़ाइलें तैयार की जाती हैं, और यदि सक्षम है, तो स्टैटिक पेज आउटपुट बनाए जाते हैं।

| विशेषता | डेवलपमेंट मोड | रिलीज़ मोड |
|---|---|---|
| `isDebugMode` | `true` | `false` |
| सर्वर पता | `127.0.0.1` | `0.0.0.0` |
| पोर्ट | `8884` | `8884` |
| JavaScript कंपाइलेशन | है | है |
| स्वचालित रीकंपाइलेशन | है | नहीं है |
| Live Reload | है | नहीं है |
| स्टैटिक पेज निर्माण | नहीं है | वैकल्पिक |
| Docker फ़ाइल निर्माण | नहीं है | वैकल्पिक |
| अनिवार्य `noindex` | है | नहीं है |

`0.0.0.0` पता सर्वर को उपलब्ध IPv4 नेटवर्क इंटरफ़ेस पर सुनने की अनुमति देता है। इसलिए, रिलीज़ मोड में नेटवर्क पर एप्लिकेशन की पहुंच आपके फ़ायरवॉल और नेटवर्क कॉन्फ़िगरेशन पर निर्भर करती है।

### iWorkJustDesign

```dart
iWorkJustDesign: true,
```

यह पैरामीटर वर्तमान सोर्स कोड में मौजूद रहना जारी है। हालांकि, वर्तमान एप्लिकेशन में सुरक्षा कारणों से पिछले JavaScript बिल्ड का पुन: उपयोग करने की अनुमति नहीं है।

भले ही पैरामीटर सक्षम हो, रिलीज़ मोड में एक नया बिल्ड किया जाता है।

[सोर्स कोड देखें | DebugCompiler](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile_debug.dart)

## 5. सिस्टम भाषा

`systemLanguage` यह निर्धारित करता है कि Tutisella! द्वारा उत्पन्न सिस्टम संदेश किस भाषा में दिखाए जाएंगे।

```dart
Tutisella().init(
  pages,
  systemLanguage: PrintLang.trTR,
);
```

उपलब्ध भाषा विकल्प निम्नलिखित हैं।

| मान | भाषा |
|---|---|
| `PrintLang.trTR` | तुर्की |
| `PrintLang.enEN` | अंग्रेज़ी |

आप Dart की संदर्भ-आधारित संक्षिप्त लेखन सुविधा का लाभ उठाकर इसका उपयोग नीचे दिए अनुसार भी कर सकते हैं।

```dart
systemLanguage: .trTR,
```

यह पैरामीटर बिल्ड संदेशों, चेतावनियों, त्रुटि सूचनाओं और अन्य समर्थित सिस्टम लॉग को प्रभावित करता है।

आप `Seo` क्लास के `language` पैरामीटर के साथ अपनी वेबसाइट की सामग्री भाषा निर्धारित कर सकते हैं।

## 6. SEO और Manifest कॉन्फ़िगरेशन

Tutisella! आपको `init()` के माध्यम से एप्लिकेशन के सभी पेजों पर लागू होने वाली सामान्य SEO जानकारी को परिभाषित करने की अनुमति देता है।

```dart
Tutisella().init(
  pages,
  seo: const Seo(
    siteUrl: 'https://example.com',
    siteName: 'Kitaplığım',
    title: 'Kitaplığım',
    description: 'Kişisel kitap koleksiyonum.',
    language: 'tr',
    locale: 'tr_TR',
    author: 'JeaFriday',
    favicon: '/assets/images/favicon.png',
    faviconType: 'image/png',
  ),
);
```

यहां परिभाषित जानकारी एप्लिकेशन का सामान्य SEO कॉन्फ़िगरेशन बनाती है।

यदि किसी पेज की अपनी विशिष्ट SEO जानकारी है, तो Tutisella! सामान्य कॉन्फ़िगरेशन को पेज से संबंधित कॉन्फ़िगरेशन के साथ मर्ज करता है। पेज स्तर पर परिभाषित मानों को प्राथमिकता दी जाती है।

### Manifest

वेब एप्लिकेशन मैनिफेस्ट एक JSON दस्तावेज़ है जो ब्राउज़रों को एप्लिकेशन के नाम, आइकन, प्रारंभिक पते और प्रदर्शन शैली जैसी जानकारी प्रदान करता है।

```dart
Tutisella().init(
  pages,
  manifestData: {
    'name': 'Kitaplığım',
    'short_name': 'Kitaplık',
    'start_url': '/',
    'display': 'standalone',
    'background_color': '#FFFFFF',
    'theme_color': '#171717',
  },
);
```

Tutisella! मैनिफेस्ट के लिए आवश्यक बुनियादी मान SEO कॉन्फ़िगरेशन से उत्पन्न करता है। `manifestData` में आपके द्वारा दिए गए मान संबंधित डिफ़ॉल्ट फ़ील्ड को ओवरराइट कर देते हैं।

इनिशियलाइज़ेशन प्रक्रिया के दौरान नीचे दी गई फ़ाइलें स्वचालित रूप से बनाई जाती हैं।

```text
build/
├── main.js
├── manifest.json
├── robots.txt
└── sitemap.xml
```

| फ़ाइल | कार्य |
|---|---|
| `main.js` | इसमें ब्राउज़र में चलने वाला कंपाइल किया गया Dart कोड होता है। |
| `manifest.json` | इसमें वेब एप्लिकेशन की मैनिफेस्ट जानकारी होती है। |
| `robots.txt` | इसमें सर्च इंजन क्रॉलर के लिए नियम होते हैं। |
| `sitemap.xml` | इसमें सर्च इंजन को प्रस्तुत किए गए पेज पते होते हैं। |

[सोर्स कोड देखें | SEO कॉन्फ़िगरेशन](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/seo.dart)

[सोर्स कोड देखें | डिप्लॉयमेंट फ़ाइलों का निर्माण](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/deployment_files.dart)

## 7. SharedFiles और निर्भरता जांच

Tutisella! एप्लिकेशन में Dart कोड का उपयोग दो अलग-अलग निष्पादन वातावरण में किया जा सकता है।

- सर्वर पर चलने वाला Dart कोड।
- JavaScript में कंपाइल होकर ब्राउज़र में चलने वाला Dart कोड।

इन दोनों वातावरणों तक पहुंचने वाले संसाधन एक-दूसरे से भिन्न होते हैं। उदाहरण के लिए, सर्वर पर उपयोग किए जाने वाले डेटाबेस कनेक्शन या निजी API कुंजी को क्लाइंट कोड में शामिल करने से एक गंभीर सुरक्षा समस्या हो सकती है।

Tutisella! कंपाइलेशन के दौरान सर्वर और क्लाइंट निर्भरता की जांच करके अनधिकृत फ़ाइल साझाकरण का पता लगाता है।

हालांकि, आप कुछ फ़ाइलों का उपयोग दोनों वातावरणों में करना चाह सकते हैं।

```text
bin/
├── my_app.dart
├── app.dart
├── server/
│   └── database.dart
└── shared/
    └── book.dart
```

उदाहरण के लिए, मान लें कि `book.dart` के अंदर एक डेटा मॉडल है जिसका उपयोग हम सर्वर और क्लाइंट दोनों पर करेंगे।

```dart
class Book {
  final String title;
  final String author;

  const Book({
    required this.title,
    required this.author,
  });
}
```

हम इस फ़ाइल को दोनों वातावरणों के बीच साझा करने की स्पष्ट अनुमति दे सकते हैं।

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'shared/book.dart',
  ],
);
```

फ़ाइल पथ एप्लिकेशन की एंट्री फ़ाइल की डायरेक्टरी के सापेक्ष हल किए जाते हैं।

आपको यह सुनिश्चित करना चाहिए कि `sharedFiles` में जोड़ी गई फ़ाइलें ब्राउज़र वातावरण में चलने के लिए उपयुक्त हैं और उनमें संवेदनशील जानकारी नहीं है।

[सोर्स कोड देखें | DependencyCheck](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/dependency_check.dart)

## 8. अनुरोध कतार और समवर्तीता

एक वेब सर्वर पर एक ही समय में बड़ी संख्या में HTTP अनुरोध भेजे जा सकते हैं। सर्वर की संसाधन खपत को नियंत्रित करने के लिए Tutisella! के अंदर एक अनुरोध कतार तंत्र मौजूद है।

```dart
Tutisella().init(
  pages,
  maxConcurrentRequests: 100,
  maxQueuedRequests: 1000,
  requestQueueTimeout: const Duration(seconds: 5),
);
```

इस कॉन्फ़िगरेशन में, सर्वर एक ही समय में अधिकतम 100 अनुरोधों को प्रोसेस करता है।

जब प्रोसेसिंग क्षमता भर जाती है, तो नए अनुरोधों को कतार में रखा जाता है। कतार में अधिकतम 1000 अनुरोध प्रतीक्षा कर सकते हैं।

जब कतार भर जाती है या किसी अनुरोध की प्रतीक्षा अवधि 5 सेकंड से अधिक हो जाती है, तो सर्वर `503 Service Unavailable` प्रतिक्रिया लौटाता है।

```text
Gelen HTTP İstekleri
         │
         ▼
  İşlem kapasitesi
         │
    ┌────┴────┐
    │         │
  Uygun      Dolu
    │         │
    ▼         ▼
  İşle     Kuyruğa al
              │
         ┌────┴────┐
         │         │
      Kapasite   Süre doldu
       açıldı    veya kuyruk dolu
         │         │
         ▼         ▼
       İşle       503
```

`requestQueueTimeout` केवल कतार में बिताए गए समय को सीमित करता है। यह उस अनुरोध के कुल चलने के समय को सीमित नहीं करता है जिसकी प्रोसेसिंग शुरू हो चुकी है।

आप इन मानों को सर्वर की प्रोसेसर क्षमता, मेमोरी की मात्रा और एप्लिकेशन द्वारा किए जाने वाले कार्यों के अनुसार निर्धारित कर सकते हैं।

[सोर्स कोड देखें | RequestQueue](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/request_queue.dart)

## 9. Gzip संपीड़न

Gzip एक संपीड़न विधि है जिसका उपयोग HTTP पर स्थानांतरित डेटा के आकार को कम करने के लिए किया जाता है।

यह Tutisella! के अंदर डिफ़ॉल्ट रूप से सक्षम है।

```dart
Tutisella().init(
  pages,
  gzipEnabled: true,
  gzipLevel: 6,
  gzipMinSize: 1024,
);
```

| पैरामीटर | विवरण |
|---|---|
| `gzipEnabled` | संपीड़न को सक्षम या अक्षम करता है। |
| `gzipLevel` | संपीड़न स्तर निर्धारित करता है। |
| `gzipMinSize` | संपीड़ित किए जा सकने वाले न्यूनतम प्रतिक्रिया आकार को निर्धारित करता है। |

HTML, CSS, JavaScript, JSON, XML और SVG जैसी सामग्री संपीड़न के लिए उपयुक्त है।

किसी प्रतिक्रिया को संपीड़ित करने से पहले, Tutisella! ब्राउज़र के Gzip समर्थन, सामग्री प्रकार, प्रतिक्रिया आकार और विभिन्न HTTP हेडर की जांच करता है।

उदाहरण के लिए, डिफ़ॉल्ट कॉन्फ़िगरेशन में 1024 बाइट्स से छोटी प्रतिक्रियाओं को संपीड़ित नहीं किया जाता है। कुकी या प्रमाणीकरण हेडर वाले अनुरोधों को भी संपीड़न के दायरे से बाहर रखा जाता है।

[सोर्स कोड देखें | GzipMiddleware](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/gzip.dart)

## 10. HTTP अनुरोध और क्लाइंट लॉग

`init()` के माध्यम से, आप सर्वर पर आने वाले अनुरोधों और क्लाइंट से भेजे गए लॉग रिकॉर्ड को कैप्चर कर सकते हैं।

```dart
Tutisella().init(
  pages,
  handle: (request) async {
    if (request.url.path == 'api/status') {
      return Server.reply({
        'online': true,
      });
    }

    return null;
  },
  onClientError: (error) {
    print('İstemci hatası: $error');
  },
  onClientLOG: (log) {
    print('İstemci günlüğü: $log');
  },
);
```

### handle

यह आपको एप्लिकेशन स्तर पर आने वाले HTTP अनुरोधों को प्रोसेस करने की अनुमति देता है। इस फ़ंक्शन के माध्यम से, आप पेज बना सकते हैं, API प्रतिक्रियाएं लौटा सकते हैं और उपयोगकर्ता प्रमाणीकरण कर सकते हैं।

### onClientError

यह आपको Tutisella! के क्लाइंट लॉग सिस्टम के माध्यम से सर्वर को रिपोर्ट की गई त्रुटियों को कैप्चर करने की अनुमति देता है।

### onClientLOG

यह आपको क्लाइंट द्वारा सर्वर को भेजे गए त्रुटि के अलावा अन्य लॉग रिकॉर्ड को कैप्चर करने की अनुमति देता है।

इन फ़ंक्शनों का उपयोग करके, आप अपना स्वयं का लॉग रिकॉर्डिंग सिस्टम बना सकते हैं या अपने एप्लिकेशन को किसी बाहरी त्रुटि ट्रैकिंग सेवा से जोड़ सकते हैं।

## 11. Docker और फ़ाइल अपलोड कॉन्फ़िगरेशन

Tutisella! एप्लिकेशन को Docker वातावरण में चलाने के लिए आवश्यक कॉन्फ़िगरेशन फ़ाइलों को स्वचालित रूप से बना सकता है।

```dart
Tutisella().init(
  pages,
  generateDocker: true,
);
```

उपयुक्त परिस्थितियों में, रिलीज़ मोड में नीचे दी गई फ़ाइलें बनाई जाती हैं।

```text
my_app/
├── .dockerignore
├── Dockerfile
└── docker-compose.yml
```

Tutisella! मौजूदा Docker कॉन्फ़िगरेशन फ़ाइलों को ओवरराइट नहीं करता है।

डिफ़ॉल्ट रूप से उपयोग किए जा रहे Dart SDK संस्करण के लिए उपयुक्त एक Docker इमेज चुनी जाती है। यदि आप चाहें, तो आप स्वयं बेस इमेज निर्धारित कर सकते हैं।

```dart
Tutisella().init(
  pages,
  generateDocker: true,
  dockerImage: 'dart:3.14.2-sdk',
);
```

यदि आप नहीं चाहते कि Docker फ़ाइलें स्वचालित रूप से बनें, तो आप `generateDocker` पैरामीटर को `false` पर सेट कर सकते हैं।

### FileUpload

`fileUpload` पैरामीटर का उपयोग Tutisella! के अंतर्निहित फ़ाइल अपलोड और फ़ाइल सर्विंग तंत्र को कॉन्फ़िगर करने के लिए किया जाता है।

चूंकि इसका डिफ़ॉल्ट मान `null` है, इसलिए फ़ाइल अपलोड सिस्टम शुरू में अक्षम होता है।

यह पैरामीटर एक `FileUpload` ऑब्जेक्ट स्वीकार करता है। फ़ाइल अपलोड डायरेक्टरी और एक्सेस नियम संबंधित क्लास के माध्यम से कॉन्फ़िगर किए जाते हैं।

[सोर्स कोड देखें | FileUpload](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/file_upload_server.dart)

## 12. Init बैकग्राउंड में कैसे काम करता है?

जब हम `Tutisella().init()` मेथड को कॉल करते हैं, तो तैयारी के कई कार्य किए जाते हैं।

हम इस प्रक्रिया को सरल बनाकर नीचे दिए अनुसार दिखा सकते हैं।

```text
main()
  │
  └── Tutisella().init()
          │
          ├── Sistem dilini belirle
          ├── Yapılandırma değerlerini doğrula
          ├── İstek kuyruğunu oluştur
          ├── SEO yapılandırmasını hazırla
          ├── Statik kaynakları hazırla
          ├── Dosya yükleme sistemini başlat
          ├── Derleme kimliği oluştur
          ├── Bağımlılıkları denetle
          ├── İstemci kodlarını JavaScript'e derle
          ├── Dağıtım dosyalarını oluştur
          ├── Gerekirse statik sayfaları üret
          ├── HTTP istek işleyicilerini hazırla
          ├── Oturum yönetimini yapılandır
          ├── Gzip sıkıştırmasını yapılandır
          └── HTTP sunucusunu başlat
```

जब इनिशियलाइज़ेशन प्रक्रिया सफलतापूर्वक पूरी हो जाती है, तो एप्लिकेशन पोर्ट `8884` पर सेवा देना शुरू कर देता है।

Tutisella! यह जांचने के लिए एक अंतर्निहित स्वास्थ्य जांच पता भी प्रदान करता है कि सर्वर चल रहा है या नहीं।

```text
http://localhost:8884/_tutisella/health
```

यदि सर्वर चल रहा है, तो इस पते पर भेजा गया `GET` अनुरोध नीचे दी गई प्रतिक्रिया लौटाता है।

```text
OK
```

इस पते का उपयोग विशेष रूप से Docker स्वास्थ्य जांच और सर्वर निगरानी प्रणालियों में किया जा सकता है।

[सोर्स कोड देखें | Tutisella! इनिशियलाइज़ेशन एल्गोरिथ्म](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/services/initialize.dart#L24-L256)

## 13. उदाहरण प्रारंभिक कॉन्फ़िगरेशन

आइए अब तक सीखी गई कुछ विशेषताओं को मिलाकर एक बुकशेल्फ़ एप्लिकेशन के लिए प्रारंभिक कॉन्फ़िगरेशन बनाएं।

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

Future<void> main() async {
  await Tutisella().init(
    pages,

    // Genel yapılandırma
    systemLanguage: .trTR,
    isDebugMode: true,

    // SEO
    seo: const Seo(
      siteName: 'Kitaplığım',
      title: 'Kitaplığım',
      description: 'Kişisel kitap koleksiyonum.',
      language: 'tr',
      locale: 'tr_TR',
    ),

    // Manifest
    manifestData: {
      'name': 'Kitaplığım',
      'short_name': 'Kitaplık',
      'theme_color': '#171717',
    },

    // İstek yönetimi
    maxConcurrentRequests: 100,
    maxQueuedRequests: 1000,
    requestQueueTimeout: const Duration(seconds: 5),

    // Sıkıştırma
    gzipEnabled: true,
    gzipLevel: 6,
    gzipMinSize: 1024,

    // HTTP istekleri
    handle: (request) async {
      if (request.url.path == 'api/status' &&
          request.method == 'GET') {
        return Server.reply({
          'online': true,
        });
      }

      return null;
    },

    // İstemci günlükleri
    onClientError: (error) {
      print('İstemci hatası: $error');
    },
    onClientLOG: (log) {
      print('İstemci günlüğü: $log');
    },
  );
}
```

आपको हर एप्लिकेशन में इन सभी पैरामीटर को परिभाषित करने की आवश्यकता नहीं है। Tutisella! अनुपयोगी विकल्पों के लिए डिफ़ॉल्ट मान प्रदान करता है।

एक छोटा एप्लिकेशन विकसित करते समय, आप `pages`, `isDebugMode` और `systemLanguage` पैरामीटर के साथ शुरुआत कर सकते हैं, और जैसे-जैसे आपके एप्लिकेशन की आवश्यकताएं बढ़ती हैं, आप अन्य कॉन्फ़िगरेशन विकल्पों का लाभ उठा सकते हैं।