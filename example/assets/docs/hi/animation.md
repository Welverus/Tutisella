# एनीमेशन क्लास

जब उपयोगकर्ता किसी इंटरफ़ेस में बदलाव देखते हैं, तो अचानक बदलाव होने के बजाय उसका सहजता से आगे बढ़ना एक सुखद और स्पष्ट अनुभव प्रदान करता है। खुलता हुआ मेनू, गायब होती हुई चेतावनी या अपनी जगह से खिसकता हुआ कार्ड इसके उदाहरण हो सकते हैं।

Tutisella! इस तरह की गति के लिए ब्राउज़र के अपने एनीमेशन सिस्टम का उपयोग करता है। किसी अतिरिक्त लाइब्रेरी की आवश्यकता नहीं होती। पूरा एनीमेशन सिस्टम दो परतों से बना है।

| परत | इसका उपयोग कब किया जाता है? |
|---|---|
| एनीमेटेड ब्लॉक | जब आप चाहते हैं कि कोई मान बदलने पर इंटरफ़ेस सहजता से ट्रांज़िशन करे। |
| `animate()` फ़ंक्शन | जब आप किसी ब्लॉक को फ्रेम दर फ्रेम स्वयं मूव करना चाहते हैं। |

दोनों परतें `Motion` क्लास का उपयोग करती हैं। आइए पहले इसे समझते हैं।

> पार्टिकल इफ़ेक्ट्स और फ़िज़िक्स के बारे में [गेम कोडिंग](/docs/game) अनुभाग में बताया गया है। यह पृष्ठ इंटरफ़ेस एनीमेशन पर केंद्रित है।

## 1. Motion क्लास

`Motion` यह निर्धारित करता है कि कोई गति कितनी देर तक चलेगी और वह कैसे तेज़ या धीमी होगी।

```dart
const Motion(
  duration: Duration(milliseconds: 300),
  easing: 'ease-in-out',
)
```

| पैरामीटर | प्रकार | विवरण |
|---|---|---|
| `duration` | `Duration` | गति की अवधि। डिफ़ॉल्ट 300 मिलीसेकंड है। |
| `easing` | `String` | त्वरण वक्र (acceleration curve)। यह कोई भी CSS कर्व हो सकता है। |

### तैयार मोशन (Preset motions)

अधिकांश मामलों में आपको स्वयं कर्व लिखने की आवश्यकता नहीं होती।

| मोशन | अवधि | विवरण |
|---|---|---|
| `Motion()` | 300 ms | शुरुआत और अंत में सहज, सामान्य उद्देश्य वाला ट्रांज़िशन। |
| `Motion.linear()` | 300 ms | स्थिर गति से आगे बढ़ता है। |
| `Motion.smooth()` | 300 ms | `Motion()` के समान है। |
| `Motion.fast()` | 200 ms | तेज़ी से शुरू होता है, सहजता से समाप्त होता है। |
| `Motion.easeIn()` | 300 ms | धीरे शुरू होता है। |
| `Motion.easeOut()` | 300 ms | धीरे समाप्त होता है। |
| `Motion.spring()` | लगभग 700 ms | स्प्रिंग की तरह हल्का झूलते हुए रुकता है। |
| `Motion.elastic()` | लगभग 700 ms | एक मज़बूत स्प्रिंग गति है। |
| `Motion.bounce()` | लगभग 750 ms | उछलते हुए रुकता है। |

आप तैयार मोशन की अवधि बदल सकते हैं।

```dart
Motion.fast(duration: Duration(milliseconds: 120))
```

### स्प्रिंग, इलास्टिक और बाउंस

ये तीनों मोशन अवधि के बजाय गति और शक्ति लेते हैं।

```dart
Motion.spring(speed: 1.5, bounce: 0.5)
Motion.elastic(speed: 1)
Motion.bounce(speed: 1, strength: 0.8)
```

| पैरामीटर | सीमा | विवरण |
|---|---|---|
| `speed` | 0.1 से 10 | जितना अधिक होगा, गति उतनी ही छोटी होगी। |
| `bounce` | 0 से 1 | निर्धारित करता है कि स्प्रिंग कितना झूलेगा। |
| `strength` | 0 से 1 | उछाल की तीव्रता निर्धारित करता है। |

सीमा से बाहर के मान अपने आप सीमित कर दिए जाते हैं।

### अपना खुद का कर्व लिखना

