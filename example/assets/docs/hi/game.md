# गेम कोडिंग

Tutisella! के भीतर आप वेबसाइटों और उपयोगकर्ता इंटरफेस के साथ-साथ द्वि-आयामी ब्राउज़र गेम भी विकसित कर सकते हैं।

Tutisella! गेम विकास प्रक्रिया में आवश्यक विभिन्न तंत्र प्रदान करता है, जैसे ड्रॉइंग सतह, गेम लूप, कीबोर्ड नियंत्रण, टचस्क्रीन समर्थन, भौतिकी गणनाएँ, टकराव पहचान और कण प्रभाव।

इस अनुभाग में हम इन तंत्रों के काम करने के तरीके को देखेंगे और जो कुछ हम सीखते हैं उसका उपयोग करके एक खेलने योग्य गेम विकसित करेंगे।

## 1. Tutisella! की गेम वास्तुकला

वेब गेम विकसित करते समय हमें उपयोगकर्ता इंटरफेस से भिन्न कार्य मॉडल की आवश्यकता होती है।

एक सामान्य वेब एप्लिकेशन में इंटरफेस आमतौर पर उपयोगकर्ता इंटरैक्शन या डेटा परिवर्तन के परिणामस्वरूप अपडेट होता है। एक गेम में वस्तुओं की स्थितियाँ, भौतिक अवस्थाएँ और दृश्य लगातार मूल्यांकित किए जाते हैं।

Tutisella! का गेम सिस्टम इन कार्यों को पूरा करने के लिए निम्नलिखित संरचनाएँ प्रदान करता है।

| क्लास या फ़ंक्शन | कार्य |
|---|---|
| `Block.gameSurface()` | गेम सतह बनाता है। |
| `startGame()` | गेम लूप शुरू करता है। |
| `GameLoop` | गेम लूप और उपयोगकर्ता इनपुट को प्रबंधित करता है। |
| `GameCanvas` | द्वि-आयामी ड्रॉइंग कार्य करता है। |
| `PhysicsWorld` | भौतिकी सिमुलेशन को प्रबंधित करता है। |
| `PhysicsBody` | भौतिक गेम वस्तुओं का प्रतिनिधित्व करता है। |
| `PhysicsCollision` | टकराव की जानकारी रखता है। |
| `ParticleEmitter` | कण प्रभाव बनाता है। |
| `getGame()` | शुरू किए गए गेम लूप तक पहुँचता है। |
| `stopGame()` | निर्दिष्ट गेम को रोकता है। |
| `stopAllGames()` | सभी गेम लूप को रोकता है। |

ये संरचनाएँ Tutisella! पैकेज के भीतर शामिल हैं। एक बुनियादी द्वि-आयामी गेम विकसित करने के लिए आपको कोई अतिरिक्त गेम लाइब्रेरी इंस्टॉल करने की आवश्यकता नहीं है।

## 2. गेम सतह बनाना

सबसे पहले हमें एक ऐसा क्षेत्र बनाना होगा जहाँ हमारा गेम प्रदर्शित होगा।

```dart
Block.gameSurface(
  id: 'my-game',
  width: 800,
  height: 600,
)
```

`gameSurface()` मेथड ब्राउज़र के भीतर एक HTML `canvas` एलिमेंट बनाता है।

Canvas एक HTML एलिमेंट है जिस पर हम JavaScript के माध्यम से प्रोग्रामेटिक रूप से ड्रॉइंग कर सकते हैं।

| पैरामीटर | प्रकार | डिफ़ॉल्ट | विवरण |
|---|---|---|---|
| `id` | `String` | आवश्यक | गेम सतह की पहचान निर्धारित करता है। |
| `width` | `int` | `800` | ड्रॉइंग क्षेत्र की चौड़ाई निर्धारित करता है। |
| `height` | `int` | `600` | ड्रॉइंग क्षेत्र की ऊँचाई निर्धारित करता है। |
| `decoration` | `Decoration?` | `null` | गेम सतह के CSS रूप को व्यवस्थित करता है। |

अन्य Block संरचनाओं की तरह आप गेम सतह के रूप को भी कस्टमाइज़ कर सकते हैं।

```dart
Block.gameSurface(
  id: 'my-game',
  width: 800,
  height: 600,
  decoration: Decoration(
    borderRadius: .px(16),
  ),
)
```

Tutisella! डिफ़ॉल्ट रूप से गेम सतह पर निम्नलिखित CSS गुण लागू करता है।

```css
display: block;
max-width: 100%;
height: auto;
touch-action: none;
```

ये गुण गेम सतह को संकीर्ण स्क्रीन के अनुकूल बनाने और टच इंटरैक्शन को प्रबंधित करने में मदद करते हैं।

### निर्देशांक प्रणाली

Canvas पर निर्देशांक प्रणाली का प्रारंभिक बिंदु ऊपरी बायाँ कोना होता है।

```text
(0, 0) ──────────────────────► X
   │
   │
   │           (400, 300)
   │                ●
   │
   │
   ▼
   Y                       (800, 600)
```

- `x` मान बढ़ने पर वस्तु दाईं ओर चलती है।
- `x` मान घटने पर वस्तु बाईं ओर चलती है।
- `y` मान बढ़ने पर वस्तु नीचे की ओर चलती है।
- `y` मान घटने पर वस्तु ऊपर की ओर चलती है।

800 × 600 आकार वाली गेम सतह का केंद्र `(400, 300)` निर्देशांक है।

[स्रोत कोड देखें | GameSurface](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_surface.dart)

[MDN | Canvas API](https://developer.mozilla.org/en-US/docs/Web/API/Canvas_API)

## 3. हमारा पहला गेम शुरू करना

गेम सतह बनाने के बाद हम `startGame()` फ़ंक्शन के साथ गेम लूप शुरू कर सकते हैं।

आप नीचे दिए गए उदाहरण का उपयोग `app.dart` में कर सकते हैं।

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',

    pageStarted: () {
      startGame(
        'my-game',

        update: (game, delta) {
          // Oyun mantığı
        },

        draw: (game) {
          final canvas = game.canvas;

          canvas.clear('#171717');

          canvas.circle(
            400,
            300,
            40,
            color: '#40E0D0',
          );
        },
      );
    },

    builder: (data) => [
      Block.gameSurface(
        id: 'my-game',
        width: 800,
        height: 600,
      ),
    ],
  ),
];
```

जब आप इस उदाहरण को चलाएंगे तो गहरे रंग की पृष्ठभूमि के केंद्र में एक फ़िरोज़ी वृत्त दिखाई देगा।

यहाँ ध्यान दें कि हमने `startGame()` फ़ंक्शन को `pageStarted` के भीतर कॉल किया है।

गेम सिस्टम को ब्राउज़र में Canvas एलिमेंट की आवश्यकता होती है। चूँकि `pageStarted` क्लाइंट साइड पर पेज तैयार होने के बाद चलता है, इसलिए यह गेम लूप शुरू करने के लिए उपयुक्त स्थान है।

चूँकि `builder` फ़ंक्शन कई बार चल सकता है, इसलिए आपको गेम लूप को सीधे `builder` के भीतर शुरू नहीं करना चाहिए।

## 4. गेम लूप कैसे काम करता है?

गेम प्रोग्रामिंग की बुनियादी अवधारणाओं में से एक **Game Loop**, अर्थात **गेम लूप** की अवधारणा है।

जब तक गेम चलता रहता है, आमतौर पर निम्नलिखित प्रक्रियाएँ दोहराई जाती हैं।

```text
गेम शुरू होता है
       │
       ▼