आप सीधे CSS कर्व दे सकते हैं।

```dart
Motion.custom(
  easing: 'cubic-bezier(0.2, 0, 0, 1)',
  duration: Duration(milliseconds: 400),
)
```

आप कर्व को Dart फ़ंक्शन के रूप में भी परिभाषित कर सकते हैं। `Motion.sampled` आपके फ़ंक्शन को निश्चित अंतराल पर मापता है और उसे ऐसे कर्व में बदल देता है जिसे ब्राउज़र समझ सके।

```dart
Motion.sampled(
  duration: Duration(milliseconds: 500),
  curve: (t) => t * t,
)
```

`t` गति की प्रगति है। यह 0 से 1 के बीच का मान लेता है। `samples` पैरामीटर माप की संख्या निर्धारित करता है। डिफ़ॉल्ट 48 है और इसे 2 से 120 के बीच रखा जाता है।

## 2. एनीमेटेड ब्लॉक

यह सबसे आसान तरीका है। आप एक मान बदलते हैं, और Tutisella! स्वयं ट्रांज़िशन करता है।

```dart
import 'package:tutisella/tutisella.dart';

bool visible = true;

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) {
      return [
        .column(
          mainAlignment: .center,
          crossAlignment: .center,
          gap: .px(16),
          contents: [
            .animatedOpacity(
              opacity: visible ? 1 : 0,
              motion: Motion.smooth(),
              content: .h1('Merhaba!'),
            ),
            .button(
              text: 'Göster / Gizle',
              onClick: (details) {
                visible = !visible;
                setState();
              },
            ),
          ],
        ),
      ];
    },
  ),
];
```

बटन दबाने पर `visible` मान बदलता है और `setState()` इंटरफ़ेस का पुनः मूल्यांकन करता है। शीर्षक अचानक गायब नहीं होता, बल्कि 300 मिलीसेकंड तक धीरे-धीरे फीका पड़ता है।

एनीमेटेड ब्लॉक अपनी सामग्री को एक `div` में लपेटते हैं और संबंधित CSS प्रॉपर्टी पर ट्रांज़िशन परिभाषित करते हैं। इसलिए आप इन ब्लॉकों के अंदर कोई भी अन्य ब्लॉक रख सकते हैं।

### सामान्य पैरामीटर

सभी एनीमेटेड ब्लॉकों के कुछ सामान्य पैरामीटर होते हैं।

| पैरामीटर | विवरण |
|---|---|
| `id` | ब्लॉक की आईडी। यह वैकल्पिक है। |
| `content` | वह सामग्री जो मूव होगी। यह अनिवार्य है। |
| `motion` | ट्रांज़िशन की अवधि और कर्व। डिफ़ॉल्ट मान `Motion()` है। |

### ब्लॉक सूची

| ब्लॉक | बदली जाने वाली प्रॉपर्टी | विशेष पैरामीटर |
|---|---|---|
| `animatedOpacity` | पारदर्शिता (Opacity) | `opacity` (0 से 1 के बीच) |
| `animatedScale` | स्केल | `scale`, `origin` |
| `animatedRotation` | घुमाव (Rotation) | `turns` (पूर्ण चक्करों की संख्या), `origin` |
| `animatedSlide` | खिसकना (Slide) | `x`, `y` (पिक्सेल) |
| `animatedPadding` | आंतरिक रिक्त स्थान (Padding) | `padding`, `top`, `right`, `bottom`, `left` |
| `animatedContainer` | कई CSS प्रॉपर्टीज़ | `decoration`, `properties` |
| `animatedPositioned` | स्थिति और आकार | `left`, `right`, `top`, `bottom`, `width`, `height` |
| `animatedAlign` | संरेखण (Alignment) | `x`, `y` (-1 से 1 के बीच), `decoration` |
| `animatedSwitcher` | सामग्री परिवर्तन | `switchKey` |
| `animatedSize` | आकार | `animateWidth` |
| `animatedCrossFade` | दो सामग्रियों के बीच ट्रांज़िशन | `showSecond`, `first`, `second` |

कुछ उदाहरण।

```dart
.animatedScale(
  scale: hovered ? 1.2 : 1,
  motion: Motion.spring(),
  content: .p('Beni büyüt'),
)
```

```dart
.animatedRotation(
  turns: opened ? 0.5 : 0,
  content: .span('▼'),
)
```

```dart
.animatedSlide(
  x: 0,
  y: shown ? 0 : 40,
  motion: Motion.easeOut(),
  content: .p('Aşağıdan gelir'),
)
```

`turns` मान पूर्ण चक्करों की संख्या है। 0.5 का अर्थ आधा चक्कर, यानी 180 डिग्री है।

### animatedContainer

यह ब्लॉक एक `Decoration` लेता है और बदलने वाली CSS प्रॉपर्टीज़ को सहजता से ट्रांज़िशन करता है।

```dart
.animatedContainer(
  decoration: Decoration(
    width: .px(selected ? 200 : 100),
    height: .px(100),
    backgroundColor: selected ? Colors.turquoise : Color(0x444444),
  ),
  motion: Motion.smooth(),
  content: .p('Kutu'),
)
```

डिफ़ॉल्ट रूप से चौड़ाई, ऊंचाई, रंग, बॉर्डर, शैडो, स्पेसिंग, पारदर्शिता और ट्रांसफ़ॉर्म प्रॉपर्टीज़ को ट्रैक किया जाता है। यदि आप केवल विशिष्ट प्रॉपर्टीज़ को ट्रैक करना चाहते हैं, तो `properties` पैरामीटर का उपयोग करें।

```dart
.animatedContainer(
  properties: ['background-color'],
  decoration: Decoration(
    backgroundColor: active ? Colors.turquoise : Color(0x444444),
  ),
  content: .p('Sadece renk geçişi'),
)
```

### animatedAlign

`x` और `y` मान -1 से 1 के बीच होते हैं। `(-1, -1)` ऊपर बायां कोना है, `(0, 0)` केंद्र है, `(1, 1)` नीचे दायां कोना है।

```dart
.animatedAlign(
  x: right ? 1 : -1,
  y: 0,
  decoration: Decoration(
    width: .px(300),
    height: .px(80),
  ),
  content: .p('Nokta'),
)
```

## 3. सामग्री परिवर्तन को एनीमेट करना

कुछ ट्रांज़िशन केवल एक मान तक सीमित नहीं होते। इसके लिए तीन विशेष ब्लॉक हैं।

### animatedSwitcher

`switchKey` बदलने पर सामग्री सहजता से अपडेट होती है।

```dart
.animatedSwitcher(
  switchKey: 'sayfa-$pageIndex',
  motion: Motion.fast(),
  content: .p('Sayfa $pageIndex'),
)
```

जब तक कुंजी (key) समान रहती है, सामग्री बदलने पर भी एनीमेशन नहीं चलता। कुंजी को ऐसे मान से बनाएं जो सामग्री की पहचान करता हो।

### animatedSize

जब सामग्री बढ़ती या घटती है, तो आकार अचानक नहीं उछलता, बल्कि सहजता से समायोजित होता है। डिफ़ॉल्ट रूप से केवल ऊंचाई को एनीमेट किया जाता है।

```dart
.animatedSize(
  motion: Motion.smooth(),
  animateWidth: false,
  content: .column(
    contents: [
      .p('Başlık'),
      if (expanded) .p('Ayrıntılı açıklama burada görünür.'),
    ],
  ),
)
```

### animatedCrossFade

दो सामग्रियों में से एक के फीके पड़ने पर दूसरी प्रकट होती है। दोनों एक ही स्थान साझा करती हैं।

```dart
.animatedCrossFade(
  showSecond: loggedIn,
  first: .p('Giriş yap'),
  second: .p('Hoş geldin!'),
  motion: Motion.smooth(),
)
```

छिपी हुई सामग्री पर क्लिक नहीं किया जा सकता और वह स्क्रीन रीडर से भी छिपी रहती है।

## 4. animate() के साथ फ्रेम दर फ्रेम गति

एनीमेटेड ब्लॉक दो स्थितियों के बीच ट्रांज़िशन करते हैं। अधिक जटिल गति के लिए `animate()` फ़ंक्शन का उपयोग करें। उदाहरण के लिए हिलता हुआ बॉक्स या स्क्रीन पर फिसलकर आने वाला कार्ड।

`animate()` किसी ब्लॉक को उसकी आईडी (`id`) के माध्यम से ढूंढता है। इसलिए आपको उस ब्लॉक को एक `id` देनी होगी जिसे आप मूव करना चाहते हैं।