उपयोगकर्ता इनपुट पढ़ें
       │
       ▼
गेम लॉजिक अपडेट करें
       │
       ▼
भौतिकी गणनाएँ करें
       │
       ▼
टकरावों का मूल्यांकन करें
       │
       ▼
छवि ड्रॉ करें
       │
       └──────► लूप दोहराएँ
```

Tutisella! इन प्रक्रियाओं को दो मुख्य फ़ंक्शन के माध्यम से व्यवस्थित करता है।

```dart
startGame(
  'my-game',
  update: (game, delta) {},
  draw: (game) {},
);
```

### Update

`update` फ़ंक्शन गेम की स्थिति को अपडेट करने के लिए जिम्मेदार होता है।

इस फ़ंक्शन के भीतर आप निम्नलिखित कार्य कर सकते हैं।

- खिलाड़ी को चलाना।
- कीबोर्ड और टच इनपुट का मूल्यांकन करना।
- दुश्मनों की स्थितियों को अपडेट करना।
- भौतिकी सिमुलेशन को आगे बढ़ाना।
- स्कोर और जीवन की गणना करना।
- गेम जीतने या हारने की शर्तों की जाँच करना।

### Draw

`draw` फ़ंक्शन गेम की वर्तमान स्थिति को ड्रॉ करने के लिए जिम्मेदार होता है।

```dart
draw: (game) {
  final canvas = game.canvas;

  canvas.clear('#171717');

  canvas.circle(
    playerX,
    playerY,
    20,
    color: '#FFFFFF',
  );
},
```

यदि प्रत्येक ड्रॉइंग से पहले Canvas को साफ़ नहीं किया जाता है, तो पिछले फ्रेम में ड्रॉ की गई वस्तुएँ सतह पर बनी रह सकती हैं।

कुछ दृश्य प्रभावों में इस व्यवहार का जानबूझकर उपयोग किया जा सकता है।

### StartGame पैरामीटर

```dart
GameLoop? startGame(
  String id, {
  required GameUpdate update,
  required GameDraw draw,
  int updatesPerSecond = 120,
  int maxStepsPerFrame = 8,
})
```

| पैरामीटर | विवरण |
|---|---|
| `id` | गेम सतह की पहचान। |
| `update` | गेम लॉजिक को अपडेट करने वाला फ़ंक्शन। |
| `draw` | गेम की छवि बनाने वाला फ़ंक्शन। |
| `updatesPerSecond` | प्रति सेकंड लक्षित तार्किक अपडेट की संख्या। |
| `maxStepsPerFrame` | एक छवि फ्रेम में किए जा सकने वाले अधिकतम अपडेट की संख्या। |

`updatesPerSecond` मान 1 से 240 के बीच और `maxStepsPerFrame` मान 1 से 30 के बीच होना चाहिए।

अमान्य कॉन्फ़िगरेशन का उपयोग करने पर या Canvas एलिमेंट न मिलने पर `startGame()` वापस `null` लौटा सकता है।

[स्रोत कोड देखें | गेम लूप](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_web.dart)

## 5. Delta Time और FPS

गेम प्रोग्रामिंग में की जाने वाली सामान्य गलतियों में से एक है गति की मात्रा को सीधे प्रदर्शित फ्रेम की संख्या से जोड़ देना।

आइए नीचे दिए गए कोड को देखें।

```dart
double playerX = 0;

draw: (game) {
  playerX += 5;
},
```

खिलाड़ी प्रत्येक ड्रॉइंग फ्रेम में 5 इकाई आगे बढ़ेगा।

| FPS | एक सेकंड में तय की गई दूरी |
|---|---|
| 30 FPS | 150 इकाई |
| 60 FPS | 300 इकाई |
| 120 FPS | 600 इकाई |

इस स्थिति में अलग-अलग डिस्प्ले गति वाले उपकरणों पर गेम अलग-अलग गति से चलेगा।

इस समस्या को हल करने के लिए हम समय-आधारित गति गणनाओं का उपयोग कर सकते हैं।

```dart
double playerX = 0;
double speed = 300;

update: (game, delta) {
  playerX += speed * delta;
},
```

यहाँ हमने जिस गणितीय संबंध का उपयोग किया है वह काफी सरल है।

```text
दूरी = गति × समय
```

`speed` वेरिएबल उस दूरी का प्रतिनिधित्व करता है जिसे हम प्रति सेकंड तय करना चाहते हैं, और `delta` सेकंड में अपडेट चरण की अवधि का प्रतिनिधित्व करता है।

### Tutisella! में निश्चित समय चरण

Tutisella! अपने गेम लूप में **Fixed Timestep**, अर्थात निश्चित समय चरण दृष्टिकोण का उपयोग करता है।

डिफ़ॉल्ट कॉन्फ़िगरेशन में प्रति सेकंड 120 तार्किक अपडेट का लक्ष्य रखा जाता है।

```text
delta = 1 / 120

delta ≈ 0.008333 सेकंड
```

एक छवि फ्रेम में एक से अधिक `update` कार्य किए जा सकते हैं।

```text
60 FPS डिस्प्ले
120 अपडेट/सेकंड

फ्रेम 1 → Update → Update → Draw
फ्रेम 2 → Update → Update → Draw
फ्रेम 3 → Update → Update → Draw
```

यह आरेख आदर्श समय स्थितियों का प्रतिनिधित्व करता है। वास्तविक अपडेट संख्या ब्राउज़र के समय और सिस्टम प्रदर्शन पर निर्भर करती है।

Tutisella! लंबी देरी के दौरान जमा हुए अपडेट को अनियंत्रित रूप से चलने से रोकने के लिए एक फ्रेम में संसाधित किए जाने वाले समय और अपडेट की संख्या को सीमित करता है।

छवि फ्रेम का समय निर्धारण ब्राउज़र के `requestAnimationFrame()` तंत्र द्वारा किया जाता है।

[स्रोत कोड देखें | निश्चित समय चरण एल्गोरिदम](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/animation/game_web.dart#L255-L283)

[MDN | requestAnimationFrame](https://developer.mozilla.org/en-US/docs/Web/API/Window/requestAnimationFrame)

## 6. GameLoop क्लास

`update` और `draw` फ़ंक्शन में हम जिस `game` पैरामीटर का उपयोग करते हैं वह एक `GameLoop` ऑब्जेक्ट है।

```dart
update: (GameLoop game, double delta) {
  // ...
},
```

इस ऑब्जेक्ट के माध्यम से हम गेम की चलने की स्थिति, समय की जानकारी और उपयोगकर्ता इनपुट तक पहुँच सकते हैं।

| गुण | प्रकार | विवरण |
|---|---|---|
| `canvas` | `GameCanvas` | गेम की ड्रॉइंग सतह। |
| `isRunning` | `bool` | गेम लूप के चलने की स्थिति। |
| `fps` | `double` | स्मूथ किया गया डिस्प्ले गति अनुमान। |
| `elapsed` | `double` | सिमुलेशन में बीता कुल समय। |
| `delta` | `double` | पिछले छवि फ्रेम के बीच बीता समय। |
| `pointerX` | `double` | पॉइंटर का क्षैतिज निर्देशांक। |
| `pointerY` | `double` | पॉइंटर का ऊर्ध्वाधर निर्देशांक। |
| `pointerDown` | `bool` | पॉइंटर के दबाए जाने की स्थिति। |
| `keyDown()` | `bool` | निर्दिष्ट कुंजी दबाई गई है या नहीं। |

उदाहरण के लिए हम गेम के FPS और समय की जानकारी स्क्रीन पर प्रिंट कर सकते हैं।

```dart
draw: (game) {
  final canvas = game.canvas;

  canvas.clear('#171717');

  canvas.text(
    'FPS: ${game.fps.toStringAsFixed(0)}',
    20,
    30,
  );

  canvas.text(
    'Süre: ${game.elapsed.toStringAsFixed(1)}',
    20,
    60,
  );
},
```

> `update` फ़ंक्शन को दिया गया `delta` और `game.delta` अलग-अलग मानों का प्रतिनिधित्व करते हैं। गति और भौतिकी गणनाओं में आपको `update` फ़ंक्शन को दिए गए निश्चित समय चरण का उपयोग करना चाहिए।

[स्रोत कोड देखें | GameLoop और GameCanvas](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_types.dart)

## 7. GameCanvas के साथ ड्रॉइंग करना

`GameCanvas`, Tutisella! की वह क्लास है जो द्वि-आयामी ड्रॉइंग कार्य करती है।

```dart
final canvas = game.canvas;
```

### पृष्ठभूमि साफ़ करना

```dart
canvas.clear('#171717');
```

आप बिना कोई रंग दिए भी सतह को साफ़ कर सकते हैं।

```dart
canvas.clear();
```

### आयत बनाना

```dart
canvas.rectangle(
  100,
  150,
  200,
  80,
  color: '#2196F3',
);
```

पैरामीटर क्रमशः `x`, `y`, चौड़ाई और ऊँचाई का प्रतिनिधित्व करते हैं।

आयत ड्रॉ करते समय निर्देशांक ऊपरी बाएँ कोने को दर्शाते हैं।

### वृत्त बनाना

```dart
canvas.circle(
  400,
  300,
  50,
  color: '#FF9800',
);
```

पैरामीटर क्रमशः केंद्र निर्देशांक और त्रिज्या का प्रतिनिधित्व करते हैं।

### रेखा खींचना

```dart
canvas.line(
  100,
  100,
  500,
  300,
  color: '#FFFFFF',
  width: 4,
);
```

पहले दो मान प्रारंभिक बिंदु को, और अन्य दो मान अंतिम बिंदु को दर्शाते हैं।

### टेक्स्ट लिखना

```dart
canvas.text(
  'Puan: 150',
  20,
  40,
  color: '#FFFFFF',
  font: 'bold 24px Arial',
);
```

### ड्रॉइंग सतह के आयाम पढ़ना

```dart
final width = canvas.width;
final height = canvas.height;
```

इस प्रकार आप अपनी ड्रॉइंग को किसी निश्चित रिज़ॉल्यूशन पर निर्भर हुए बिना स्थित कर सकते हैं।

```dart
canvas.circle(
  canvas.width / 2,
  canvas.height / 2,
  30,
  color: '#40E0D0',
);
```

### रूपांतरण कार्य

GameCanvas निम्नलिखित रूपांतरण मेथड का भी समर्थन करता है।

| मेथड | कार्य |
|---|---|
| `save()` | वर्तमान ड्रॉइंग स्थिति को सहेजता है। |
| `restore()` | सहेजी गई ड्रॉइंग स्थिति को पुनर्स्थापित करता है। |
| `translate(x, y)` | निर्देशांक प्रणाली के प्रारंभिक बिंदु को स्थानांतरित करता है। |
| `rotate(radians)` | निर्देशांक प्रणाली को रेडियन में घुमाता है। |
| `scale(x, y)` | निर्देशांक प्रणाली को स्केल करता है। |
| `opacity(value)` | ड्रॉइंग की पारदर्शिता निर्धारित करता है। |

उदाहरण के लिए आइए एक लगातार घूमने वाला वर्ग बनाएँ।

```dart
draw: (game) {
  final canvas = game.canvas;

  canvas.clear('#171717');

  canvas.save();

  canvas.translate(
    canvas.width / 2,
    canvas.height / 2,
  );

  canvas.rotate(game.elapsed);

  canvas.rectangle(
    -40,
    -40,
    80,
    80,
    color: '#40E0D0',
  );

  canvas.restore();
},
```

`save()` और `restore()` का उपयोग करके हमने रूपांतरण कार्यों को बाद में की जाने वाली ड्रॉइंग को प्रभावित करने से रोका।

## 8. कीबोर्ड नियंत्रण

गेम में किसी पात्र को कीबोर्ड के माध्यम से चलाने के लिए हम `keyDown()` मेथड का उपयोग कर सकते हैं।

```dart
double playerX = 400;
double playerY = 300;