```dart
.column(
  contents: [
    .p('Beni salla', id: 'kutu'),
    .button(
      text: 'Salla',
      onClick: (details) {
        animate(
          'kutu',
          motion: Motion(duration: Duration(milliseconds: 400)),
          frames: [
            MotionFrame(styles: {'transform': 'translateX(0)'}),
            MotionFrame(styles: {'transform': 'translateX(-12px)'}),
            MotionFrame(styles: {'transform': 'translateX(12px)'}),
            MotionFrame(styles: {'transform': 'translateX(0)'}),
          ],
        );
      },
    ),
  ],
)
```

यहां आपको `setState()` कॉल करने की आवश्यकता नहीं है। `animate()` इंटरफ़ेस को फिर से नहीं बनाता, बल्कि ब्राउज़र में मौजूद तत्व को सीधे मूव करता है।

### MotionFrame

प्रत्येक फ्रेम उस समय के CSS मानों को परिभाषित करता है।

| पैरामीटर | प्रकार | विवरण |
|---|---|---|
| `styles` | `Map<String, String>` | CSS प्रॉपर्टीज़ और मान। अनिवार्य है। |
| `offset` | `double?` | गति के भीतर फ्रेम का स्थान। 0 शुरुआत है, 1 अंत है। |
| `easing` | `String?` | इस फ्रेम के बाद वाले हिस्से का कर्व। |

यदि `offset` नहीं दिया जाता है, तो फ्रेम को समान अंतराल पर बांटा जाता है। आपको कम से कम दो फ्रेम देने होंगे। यदि आप इससे कम देते हैं, तो एनीमेशन शुरू नहीं होगा।

```dart
frames: [
  MotionFrame(offset: 0, styles: {'opacity': '0'}),
  MotionFrame(offset: 0.8, styles: {'opacity': '1'}),
  MotionFrame(offset: 1, styles: {'opacity': '1'}),
]
```

### animate() पैरामीटर

| पैरामीटर | डिफ़ॉल्ट | विवरण |
|---|---|---|
| `id` | अनिवार्य | मूव होने वाले ब्लॉक की आईडी। |
| `frames` | अनिवार्य | `MotionFrame` सूची। |
| `motion` | `Motion()` | अवधि और कर्व। |
| `delay` | शून्य | शुरू होने से पहले की प्रतीक्षा। |
| `repeat` | `1` | दोहराव की संख्या। `0` का अर्थ अनंत दोहराव है। |
| `direction` | `normal` | गति की दिशा। |
| `keepEnd` | `false` | यदि `true` है, तो गति समाप्त होने पर अंतिम फ्रेम पर रहता है। |
| `respectReducedMotion` | `true` | यदि उपयोगकर्ता गति कम करना चाहता है, तो एनीमेशन को छोड़ देता है। |

### दिशा

| मान | अर्थ |
|---|---|
| `MotionDirection.normal` | शुरुआत से अंत तक। |
| `MotionDirection.reverse` | अंत से शुरुआत तक। |
| `MotionDirection.alternate` | बारी-बारी से आगे और पीछे। |
| `MotionDirection.alternateReverse` | पहले पीछे, फिर आगे। |

हमेशा सांस लेने जैसा दिखने वाला बॉक्स इस प्रकार लिखा जाता है।

```dart
animate(
  'kutu',
  motion: Motion.smooth(duration: Duration(seconds: 1)),
  repeat: 0,
  direction: .alternate,
  frames: [
    MotionFrame(styles: {'scale': '1'}),
    MotionFrame(styles: {'scale': '1.1'}),
  ],
);
```

### गति समाप्त होने पर अंतिम फ्रेम पर बने रहना

डिफ़ॉल्ट रूप से गति समाप्त होने पर तत्व अपनी पुरानी स्थिति में लौट आता है। यदि आप चाहते हैं कि वह अपनी अंतिम स्थिति में रहे, तो `keepEnd: true` का उपयोग करें।

```dart
animate(
  'kart',
  keepEnd: true,
  frames: [
    MotionFrame(styles: {'opacity': '0', 'translate': '0 24px'}),
    MotionFrame(styles: {'opacity': '1', 'translate': '0 0'}),
  ],
);
```

### एक ही ब्लॉक पर नया एनीमेशन

जब किसी ब्लॉक पर नया `animate()` कॉल किया जाता है, तो उस ब्लॉक का पिछला एनीमेशन रद्द कर दिया जाता है। एक ही समय में दो एनीमेशन आपस में नहीं टकराते।