const speed = 250.0;
```

आइए `update` के भीतर खिलाड़ी की स्थिति बदलें।

```dart
update: (game, delta) {
  if (game.keyDown('ArrowLeft')) {
    playerX -= speed * delta;
  }

  if (game.keyDown('ArrowRight')) {
    playerX += speed * delta;
  }

  if (game.keyDown('ArrowUp')) {
    playerY -= speed * delta;
  }

  if (game.keyDown('ArrowDown')) {
    playerY += speed * delta;
  }
},
```

इसके बाद आइए खिलाड़ी को ड्रॉ करें।

```dart
draw: (game) {
  final canvas = game.canvas;

  canvas.clear('#171717');

  canvas.circle(
    playerX,
    playerY,
    20,
    color: '#40E0D0',
  );
},
```

Tutisella! कीबोर्ड इनपुट को ब्राउज़र के `KeyboardEvent.code` मानों के माध्यम से ट्रैक करता है।

| कुंजी | उपयोग किया गया कोड |
|---|---|
| A | `KeyA` |
| D | `KeyD` |
| W | `KeyW` |
| S | `KeyS` |
| स्पेस | `Space` |
| Enter | `Enter` |
| Escape | `Escape` |
| बायाँ तीर | `ArrowLeft` |
| दायाँ तीर | `ArrowRight` |
| ऊपर तीर | `ArrowUp` |
| नीचे तीर | `ArrowDown` |

कीबोर्ड इवेंट गेम सतह से जुड़े होते हैं। इसलिए कीबोर्ड नियंत्रणों का उपयोग करने के लिए Canvas एलिमेंट का फ़ोकस होना आवश्यक है।

गेम सतह पर क्लिक करने या छूने से वह स्वचालित रूप से फ़ोकस हो जाती है।

यदि आप चाहें तो फ़ोकस को प्रोग्रामेटिक रूप से भी दे सकते हैं।

```dart
State('my-game').focus();
```

### खिलाड़ी को गेम क्षेत्र में रखना

खिलाड़ी को स्क्रीन से बाहर जाने से रोकने के लिए हम Dart के `clamp()` मेथड का उपयोग कर सकते हैं।

```dart
const radius = 20.0;

playerX = playerX.clamp(
  radius,
  game.canvas.width - radius,
).toDouble();

playerY = playerY.clamp(
  radius,
  game.canvas.height - radius,
).toDouble();
```

इस प्रकार पूरे खिलाड़ी को गेम सतह की सीमाओं के भीतर रखा जाता है।

## 9. माउस और टचस्क्रीन नियंत्रण

Tutisella! माउस, टचस्क्रीन और स्टाइलस जैसे पॉइंटर उपकरणों को Pointer Events तंत्र के माध्यम से प्रबंधित करता है।

```dart
update: (game, delta) {
  if (game.pointerDown) {
    playerX = game.pointerX;
    playerY = game.pointerY;
  }
},
```

इस उदाहरण में, जब उपयोगकर्ता माउस बटन दबाता है या स्क्रीन को छूता है, तो खिलाड़ी संबंधित निर्देशांक पर चला जाता है।

| गुण | विवरण |
|---|---|
| `pointerX` | गेम सतह पर पॉइंटर की क्षैतिज स्थिति |
| `pointerY` | गेम सतह पर पॉइंटर की ऊर्ध्वाधर स्थिति |
| `pointerDown` | पॉइंटर दबाया गया है या नहीं |

Tutisella! पॉइंटर निर्देशांकों को Canvas के वास्तविक ड्रॉइंग रिज़ॉल्यूशन में परिवर्तित करता है।

उदाहरण के लिए मान लें कि 800 पिक्सेल चौड़ी गेम सतह को CSS के साथ 400 पिक्सेल चौड़ाई में प्रदर्शित किया जा रहा है।

जब उपयोगकर्ता प्रदर्शित क्षेत्र के क्षैतिज केंद्र को छूता है, तो `pointerX` मान लगभग `400` होता है।

इस प्रकार आपको विभिन्न स्क्रीन आकारों में अलग से निर्देशांक रूपांतरण करने की आवश्यकता नहीं होती है।

[स्रोत कोड देखें | कीबोर्ड और पॉइंटर प्रबंधन](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/animation/game_web.dart#L167-L253)

## 10. भौतिकी प्रणाली

Tutisella! एक भौतिकी प्रणाली प्रदान करता है जो द्वि-आयामी गेम वस्तुओं के बीच गति, गुरुत्वाकर्षण, घर्षण, उछाल और टकराव की गणनाएँ कर सकती है।

इस प्रणाली के केंद्र में दो मुख्य क्लास हैं।

- `PhysicsWorld`
- `PhysicsBody`

### PhysicsWorld

`PhysicsWorld` उस सिमुलेशन वातावरण का प्रतिनिधित्व करता है जिसमें भौतिक वस्तुएँ स्थित होती हैं।

```dart
final world = PhysicsWorld(
  gravityX: 0,
  gravityY: 980,
  collisionIterations: 3,
);
```

| पैरामीटर | डिफ़ॉल्ट | विवरण |
|---|---|---|
| `gravityX` | `0` | क्षैतिज गुरुत्वाकर्षण त्वरण |
| `gravityY` | `980` | ऊर्ध्वाधर गुरुत्वाकर्षण त्वरण |
| `collisionIterations` | `3` | टकराव समाधान पुनरावृत्ति संख्या |
| `onCollision` | `null` | टकराव होने पर कॉल किया जाने वाला फ़ंक्शन |

### PhysicsBody

`PhysicsBody` भौतिकी सिमुलेशन में भाग लेने वाली एक वस्तु का प्रतिनिधित्व करता है।

आइए एक आयताकार वस्तु बनाएँ।

```dart
final player = PhysicsBody(
  id: 'player',
  x: 200,
  y: 100,
  width: 50,
  height: 80,
  mass: 1,
);
```

एक वृत्ताकार वस्तु बनाने के लिए हम `PhysicsBody.circle()` कंस्ट्रक्टर का उपयोग कर सकते हैं।

```dart
final ball = PhysicsBody.circle(
  id: 'ball',
  x: 400,
  y: 100,
  radius: 25,
  bounce: 0.8,
);
```

भौतिकी वस्तुओं में `x` और `y` मान वस्तु के केंद्र का प्रतिनिधित्व करते हैं। यह विवरण विशेष रूप से आयत ड्रॉइंग में महत्वपूर्ण है।

### भौतिक वस्तु के गुण

| गुण | विवरण |
|---|---|
| `x`, `y` | वस्तु के केंद्र निर्देशांक |
| `width`, `height` | वस्तु के आयाम |
| `velocityX`, `velocityY` | क्षैतिज और ऊर्ध्वाधर वेग |
| `accelerationX`, `accelerationY` | क्षैतिज और ऊर्ध्वाधर त्वरण |
| `mass` | वस्तु का द्रव्यमान |
| `gravity` | वस्तु पर गुरुत्वाकर्षण के प्रभाव को निर्धारित करने वाला गुणक |
| `bounce` | टकराव के बाद उछाल गुणांक |
| `friction` | संपर्क के दौरान घर्षण गुणांक |
| `drag` | गति प्रतिरोध |
| `fixed` | भौतिकी गणनाओं द्वारा वस्तु को हिलने से रोकता है। |
| `solid` | टकरावों पर भौतिक प्रतिक्रिया लागू करने को नियंत्रित करता है। |
| `speed` | वस्तु की तात्कालिक गति का परिमाण |
| `left`, `right` | वस्तु की क्षैतिज सीमाएँ |
| `top`, `bottom` | वस्तु की ऊर्ध्वाधर सीमाएँ |

### भौतिक दुनिया में वस्तु जोड़ना

```dart
world.add(player);
world.add(ball);
```

वस्तुओं के भौतिक अपडेट करने के लिए आपको गेम लूप में `step()` मेथड को कॉल करना होगा।

```dart
update: (game, delta) {
  world.step(delta);
},
```

भौतिक वस्तुओं को प्रदर्शित करने के लिए हम `GameCanvas.body()` मेथड का उपयोग कर सकते हैं।

```dart
draw: (game) {
  final canvas = game.canvas;

  canvas.clear('#171717');

  canvas.body(
    player,
    color: '#2196F3',
  );

  canvas.body(
    ball,
    color: '#FF9800',
  );
},
```

भौतिकी प्रणाली वस्तुओं की स्थितियों की गणना करती है। ये वस्तुएँ किन रंगों में और कैसे प्रदर्शित होंगी, यह ड्रॉइंग फ़ंक्शन निर्धारित करता है।

## 11. गुरुत्वाकर्षण और टकराव

आइए एक सरल भौतिकी सिमुलेशन बनाएँ।

हमारा उद्देश्य एक ऐसी गेंद बनाना है जो गुरुत्वाकर्षण के प्रभाव से नीचे गिरे और ज़मीन से टकराने पर उछले।

```dart
void startSimulation() {
  final world = PhysicsWorld(
    gravityY: 980,
  );

  final ball = PhysicsBody.circle(
    x: 400,
    y: 100,
    radius: 30,
    bounce: 0.85,
    velocityX: 150,
  );

  world.add(ball);

  world.addBounds(
    width: 800,
    height: 600,
    bounce: 1,
  );

  startGame(
    'my-game',

    update: (game, delta) {
      world.step(delta);
    },

    draw: (game) {
      final canvas = game.canvas;

      canvas.clear('#171717');

      canvas.body(
        ball,
        color: '#FF9800',
      );
    },
  );
}
```

हम इस फ़ंक्शन को पेज शुरू होने पर कॉल कर सकते हैं।

```dart
Page(
  path: '/',
  pageStarted: startSimulation,
  builder: (data) => [
    Block.gameSurface(
      id: 'my-game',
      width: 800,
      height: 600,
    ),
  ],
)
```

`addBounds()` मेथड भौतिक दुनिया के चारों ओर चार स्थिर सीमा वस्तुएँ जोड़ता है।

```text
┌──────────────────────────┐
│                          │
│          ●               │
│          ↓               │
│          ↓               │
│                          │
│                          │
└──────────────────────────┘
```

जब गेंद ज़मीन पर पहुँचती है तो भौतिकी प्रणाली टकराव का पता लगाती है और उछाल गुणांक के अनुसार उसका वेग अपडेट करती है।

### टकरावों को सुनना

```dart
final world = PhysicsWorld(
  onCollision: (collision) {
    print(collision.first.id);
    print(collision.second.id);
  },
);
```

`PhysicsCollision` ऑब्जेक्ट निम्नलिखित जानकारी रखता है।

| गुण | विवरण |
|---|---|
| `first` | टकराव में शामिल पहली वस्तु |
| `second` | टकराव में शामिल दूसरी वस्तु |
| `normalX` | संपर्क नॉर्मल का क्षैतिज घटक |
| `normalY` | संपर्क नॉर्मल का ऊर्ध्वाधर घटक |
| `depth` | वस्तुओं के एक-दूसरे में धँसने की मात्रा |

Tutisella! की भौतिकी प्रणाली निम्नलिखित आकार युग्मों का समर्थन करती है।

- आयत - आयत
- वृत्त - वृत्त
- वृत्त - आयत

वर्तमान भौतिकी प्रणाली अक्षों के साथ संरेखित आयतों के साथ काम करती है। यह घुमाए गए बहुभुजों के भौतिक टकरावों की गणना नहीं करती है।

### Solid और Fixed के बीच अंतर

```dart
final platform = PhysicsBody(
  x: 400,
  y: 550,
  width: 300,
  height: 30,
  fixed: true,
);
```

`fixed: true` हमें एक ऐसा प्लेटफ़ॉर्म बनाने की अनुमति देता है जो भौतिक बलों के परिणामस्वरूप नहीं हिलता है।

```dart
final coin = PhysicsBody.circle(
  x: 300,
  y: 200,
  radius: 15,
  gravity: 0,
  solid: false,
);
```

`solid: false` का उपयोग करने पर संपर्क का पता लगाया जा सकता है लेकिन वस्तुओं को एक-दूसरे को भौतिक रूप से दूर धकेलने से रोका जाता है।

यह गुण संग्रहणीय वस्तुओं, चेकपॉइंट और ट्रिगर क्षेत्रों को बनाने के लिए उपयोगी है।

> जो वस्तुएँ एक-दूसरे के संपर्क में बनी रहती हैं वे एक से अधिक भौतिकी चरणों में टकराव सूचना उत्पन्न कर सकती हैं। स्कोरिंग प्रक्रियाओं में आपको एक ही वस्तु को बार-बार गिनने से रोकना चाहिए।

[स्रोत कोड देखें | भौतिकी प्रणाली](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/physics.dart)

[MDN | द्वि-आयामी टकराव पहचान](https://developer.mozilla.org/en-US/docs/Games/Techniques/2D_collision_detection)

## 12. भौतिक वस्तुओं को नियंत्रित करना

`PhysicsBody` क्लास वस्तुओं को प्रोग्रामेटिक रूप से प्रबंधित करने के लिए विभिन्न मेथड प्रदान करती है।

### वस्तु की स्थिति बदलना

```dart
player.moveTo(400, 300);
```

### वस्तु को वेग देना

```dart
player.setVelocity(200, 0);
```

### वर्तमान वेग में जोड़ना

```dart
player.push(0, -350);
```

यह क्रिया ऊपर की ओर अचानक वेग परिवर्तन उत्पन्न करती है। उदाहरण के लिए इसका उपयोग किसी पात्र की छलांग के लिए किया जा सकता है।

### बल लगाना

```dart
player.applyForce(500, 0);
```

`applyForce()` लगाए गए बल को वस्तु के द्रव्यमान के अनुसार त्वरण में परिवर्तित करता है।

```text
त्वरण = बल / द्रव्यमान
```

भौतिकी प्रणाली प्रत्येक `step()` क्रिया के बाद संचित त्वरण मानों को रीसेट कर देती है। यदि आप निरंतर बल लगाना चाहते हैं तो आपको `update` के भीतर संबंधित क्रिया को दोहराना होगा।

### वस्तु को रोकना

```dart
player.stop();
```

यह क्रिया वर्तमान वेग और त्वरण को शून्य कर देती है। यदि गुरुत्वाकर्षण सक्रिय है तो वस्तु अगले भौतिकी चरण में फिर से हिल सकती है।

### किसी विशिष्ट बिंदु पर वस्तु खोजना

```dart
final selected = world.bodyAt(
  game.pointerX,
  game.pointerY,
);
```

आप यह भी जाँच सकते हैं कि किसी वस्तु में कोई विशिष्ट निर्देशांक शामिल है या नहीं।

```dart
if (player.contains(game.pointerX, game.pointerY)) {
  print('İşaretçi oyuncunun üzerinde.');
}
```

## 13. ParticleEmitter के साथ कण प्रभाव

गेम में विस्फोट, चिंगारी, कंफ़ेटी और इसी तरह के दृश्य प्रभाव बनाने के लिए कण प्रणालियों का उपयोग किया जाता है।

Tutisella! इस उद्देश्य के लिए `ParticleEmitter` क्लास प्रदान करता है।

```dart
final particles = ParticleEmitter(
  capacity: 1000,
);
```

`capacity` एक ही समय में सक्रिय हो सकने वाले कणों की अधिकतम संख्या निर्धारित करता है।

### कण बनाना

```dart
particles.emit(
  x: 400,
  y: 300,
  count: 50,
  speed: 200,
  spread: 360,
  gravity: 100,
  lifetime: 1.5,
  size: 5,
  colors: [
    '#FF9800',
    '#FFEB3B',
    '#FFFFFF',
  ],
);
```

| पैरामीटर | विवरण |
|---|---|
| `x`, `y` | कणों की प्रारंभिक स्थिति |
| `count` | बनाए जाने वाले कणों की संख्या |
| `speed` | प्रारंभिक गति की ऊपरी सीमा |
| `direction` | प्रसार दिशा, डिग्री में |
| `spread` | प्रसार कोण, डिग्री में |
| `gravity` | ऊर्ध्वाधर त्वरण |
| `lifetime` | सेकंड में कण जीवनकाल की ऊपरी सीमा |
| `size` | कण के आकार की ऊपरी सीमा |
| `colors` | उपयोग किए जा सकने वाले रंग |

कणों को चलाने के लिए आपको `update` और प्रदर्शित करने के लिए `draw` मेथड को कॉल करना होगा।

```dart
startGame(
  'my-game',

  update: (game, delta) {
    particles.update(delta);
  },

  draw: (game) {
    game.canvas.clear('#171717');

    particles.draw(game.canvas);
  },
);
```

### तैयार विस्फोट प्रभाव

```dart
particles.explosion(
  400,
  300,
  count: 100,
);
```

### तैयार कंफ़ेटी प्रभाव

```dart
particles.confetti(
  400,
  300,
  count: 80,
);
```

### कणों को साफ़ करना

```dart
particles.clear();
```

Tutisella! उन कणों को बाद में पुनः उपयोग करने के लिए एक ऑब्जेक्ट पूल में संग्रहीत करता है जिनका जीवनकाल समाप्त हो गया है।

इस दृष्टिकोण को **Object Pooling** कहा जाता है और यह लगातार नए ऑब्जेक्ट बनाने से होने वाली मेमोरी लागत को कम करने में मदद करता है।

[स्रोत कोड देखें | ParticleEmitter](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/particles.dart)

## 14. गेम को रोकना और प्रबंधित करना

आप `getGame()` फ़ंक्शन के साथ शुरू किए गए गेम लूप तक पहुँच सकते हैं।

```dart
final game = getGame('my-game');
```

यदि संबंधित पहचान वाला गेम नहीं मिलता है तो `null` लौटाया जाता है।

### रोकना (पॉज़ करना)

```dart
game?.pause();
```

### फिर से शुरू करना

```dart
game?.resume();
```

### पूरी तरह से बंद करना

```dart
game?.stop();
```

वैकल्पिक रूप से आप गेम पहचान के माध्यम से भी बंद कर सकते हैं।

```dart
stopGame('my-game');
```

### सभी गेम बंद करना

```dart
stopAllGames();
```

`pause()` के साथ रोके गए गेम को `resume()` के साथ फिर से शुरू किया जा सकता है। वहीं `stop()` गेम लूप को समाप्त कर देता है और संबंधित इवेंट लिसनर्स को हटा देता है। बंद किए गए गेम को फिर से शुरू करने के लिए `startGame()` को कॉल किया जाना चाहिए।

हम इन कार्यों को सामान्य Block घटकों से जोड़ सकते हैं।

```dart
Block.button(
  text: 'Duraklat',
  onClick: (_) {
    getGame('my-game')?.pause();
  },
)
```

```dart
Block.button(
  text: 'Devam et',
  onClick: (_) {
    getGame('my-game')?.resume();

    State('my-game').focus();
  },
)
```

Tutisella! एक ही गेम पहचान के साथ नया गेम शुरू होने पर पिछले लूप को बंद कर देता है।

इसके अलावा यह एप्लिकेशन के भीतर पेज बदलने पर मौजूदा गेम लूप को स्वचालित रूप से साफ़ कर देता है।

## 15. व्यावहारिक उदाहरण: प्रकाश शिकार

अब तक सीखी गई विशेषताओं का उपयोग करके आइए एक छोटा गेम विकसित करें।

हमारे गेम के नियम इस प्रकार होंगे।

- खिलाड़ी स्क्रीन के निचले हिस्से में प्लेटफ़ॉर्म को नियंत्रित करता है।
- ऊपर से गिरने वाले प्रकाश गोलों को पकड़ने की कोशिश करता है।
- पकड़ा गया प्रत्येक गोला एक अंक दिलाता है।
- छूटा हुआ प्रत्येक गोला एक जीवन कम करता है।
- स्कोर बढ़ने पर गोलों की प्रारंभिक गति बढ़ जाती है।
- खिलाड़ी के पास तीन जीवन होते हैं।
- प्रत्येक सफल पकड़ पर एक कण प्रभाव बनता है।

आप नीचे दिए गए कोड का उपयोग सीधे `app.dart` में कर सकते हैं।

```dart
import 'dart:math';