## 5. MotionPlayer के साथ नियंत्रण

`animate()` एक `MotionPlayer` लौटाता है। आप इसे सहेजकर एनीमेशन को नियंत्रित कर सकते हैं। चूंकि फ़ंक्शन `Future` लौटाता है, इसलिए इसे `await` के साथ प्रतीक्षा किया जाता है।

```dart
MotionPlayer? oyuncu;

.button(
  text: 'Başlat',
  onClick: (details) async {
    oyuncu = await animate('kutu', frames: kareler, repeat: 0);
  },
),
.button(
  text: 'Duraklat',
  onClick: (details) => oyuncu?.pause(),
),
```

| सदस्य | विवरण |
|---|---|
| `finished` | एनीमेशन समाप्त होने पर पूर्ण होने वाला `Future<bool>`। सामान्य समाप्ति पर `true`, रद्द होने पर `false` लौटाता है। |
| `isPlaying` | क्या एनीमेशन अभी चल रहा है? |
| `pause()` | रोकता (pause) है। |
| `resume()` | जहां से रुका था वहां से फिर से शुरू करता है। |
| `reverse()` | दिशा को उलट देता है। |
| `cancel()` | रद्द करता है। तत्व अपनी पुरानी स्थिति में लौट आता है। |
| `finish()` | तुरंत अंतिम फ्रेम पर पहुंच जाता है। |
| `seek(zaman)` | निर्दिष्ट समय पर जाता है। |
| `setSpeed(hız)` | चलने की गति बदलता है। 1 सामान्य है, 2 दोगुनी है। |

यदि आप एनीमेशन समाप्त होने पर कुछ करना चाहते हैं, तो केवल `finished` मान की प्रतीक्षा करना पर्याप्त है।

```dart
final oyuncu = await animate('kutu', frames: kareler);
final bitti = await oyuncu?.finished ?? false;
if (bitti) {
  print('Animasyon tamamlandı.');
}
```

### एक ब्लॉक को रोकना

```dart
stopAnimation('kutu');
stopAllAnimations();
```

`stopAnimation` एक ब्लॉक के एनीमेशन को रद्द करता है, और `stopAllAnimations` पृष्ठ के सभी एनीमेशन को रद्द करता है।

## 6. MotionPath के साथ कर्व पर गति

`MotionPath.quadratic` शुरुआत और अंत बिंदु के बीच एक घुमावदार पथ के लिए तैयार फ्रेम बनाता है। नियंत्रण बिंदु (control point) निर्धारित करता है कि कर्व किस दिशा में मुड़ेगा।

```dart
animate(
  'top',
  motion: Motion.easeOut(duration: Duration(milliseconds: 800)),
  frames: MotionPath.quadratic(
    startX: 0,
    startY: 0,
    controlX: 120,
    controlY: -160,
    endX: 240,
    endY: 0,
  ),
);
```

निर्देशांक पिक्सेल में होते हैं और ब्लॉक के स्थान के अनुसार गिने जाते हैं। आप `samples` से कर्व के फ्रेम की संख्या निर्धारित कर सकते हैं। डिफ़ॉल्ट 32 है और इसे 2 से 120 के बीच रखा जाता है।

## 7. MotionTimeline के साथ क्रमिक और समानांतर गति

एक से अधिक एनीमेशन को व्यवस्थित रूप से चलाने के लिए `MotionTimeline` का उपयोग किया जाता है। प्रत्येक चरण एक फ़ंक्शन होता है जो एक एनीमेशन शुरू करता है।

### क्रमिक

```dart
final zaman = MotionTimeline([
  () => animate('a', frames: [
    MotionFrame(styles: {'opacity': '0'}),
    MotionFrame(styles: {'opacity': '1'}),
  ]),
  () => animate('b', frames: [
    MotionFrame(styles: {'opacity': '0'}),
    MotionFrame(styles: {'opacity': '1'}),
  ]),
]);
await zaman.play();
```

`a` समाप्त होने पर `b` शुरू होता है।

### समानांतर

```dart
await zaman.play(parallel: true);
```

सभी चरण एक ही समय में शुरू होते हैं।