import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',

    pageStarted: startRound,

    builder: (_) => [
      Block.h1('Işık Avı'),

      Block.p(
        'Ok tuşlarıyla hareket et veya ekranda '
        'parmağını sürükle.',
      ),

      Block.gameSurface(
        id: 'arena',
        width: 640,
        height: 360,
      ),

      Block.button(
        text: 'Sıfırla',
        onClick: (_) => startRound(),
      ),
    ],
  ),
];

void startRound() {
  final random = Random();

  final sparks = ParticleEmitter(
    capacity: 100,
  );

  var score = 0;
  var lives = 3;
  var started = false;

  final paddle = PhysicsBody(
    x: 320,
    y: 326,
    width: 100,
    height: 16,
    fixed: true,
  );

  final light = PhysicsBody.circle(
    x: 320,
    y: 56,
    radius: 12,
    velocityY: 60,
    solid: false,
  );

  void drop() {
    light.moveTo(
      16 + random.nextDouble() * 608,
      56,
    );

    light.velocityY = 60.0 + min(score, 10) * 8;
  }

  final world = PhysicsWorld(
    gravityY: 160,

    onCollision: (_) {
      score++;

      sparks.emit(
        x: light.x,
        y: light.y,
        count: 16,
        direction: -90,
        spread: 140,
        lifetime: 0.4,
        colors: const [
          '#FFD166',
          '#FFFFFF',
        ],
      );

      drop();
    },
  )
    ..add(paddle)
    ..add(light);

  startGame(
    'arena',

    update: (game, dt) {
      if (lives == 0) return;

      if (!started) {
        started =
            game.pointerDown || game.keyDown('Space');

        return;
      }

      if (game.keyDown('ArrowLeft')) {
        paddle.x -= 520 * dt;
      }

      if (game.keyDown('ArrowRight')) {
        paddle.x += 520 * dt;
      }

      if (game.pointerDown) {
        paddle.x = game.pointerX;
      }

      paddle.x = paddle.x
          .clamp(50.0, 590.0)
          .toDouble();

      world.step(dt);

      sparks.update(dt);

      if (light.top > game.canvas.height) {
        lives--;

        drop();
      }
    },

    draw: (game) {
      final canvas = game.canvas;

      canvas.clear('#101A32');

      canvas.text(
        'Puan: $score',
        20,
        28,
      );

      canvas.text(
        'Can: $lives',
        550,
        28,
      );

      if (lives == 0) {
        canvas.text(
          'Oyun bitti! Puan: $score',
          215,
          180,
          font: '22px sans-serif',
        );

        game.pause();

        return;
      }

      if (!started) {
        canvas.text(
          'Başlamak için dokun veya boşluk tuşuna bas.',
          150,
          180,
        );
      }

      canvas.body(
        paddle,
        color: '#54E4CF',
      );

      canvas.circle(
        light.x,
        light.y,
        19,
        color: '#FFD16633',
      );

      canvas.body(
        light,
        color: '#FFD166',
      );

      sparks.draw(canvas);
    },
  );
}
```

### गेम का कार्य सिद्धांत

खिलाड़ी द्वारा नियंत्रित प्लेटफ़ॉर्म को `fixed: true` के रूप में परिभाषित किया गया है।

```dart
final paddle = PhysicsBody(
  x: 320,
  y: 326,
  width: 100,
  height: 16,
  fixed: true,
);
```

इस प्रकार प्लेटफ़ॉर्म गुरुत्वाकर्षण से प्रभावित नहीं होता है। हम इसकी स्थिति को कीबोर्ड और पॉइंटर इनपुट के अनुसार स्वयं बदलते हैं।

प्रकाश गोले में `solid: false` का उपयोग किया गया है।

```dart
solid: false,
```

यह गुण हमें गोले और प्लेटफ़ॉर्म के संपर्क का पता लगाने की अनुमति देता है जबकि भौतिक उछाल होने से रोकता है।

चूँकि भौतिक दुनिया में केवल दो वस्तुएँ हैं, इसलिए होने वाले प्रत्येक टकराव का अर्थ सफल पकड़ है।

```dart
onCollision: (_) {
  score++;

  drop();
},
```

`drop()` फ़ंक्शन के साथ हम गोले को एक नई प्रारंभिक स्थिति में ले जाते हैं।

```dart
light.moveTo(
  16 + random.nextDouble() * 608,
  56,
);
```

जैसे-जैसे खिलाड़ी अंक अर्जित करता है, हम गोले की प्रारंभिक गति बढ़ाते हैं।

```dart
light.velocityY = 60.0 + min(score, 10) * 8;
```

इस गणना के परिणामस्वरूप निम्नलिखित गति मान प्राप्त होते हैं।

| अंक | प्रारंभिक गति |
|---|---|
| 0 | 60 |
| 1 | 68 |
| 5 | 100 |
| 10 | 140 |
| 20 | 140 |

`min()` फ़ंक्शन गति वृद्धि को सीमित करता है। इस प्रकार हम गेम के बाद के चरणों में अनियंत्रित रूप से तेज़ होने से रोकते हैं।

अंत में, जब पूरा गोला गेम क्षेत्र के नीचे चला जाता है तो हम खिलाड़ी का जीवन कम कर देते हैं।

```dart
if (light.top > game.canvas.height) {
  lives--;

  drop();
}
```

जब जीवन की संख्या शून्य हो जाती है तो गेम ओवर संदेश ड्रॉ किया जाता है और गेम लूप को रोक दिया जाता है।

रीसेट बटन `startRound()` फ़ंक्शन को फिर से कॉल करके एक नई गेम स्थिति बनाता है।

## 16. गेम विकसित करते समय प्रदर्शन

रीयल-टाइम गेम में एक सेकंड के भीतर सैकड़ों गणनाएँ और ड्रॉइंग कार्य किए जा सकते हैं।

इसलिए सामान्य वेब एप्लिकेशन में कम लागत वाले कुछ कार्य गेम लूप के भीतर महत्वपूर्ण प्रदर्शन समस्याओं का कारण बन सकते हैं।

### हर फ्रेम में नए ऑब्जेक्ट बनाने से बचें

निम्नलिखित उपयोग प्रत्येक अपडेट चरण में एक नया ऑब्जेक्ट बनाता है।

```dart
update: (game, delta) {
  final player = PhysicsBody(
    x: 100,
    y: 100,
  );
},
```

गेम लूप के बाहर ऑब्जेक्ट बनाना और उसके मौजूदा मानों को अपडेट करना अधिक उपयुक्त है।

```dart
final player = PhysicsBody(
  x: 100,
  y: 100,
);

startGame(
  'my-game',

  update: (game, delta) {
    player.x += 100 * delta;
  },

  draw: (game) {
    game.canvas.clear('#171717');
    game.canvas.body(player);
  },
);
```

### हर फ्रेम में setState कॉल न करें

```dart
update: (game, delta) {
  setState();
},
```

यह उपयोग पूरे पेज के अनावश्यक रूप से पुनः मूल्यांकन का कारण बन सकता है।

गेम के भीतर लगातार बदलने वाली वस्तुओं को आपको `GameCanvas` के माध्यम से ड्रॉ करना चाहिए।

सामान्य Block घटकों में मौजूद स्कोर या इन्वेंट्री जैसी जानकारी को आप केवल तभी अपडेट कर सकते हैं जब उनके मान बदलते हैं।

### भौतिकी गणनाओं को सीमित करें

भौतिक दुनिया में जोड़ी गई वस्तुओं की संख्या बढ़ने पर टकराव गणनाओं की लागत भी बढ़ सकती है।

Tutisella! टकराव उम्मीदवारों को निर्धारित करते समय वस्तुओं को उनकी क्षैतिज सीमाओं के अनुसार क्रमबद्ध करता है और कुछ ऐसे वस्तु युग्मों को शुरुआती चरण में ही हटा देता है जिनका आपस में टकराना संभव नहीं है।

इसके साथ ही उन वस्तुओं को भौतिक दुनिया से हटाना महत्वपूर्ण है जिनका अब उपयोग नहीं किया जाता है।

```dart
world.remove(enemy);
```

सभी वस्तुओं को हटाने के लिए आप निम्नलिखित मेथड का उपयोग कर सकते हैं।

```dart
world.clear();
```

### अपनी आवश्यकता के अनुसार अपडेट आवृत्ति निर्धारित करें

```dart
startGame(
  'my-game',
  updatesPerSecond: 60,
  maxStepsPerFrame: 5,

  update: (game, delta) {
    world.step(delta);
  },

  draw: (game) {
    // Çizimler
  },
);
```

उच्च अपडेट आवृत्ति तेज़ी से चलने वाली वस्तुओं के भौतिकी सिमुलेशन में सुधार कर सकती है। इसके बदले प्रोसेसर की लागत बढ़ जाती है।

Tutisella! का वर्तमान `PhysicsWorld.step()` कार्यान्वयन एक एकल भौतिकी चरण को अधिकतम `1 / 30` सेकंड के रूप में मूल्यांकित करता है। भौतिकी-आधारित गेम में अपडेट आवृत्ति निर्धारित करते समय आपको इस सीमा को ध्यान में रखना चाहिए।

### सर्वर के साथ गेम की स्थिति साझा करना

यदि आप एक ऑनलाइन गेम या लीडरबोर्ड विकसित कर रहे हैं, तो ध्यान रखें कि क्लाइंट से भेजे गए स्कोर को उपयोगकर्ता द्वारा बदला जा सकता है।

```dart
await Client.send(
  '/api/game/score',
  {
    'score': score,
  },
);
```

यह अनुरोध सर्वर को केवल क्लाइंट द्वारा रिपोर्ट किया गया स्कोर भेजता है। यह साबित नहीं करता कि स्कोर वास्तव में गेम के नियमों के अनुसार अर्जित किया गया था।

प्रतिस्पर्धी गेम में महत्वपूर्ण गेम नियमों, स्कोर और पुरस्कारों को विश्वसनीय रूप से सत्यापित करने के लिए आपको सर्वर साइड पर अतिरिक्त तंत्र बनाने चाहिए।

## 17. स्रोत कोड

Tutisella! का गेम सिस्टम मुख्य रूप से `lib/src/utils/animation/` डायरेक्टरी में स्थित है।

| स्रोत फ़ाइल | जिम्मेदारी |
|---|---|
| [game_surface.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_surface.dart) | HTML Canvas एलिमेंट का निर्माण |
| [game_types.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_types.dart) | GameLoop, GameCanvas और इवेंट प्रकार |
| [game_web.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_web.dart) | गेम लूप, ड्रॉइंग और उपयोगकर्ता इनपुट |
| [physics.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/physics.dart) | भौतिकी सिमुलेशन और टकराव गणनाएँ |
| [particles.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/particles.dart) | कण प्रणाली और ऑब्जेक्ट पूल |
| [animation_server.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/animation_server.dart) | सर्वर वातावरण में गेम और एनीमेशन समकक्ष |

## सारांश

Tutisella! के साथ गेम विकसित करते समय आप मूल रूप से निम्नलिखित कार्यप्रणाली लागू कर सकते हैं।

1. `Block.gameSurface()` के साथ एक गेम सतह बनाएँ।
2. `pageStarted` के भीतर गेम वस्तुओं को तैयार करें।
3. `startGame()` के साथ गेम लूप शुरू करें।
4. `update` के भीतर उपयोगकर्ता इनपुट और गेम लॉजिक का मूल्यांकन करें।
5. यदि आप भौतिकी का उपयोग कर रहे हैं तो `PhysicsWorld.step()` के साथ सिमुलेशन को आगे बढ़ाएँ।
6. `draw` के भीतर `GameCanvas` के माध्यम से गेम दुनिया को ड्रॉ करें।
7. आवश्यकता होने पर `ParticleEmitter` के साथ दृश्य प्रभाव बनाएँ।
8. `pause()`, `resume()` और `stop()` मेथड के साथ गेम लूप को प्रबंधित करें।

इन तंत्रों का उपयोग करके आप प्लेटफ़ॉर्म गेम, रिफ्लेक्स गेम, भौतिकी-आधारित पहेलियाँ, शैक्षिक सिमुलेशन और विभिन्न द्वि-आयामी ब्राउज़र गेम विकसित कर सकते हैं।