`play()` एक `Future<bool>` लौटाता है। यदि सभी चरण बिना किसी रुकावट के पूरे हो जाते हैं, तो यह `true` देता है। यदि कोई रद्द हो जाता है या नहीं मिलता है, तो `false` देता है। यदि टाइमलाइन पहले से चल रही है और आप फिर से `play()` कॉल करते हैं, तो यह तुरंत `false` लौटाता है।

| सदस्य | विवरण |
|---|---|
| `play({parallel})` | टाइमलाइन शुरू करता है। |
| `pause()` | चल रहे चरणों को रोकता है। |
| `resume()` | रोके गए चरणों को फिर से शुरू करता है। |
| `cancel()` | टाइमलाइन और चल रहे चरणों को रद्द करता है। |

## 8. गति कम करने की प्राथमिकता

कुछ उपयोगकर्ता गतिशील सामग्री से असहज महसूस करते हैं, इसलिए वे अपने ऑपरेटिंग सिस्टम में "reduce motion" सेटिंग चालू कर देते हैं। Tutisella! इस सेटिंग का सम्मान करता है।

- यदि सेटिंग चालू है, तो `animate()` कॉल बिना किसी अवधि और बिना किसी देरी के, एक ही बार में लागू हो जाते हैं।
- `animatedSwitcher` और `animatedSize` ट्रांज़िशन को छोड़ दिया जाता है।

यदि किसी एनीमेशन में महत्वपूर्ण जानकारी है और उसका हर स्थिति में दिखना आवश्यक है, तो आप `respectReducedMotion: false` दे सकते हैं। हालांकि, ऐसा केवल तभी करें जब यह वास्तव में आवश्यक हो।

## 9. सर्वर और क्लाइंट

एनीमेशन ब्राउज़र में चलते हैं।

- एनीमेटेड ब्लॉकों के शुरुआती मान सर्वर पर HTML के रूप में बनाए जाते हैं।
- `animate()`, `stopAnimation()` और `stopAllAnimations()` सर्वर पर कुछ भी नहीं करते। `animate()` सर्वर पर `null` लौटाता है।

इसलिए `animate()` फ़ंक्शन को इवेंट फ़ंक्शनों में या `pageStarted` के भीतर कॉल करें। यदि आप इसे पृष्ठ बनाते समय, यानी `builder` के अंदर कॉल करते हैं, तो कुछ भी नहीं होगा क्योंकि तत्व अभी तक ब्राउज़र में मौजूद नहीं है।

```dart
Page(
  path: '/',
  pageStarted: () {
    animate(
      'baslik',
      frames: [
        MotionFrame(styles: {'opacity': '0', 'translate': '0 16px'}),
        MotionFrame(styles: {'opacity': '1', 'translate': '0 0'}),
      ],
    );
  },
  builder: (data) => [
    .h1('Hoş geldin', id: 'baslik'),
  ],
)
```

## 10. सामान्य गलतियां

**एनीमेशन बिल्कुल नहीं चल रहा है।**
सुनिश्चित करें कि आपने `animate()` के साथ जो `id` मान दिया है, वह ब्लॉक की `id` के समान है। जो आईडी नहीं मिलती, वह त्रुटि नहीं देती, बल्कि केवल `null` लौटाती है।

**एनीमेटेड ब्लॉक में ट्रांज़िशन नहीं दिख रहा है।**
सुनिश्चित करें कि मान बदलने के बाद आपने `setState()` को कॉल किया है। इसके अलावा, यह भी जांचें कि सही पैरामीटर बदला गया है, जैसे `animatedOpacity` के लिए `opacity` और `animatedScale` के लिए `scale`।

**एनीमेशन समाप्त होने पर अपनी पुरानी स्थिति में लौट आता है।**
`keepEnd: true` का उपयोग करें।

**मैंने एक ही फ्रेम दिया, एनीमेशन शुरू नहीं हुआ।**
कम से कम दो `MotionFrame` की आवश्यकता होती है।

**गति बहुत कठोर है।**
`Motion.spring()` के बजाय `Motion.smooth()` या `Motion.easeOut()` आज़माएं। अधिकांश इंटरफ़ेस के लिए अवधि को 200 से 400 मिलीसेकंड के बीच रखना पर्याप्त होता है।

**कुछ उपयोगकर्ताओं को एनीमेशन बिल्कुल नहीं दिखते।**
संभव है कि उपयोगकर्ता के ऑपरेटिंग सिस्टम में गति कम करने (reduce motion) की सेटिंग चालू हो। यह अपेक्षित व्यवहार है।