# Attributes और इवेंट्स

हम किसी वेब पेज पर मौजूद घटकों के रूप-रंग को `Decoration` क्लास के माध्यम से प्रबंधित कर सकते हैं। हालांकि, हमें यह भी परिभाषित करना होता है कि कोई घटक उपयोगकर्ता के साथ कैसे इंटरैक्ट करेगा, उसमें कौन-कौन से HTML एट्रिब्यूट्स होंगे, और कुछ विशेष स्थितियों में वह कौन-से कार्य करेगा।

उदाहरण के लिए, जब किसी बटन पर क्लिक किया जाए तो कोई क्रिया करना, किसी टेक्स्ट फ़ील्ड में लिखा गया मान पढ़ना, या जब माउस कर्सर किसी घटक के ऊपर आए तो उसे पहचानना।

Tutisella! के भीतर हम इन कार्यों को `Attributes` क्लास और इवेंट फ़ंक्शनों के माध्यम से कर सकते हैं।

## 1. Attributes क्या है?

HTML में किसी एलिमेंट को अतिरिक्त जानकारी और व्यवहार प्रदान करने वाली विशेषताओं को **attribute** (एट्रिब्यूट) कहा जाता है।

आइए नीचे दिए गए HTML कोड को देखें।

```html
<input
  type="text"
  placeholder="पुस्तक का नाम"
  required
  maxlength="100"
>
```

इस उदाहरण में `input` एलिमेंट पर चार अलग-अलग एट्रिब्यूट्स परिभाषित किए गए हैं।

| एट्रिब्यूट | कार्य |
|---|---|
| `type` | इनपुट फ़ील्ड का प्रकार निर्धारित करता है। |
| `placeholder` | फ़ील्ड खाली होने पर दिखाया जाने वाला विवरण निर्धारित करता है। |
| `required` | फ़ील्ड को भरना अनिवार्य बनाता है। |
| `maxlength` | दर्ज किए जा सकने वाले अधिकतम अक्षरों की संख्या सीमित करता है। |

Tutisella! में हम यही संरचना नीचे दिए गए तरीके से बना सकते हैं।

```dart
Block.inputText(
  attributes: Attributes(
    placeholder: HtmlPlaceholder('पुस्तक का नाम'),
    required: HtmlRequired.yes,
    maxLength: HtmlMaxLength(100),
  ),
)
```

Tutisella!, HTML एट्रिब्यूट्स को Dart क्लासों के माध्यम से दर्शाता है। इससे आप अपने डेवलपमेंट एनवायरनमेंट की ऑटो-कम्प्लीट और टाइप चेकिंग सुविधाओं का लाभ उठा सकते हैं।

> Tutisella! सोर्स कोड में `Attributes` क्लास के लिए `Attributes` नाम का एक टाइप एलियास भी परिभाषित है। आप दोनों में से किसी भी क्लास नाम का उपयोग कर सकते हैं। हालांकि, Block पर मौजूद पैरामीटर का नाम `attributes` है।

```dart
typedef Attributes = Attributes;
```

[सोर्स कोड देखें | Attributes क्लास](https://github.com/Welverus/Tutisella/blob/main/lib/src/attributes/attributes.dart)

## 2. एट्रिब्यूट्स को परिभाषित करना

Tutisella! में कई HTML एट्रिब्यूट्स की अपनी स्वयं की Dart क्लास होती है।

| HTML एट्रिब्यूट | Tutisella! समकक्ष |
|---|---|
| `title` | `HtmlTitle` |
| `placeholder` | `HtmlPlaceholder` |
| `disabled` | `HtmlDisabled` |
| `required` | `HtmlRequired` |
| `maxlength` | `HtmlMaxLength` |
| `readonly` | `HtmlReadOnly` |
| `checked` | `HtmlChecked` |
| `alt` | `HtmlAlt` |
| `aria-label` | `HtmlAriaLabel` |
| `aria-pressed` | `HtmlAriaPressed` |

उदाहरण के लिए, आइए एक बटन में विवरण जोड़ें और बटन को अक्षम (disabled) करें।

```dart
Block.button(
  text: 'सहेजें',
  attributes: Attributes(
    title: HtmlTitle('परिवर्तन सहेजें'),
    disabled: HtmlDisabled.yes,
    ariaLabel: HtmlAriaLabel('सहेजें'),
  ),
)
```

कुछ एट्रिब्यूट्स पूर्व-परिभाषित मान प्रदान करते हैं।

```dart
HtmlDisabled.yes
HtmlDisabled.no

HtmlRequired.yes
HtmlRequired.no
```

Dart की संदर्भ-आधारित संक्षिप्त लेखन सुविधा (dot shorthand) का उपयोग करके आप इन अभिव्यक्तियों को सरल बना सकते हैं।

```dart
Block.button(
  text: 'सहेजें',
  attributes: Attributes(
    disabled: .yes,
    required: .no,
  ),
)
```

आपको इस बात का ध्यान रखना चाहिए कि कोई एट्रिब्यूट संबंधित HTML एलिमेंट द्वारा समर्थित है या नहीं। उदाहरण के लिए, `required` एट्रिब्यूट टेक्स्ट इनपुट फ़ील्ड में सार्थक होता है, जबकि सामान्य बटन में यह कार्यात्मक नहीं होता।

### तैयार Block पैरामीटर

कुछ तैयार Block मेथड अक्सर उपयोग किए जाने वाले HTML एट्रिब्यूट्स को सीधे पैरामीटर के रूप में प्रदान करते हैं।

```dart
Block.inputText(
  id: 'username',
  placeholder: 'उपयोगकर्ता नाम',
  maxLength: 30,
  isRequired: true,
)
```

इस उपयोग के पीछे भी संबंधित एट्रिब्यूट्स बनाकर Block ऑब्जेक्ट को सौंपे जाते हैं।

[सोर्स कोड देखें | Block निर्माण तंत्र](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/block_builder.dart)

[सभी HTML एट्रिब्यूट्स देखें](https://github.com/Welverus/Tutisella/tree/main/lib/src/attributes)

## 3. Raw के साथ कस्टम एट्रिब्यूट्स परिभाषित करना

जिन HTML एट्रिब्यूट्स के लिए कोई तैयार क्लास उपलब्ध नहीं है या जिन्हें आप सीधे परिभाषित करना चाहते हैं, उनके लिए आप `raw` पैरामीटर का उपयोग कर सकते हैं।

```dart
Block(
  tag: 'article',
  text: 'चालिकुशु',
  attributes: Attributes(
    raw: {
      'data-book-id': '42',
      'data-category': 'उपन्यास',
      'data-price': 150,
    },
  ),
)
```

उत्पन्न होने वाले HTML दस्तावेज़ में संबंधित एलिमेंट में मूल रूप से निम्नलिखित एट्रिब्यूट्स होंगे।

```html
<article
  data-book-id="42"
  data-category="उपन्यास"
  data-price="150"
>
  चालिकुशु
</article>
```

`raw` पैरामीटर `Map<String, Object?>` प्रकार का मान स्वीकार करता है।

समर्थित मूल मान प्रकार निम्नलिखित हैं।

- `String`
- `num`
- `bool`
- `null`

यदि एक ही एट्रिब्यूट को टाइप किए गए पैरामीटर और `raw` दोनों के भीतर परिभाषित किया जाता है, तो `Attributes.toMap()` बनाते समय `raw` के भीतर मौजूद मान को प्राथमिकता दी जाती है।

### DataAttributes

HTML के `data-*` एट्रिब्यूट्स हमें किसी एलिमेंट से एप्लिकेशन-विशिष्ट अतिरिक्त जानकारी जोड़ने की सुविधा देते हैं।

Tutisella! इस उद्देश्य के लिए एक विशेष `dataAttributes` पैरामीटर प्रदान करता है।

```dart
Block(
  tag: 'article',
  text: 'चालिकुशु',
  attributes: Attributes(
    dataAttributes: {
      'book-id': HtmlDataValue.text('42'),
      'price': HtmlDataValue.number(150),
      'available': HtmlDataValue.boolean(true),
    },
  ),
)
```

इस परिभाषा के परिणामस्वरूप निम्नलिखित HTML एट्रिब्यूट्स बनते हैं।

```html
data-book-id="42"
data-price="150"
data-available="true"
```

ध्यान रखें कि `data-*` एट्रिब्यूट्स उपयोगकर्ता द्वारा देखे जा सकते हैं। आपको इन फ़ील्ड में पासवर्ड, API कुंजी या अन्य संवेदनशील जानकारी नहीं रखनी चाहिए।

[MDN | HTML dataset प्रॉपर्टी](https://developer.mozilla.org/en-US/docs/Web/API/HTMLElement/dataset)

## 4. एट्रिब्यूट्स की जांच और परीक्षण करना

`Attributes` क्लास ऐसे मेथड प्रदान करती है जो आपको अपने द्वारा बनाए गए एट्रिब्यूट्स को विभिन्न डेटा प्रारूपों में जांचने की सुविधा देते हैं।

```dart
final attributes = Attributes(
  placeholder: HtmlPlaceholder('पुस्तक का नाम'),
  required: HtmlRequired.yes,
  raw: {
    'data-source': 'catalog',
  },
);
```

### toMap()

एट्रिब्यूट्स को Dart कलेक्शन (Map) में बदलता है।

```dart
final values = attributes.toMap();

print(values['placeholder']);
print(values['required']);
print(values.containsKey('data-source'));
```

आउटपुट:

```text
पुस्तक का नाम
true
true
```

इस तरीके से आप यह जांच सकते हैं कि कोई एट्रिब्यूट परिभाषित है या नहीं और उसका मान क्या है।

### toHTML()

एट्रिब्यूट्स को HTML में उपयोग किए जा सकने वाले टेक्स्ट में बदलता है।

```dart
print(attributes.toHTML());
```

आउटपुट:

```html
placeholder="पुस्तक का नाम" required data-source="catalog"
```

### toJson()

एट्रिब्यूट्स को JSON प्रारूप में `String` मान में बदलता है।

```dart
print(attributes.toJson());
```

```json
{
  "placeholder": "पुस्तक का नाम",
  "required": true,
  "data-source": "catalog"
}
```

इवेंट फ़ंक्शन इन रूपांतरणों में शामिल नहीं किए जाते हैं। Tutisella! इवेंट्स और HTML एट्रिब्यूट्स को अलग-अलग संरचनाओं में प्रबंधित करता है।

### copyWith()

आप किसी मौजूदा `Attributes` ऑब्जेक्ट की कुछ विशेषताओं को बदलकर एक नया ऑब्जेक्ट बना सकते हैं।

```dart
final updatedAttributes = attributes.copyWith(
  placeholder: HtmlPlaceholder('लेखक का नाम'),
  required: HtmlRequired.no,
);
```

यह क्रिया मूल `attributes` ऑब्जेक्ट को नहीं बदलती है।

## 5. इवेंट्स क्या हैं?

वेब एप्लिकेशन में उपयोगकर्ता या ब्राउज़र द्वारा किए जाने वाले कुछ विशेष कार्यों को **event** (इवेंट) कहा जाता है।

किसी बटन पर क्लिक करना, कीबोर्ड से कोई कुंजी दबाना, पेज को स्क्रॉल करना या किसी फ़ॉर्म को सबमिट करना इसके उदाहरण हैं।

Tutisella! के भीतर हम Dart फ़ंक्शनों के माध्यम से इवेंट्स को सुन सकते हैं।

आइए एक बटन के माध्यम से सबसे सरल उदाहरण देखें।

```dart
Block.button(
  text: 'मुझ पर क्लिक करें',
  onClick: (details) {
    print('बटन पर क्लिक किया गया।');
  },
)
```

जब भी उपयोगकर्ता बटन पर क्लिक करता है, `onClick` पैरामीटर को दिया गया फ़ंक्शन चलता है।

हम यही व्यवहार `Attributes` के माध्यम से भी परिभाषित कर सकते हैं।

```dart
Block.button(
  text: 'मुझ पर क्लिक करें',
  attributes: Attributes(
    onClick: HtmlOnClick((details) {
      print('बटन पर क्लिक किया गया।');
    }),
  ),
)
```

`Attributes` के माध्यम से इवेंट परिभाषित करने से हमें उन Block मेथड्स में भी इंटरैक्शन बनाने की सुविधा मिलती है जो सीधे संबंधित इवेंट पैरामीटर प्रदान नहीं करते।

उदाहरण के लिए, हम यह पहचान सकते हैं कि किसी पैराग्राफ पर क्लिक किया गया है।

```dart
Block.p(
  'इस टेक्स्ट पर क्लिक करें।',
  attributes: Attributes(
    onClick: HtmlOnClick((details) {
      print('पैराग्राफ पर क्लिक किया गया।');
    }),
  ),
)
```

यदि आप कोई ऐसा घटक डिज़ाइन कर रहे हैं जो उपयोगकर्ता क्रिया करेगा, तो कीबोर्ड एक्सेसिबिलिटी की दृष्टि से आपको `Block.button` जैसे उसके उद्देश्य के अनुरूप HTML एलिमेंट्स को प्राथमिकता देनी चाहिए।

## 6. EventDetails क्लास

Tutisella! के भीतर इवेंट फ़ंक्शनों का मूल प्रकार नीचे दिए गए अनुसार परिभाषित है।

```dart
typedef EventCallback = void Function(EventDetails details);
```

जब कोई इवेंट घटित होता है, तो Tutisella! संबंधित फ़ंक्शन को एक `EventDetails` ऑब्जेक्ट भेजता है।

यह ऑब्जेक्ट हमें इवेंट का प्रकार, वह जिस एलिमेंट पर हुआ, माउस कोऑर्डिनेट्स और कीबोर्ड जानकारी जैसे विभिन्न डेटा तक पहुंच प्रदान करता है।

```dart
Block.button(
  id: 'save-button',
  text: 'सहेजें',
  onClick: (details) {
    print(details.type);
    print(details.id);
    print(details.clientX);
    print(details.clientY);
  },
)
```

संभावित आउटपुट नीचे दिए गए अनुसार है।

```text
click
save-button
425
280
```

### अक्सर उपयोग की जाने वाली EventDetails प्रॉपर्टीज़

| प्रॉपर्टी | विवरण |
|---|---|
| `type` | घटित हुए इवेंट का प्रकार। |
| `id` | उस एलिमेंट की आईडी जिससे इवेंट लिसनर जुड़ा है। |
| `target` | वह लक्ष्य जहां से इवेंट शुरू हुआ। |
| `currentTarget` | वह लक्ष्य जिससे इवेंट लिसनर जुड़ा है। |
| `value` | लक्ष्य इनपुट फ़ील्ड का वर्तमान मान। |
| `checked` | लक्ष्य एलिमेंट की चेक की गई स्थिति। |
| `key` | कीबोर्ड पर दबाई गई कुंजी का मान। |
| `code` | कीबोर्ड पर भौतिक कुंजी का कोड। |
| `clientX` | व्यूपोर्ट के सापेक्ष क्षैतिज कोऑर्डिनेट। |
| `clientY` | व्यूपोर्ट के सापेक्ष ऊर्ध्वाधर कोऑर्डिनेट। |
| `pageX` | दस्तावेज़ के सापेक्ष क्षैतिज कोऑर्डिनेट। |
| `pageY` | दस्तावेज़ के सापेक्ष ऊर्ध्वाधर कोऑर्डिनेट। |
| `button` | संबंधित माउस बटन। |
| `ctrlKey` | Ctrl कुंजी के दबे होने की स्थिति। |
| `shiftKey` | Shift कुंजी के दबे होने की स्थिति। |
| `altKey` | Alt कुंजी के दबे होने की स्थिति। |
| `timeStamp` | इवेंट घटित होने के समय की जानकारी। |

प्रत्येक इवेंट सभी प्रॉपर्टीज़ प्रदान नहीं करता। उदाहरण के लिए, कीबोर्ड इवेंट में माउस कोऑर्डिनेट्स नहीं हो सकते। इसलिए कई प्रॉपर्टीज़ nullable के रूप में परिभाषित की गई हैं।

[सोर्स कोड देखें | EventDetails और EventCallback](https://github.com/Welverus/Tutisella/blob/main/lib/src/attributes/event_details.dart)

## 7. Target और CurrentTarget के बीच अंतर

नेस्टेड Block संरचनाओं में `target` और `currentTarget` अवधारणाओं को सही ढंग से समझना महत्वपूर्ण है।

आइए नीचे दिए गए उदाहरण को देखें।

```dart
Block.button(
  id: 'save-button',
  contents: [
    Block.span(
      'सहेजें',
      id: 'save-text',
    ),
  ],
  onClick: (details) {
    print(details.target.id);
    print(details.currentTarget.id);
  },
)
```

इस उदाहरण में एक बटन के अंदर एक `span` एलिमेंट है।

```text
button (save-button)
└── span (save-text)
```

जब उपयोगकर्ता सीधे टेक्स्ट पर क्लिक करता है, तो निम्नलिखित आउटपुट प्राप्त होता है।

```text
save-text
save-button
```

क्योंकि इवेंट `span` एलिमेंट में शुरू हुआ और ऊपरी एलिमेंट `button` पर मौजूद इवेंट लिसनर तक पहुंचा।

| प्रॉपर्टी | मान |
|---|---|
| `details.target.id` | `save-text` |
| `details.currentTarget.id` | `save-button` |
| `details.id` | `save-button` |

किसी इवेंट के शुरू होने वाले एलिमेंट से ऊपर के एलिमेंट्स की ओर फैलने को **Event Bubbling** कहा जाता है।

### लक्ष्य एलिमेंट की प्रॉपर्टीज़ पढ़ना

`target` और `currentTarget`, `EventTargetDetails` प्रकार के ऑब्जेक्ट होते हैं।

```dart
onClick: (details) {
  print(details.currentTarget.tag);
  print(details.currentTarget.text);
  print(details.currentTarget.className);
  print(details.currentTarget.disabled);
  print(details.currentTarget.clientWidth);
  print(details.currentTarget.clientHeight);
},
```

जिन ब्राउज़र प्रॉपर्टीज़ का कोई तैयार समकक्ष नहीं है, उन्हें आप `get<T>()` मेथड से भी पढ़ सकते हैं।

```dart
final title = details.currentTarget.get<String>('title');
```

कस्टम डेटा एट्रिब्यूट्स तक पहुंचना भी संभव है।

```dart
final bookId = details.currentTarget.get<String>(
  'dataset.bookId',
);
```

यह अभिव्यक्ति HTML के भीतर `data-book-id` एट्रिब्यूट का मान पढ़ती है।

[MDN | Event.currentTarget](https://developer.mozilla.org/en-US/docs/Web/API/Event/currentTarget)

## 8. माउस इवेंट्स

माउस इवेंट्स हमें उपयोगकर्ता के कर्सर की गति और माउस बटनों से किए जाने वाले कार्यों को ट्रैक करने की सुविधा देते हैं।

| इवेंट | घटित होने की स्थिति |
|---|---|
| `onClick` | जब एलिमेंट पर क्लिक किया जाए |
| `onMouseEnter` | जब माउस एलिमेंट के क्षेत्र में प्रवेश करे |
| `onMouseLeave` | जब माउस एलिमेंट के क्षेत्र से बाहर निकले |
| `onMouseMove` | जब माउस एलिमेंट के ऊपर चले |
| `onMouseDown` | जब माउस बटन दबाया जाए |
| `onMouseUp` | जब माउस बटन छोड़ा जाए |
| `onMouseOver` | जब माउस एलिमेंट या उसके चाइल्ड एलिमेंट्स के ऊपर आए |
| `onMouseOut` | जब माउस संबंधित लक्ष्य के क्षेत्र से बाहर निकले |
| `onWheel` | जब माउस व्हील घुमाया जाए |

आइए अब एक ऐसा उदाहरण बनाएं जो पहचानता है कि माउस कर्सर किसी बटन के ऊपर आया है।

```dart
Page(
  path: '/',
  builder: (data) => [
    Block.button(
      text: 'पुस्तक विवरण',
      attributes: Attributes(
        onMouseEnter: HtmlOnMouseEnter((details) {
          State('info').setText('पुस्तक का विवरण देखें।');
        }),
        onMouseLeave: HtmlOnMouseLeave((details) {
          State('info').setText('');
        }),
      ),
    ),
    Block.p(
      '',
      id: 'info',
    ),
  ],
)
```

जब माउस बटन के ऊपर आता है तो विवरण दिखाई देता है। बटन से हटने पर विवरण हट जाता है।

यहाँ हमने `State` क्लास का उपयोग करके केवल `info` आईडी वाले घटक का टेक्स्ट बदला है।

### MouseEnter और MouseOver के बीच अंतर

`mouseenter` इवेंट तब घटित होता है जब किसी एलिमेंट की सीमाओं में प्रवेश किया जाता है और यह ऊपरी एलिमेंट्स की ओर नहीं फैलता।

दूसरी ओर `mouseover` इवेंट फैल सकता है। चाइल्ड एलिमेंट्स के बीच जाने से ऊपरी एलिमेंट में मौजूद लिसनर फिर से चल सकता है।

यदि आप नेस्टेड घटकों से बने कार्ड के ऊपर माउस आने की पहचान करना चाहते हैं, तो आमतौर पर `onMouseEnter` और `onMouseLeave` का उपयोग करना अधिक उपयुक्त होता है।

[MDN | MouseEnter और MouseOver की तुलना](https://developer.mozilla.org/en-US/docs/Web/API/Element/mouseenter_event)

## 9. कीबोर्ड इवेंट्स

कीबोर्ड इवेंट्स का उपयोग करके आप यह जांच सकते हैं कि उपयोगकर्ता ने कौन-सी कुंजी दबाई है और क्या सहायक कुंजियां (modifier keys) दबाई गई हैं।

```dart
Block.inputText(
  id: 'search',
  placeholder: 'पुस्तक खोजें',
  attributes: Attributes(
    onKeyDown: HtmlOnKeyDown((details) {
      if (details.key == 'Enter') {
        final query = details.value;

        print('खोजी जाने वाली पुस्तक: $query');
      }
    }),
  ),
)
```

जब उपयोगकर्ता टेक्स्ट फ़ील्ड में Enter कुंजी दबाता है, तो हम खोज प्रक्रिया शुरू कर सकते हैं।

हम एक साथ कई कुंजियों के उपयोग को भी नियंत्रित कर सकते हैं।

```dart
onKeyDown: HtmlOnKeyDown((details) {
  if (details.ctrlKey == true &&
      details.key?.toLowerCase() == 's') {
    details.preventDefault();

    print('सहेजने की प्रक्रिया शुरू हुई।');
  }
}),
```

इस उदाहरण में जब उपयोगकर्ता Ctrl + S कुंजियां दबाता है, तो लिसनर तक पहुंचने वाले इवेंट का डिफ़ॉल्ट व्यवहार रोक दिया जाता है और हमारी अपनी क्रिया निष्पादित होती है।

| प्रॉपर्टी | कार्य |
|---|---|
| `onKeyDown` | जब कोई कुंजी दबाई जाती है तब चलता है। |
| `onKeyUp` | जब कोई कुंजी छोड़ी जाती है तब चलता है। |
| `details.key` | कुंजी द्वारा उत्पन्न मान देता है। |
| `details.code` | भौतिक कुंजी का कोड देता है। |
| `details.repeat` | दर्शाता है कि कुंजी को दबाए रखने के कारण इवेंट दोहराया गया है। |

## 10. फ़ॉर्म और इनपुट इवेंट्स

जिन एप्लिकेशन में हम उपयोगकर्ता से डेटा प्राप्त करते हैं, उनमें सबसे अधिक मिलने वाले कुछ इवेंट्स `onInput`, `onChange` और `onSubmit` हैं।

### OnInput

जब इनपुट फ़ील्ड का मान उपयोगकर्ता द्वारा बदला जाता है तब चलता है।

```dart
Block.inputText(
  id: 'username',
  placeholder: 'उपयोगकर्ता नाम',
  onInput: (details) {
    print(details.value);
  },
)
```

यदि उपयोगकर्ता क्रमशः `D`, `a`, `r` और `t` अक्षर टाइप करता है, तो निम्नलिखित आउटपुट प्राप्त होते हैं।

```text
D
Da
Dar
Dart
```

इस इवेंट का उपयोग लाइव खोज, कैरेक्टर काउंटर और त्वरित सत्यापन (instant validation) में किया जा सकता है।

### OnChange

जब किसी इनपुट फ़ील्ड में किया गया परिवर्तन ब्राउज़र द्वारा पक्का (commit) कर दिया जाता है तब चलता है। इवेंट घटित होने का समय उपयोग किए गए HTML एलिमेंट पर निर्भर करता है।

```dart
Block.inputText(
  placeholder: 'ईमेल पता',
  onChange: (details) {
    print('नया मान: ${details.value}');
  },
)
```

टेक्स्ट फ़ील्ड में यह आमतौर पर तब घटित होता है जब उपयोगकर्ता मान बदलने के बाद फ़ील्ड से फ़ोकस हटाता है।

### OnSubmit

जब कोई फ़ॉर्म सबमिट किया जाता है तब चलता है।

```dart
Block.form(
  onSubmit: (details) {
    details.preventDefault();

    final username = State('username').getValue();

    print('उपयोगकर्ता नाम: $username');
  },
  contents: [
    Block.formLabel(
      'उपयोगकर्ता नाम',
      forId: 'username',
    ),
    Block.inputText(
      id: 'username',
      isRequired: true,
    ),
    Block.submit('भेजें'),
  ],
)
```

`preventDefault()` का उपयोग करके हमने ब्राउज़र के डिफ़ॉल्ट फ़ॉर्म सबमिट करने के व्यवहार को रोका है। इस प्रकार हम फ़ॉर्म डेटा को अपने Dart कोड के भीतर प्रोसेस कर सकते हैं।

## 11. इवेंट्स के व्यवहार को नियंत्रित करना

`EventDetails` क्लास इवेंट्स के डिफ़ॉल्ट व्यवहार और उनके फैलने के तरीके को नियंत्रित करने के लिए तीन महत्वपूर्ण मेथड प्रदान करती है।

### preventDefault()

रद्द किए जा सकने वाले इवेंट के ब्राउज़र द्वारा किए जाने वाले डिफ़ॉल्ट व्यवहार को रोकता है।

```dart
details.preventDefault();
```

उदाहरण के लिए, इसका उपयोग किसी फ़ॉर्म के मानक HTTP सबमिशन को रोकने के लिए किया जा सकता है।

### stopPropagation()

इवेंट को अन्य एलिमेंट्स तक फैलने से रोकता है।

```dart
Block(
  tag: 'div',
  onClick: (details) {
    print('बाहरी क्षेत्र पर क्लिक किया गया।');
  },
  contents: [
    Block.button(
      text: 'हटाएं',
      onClick: (details) {
        details.stopPropagation();

        print('हटाएं बटन पर क्लिक किया गया।');
      },
    ),
  ],
)
```

जब उपयोगकर्ता हटाएं बटन पर क्लिक करता है, तो केवल निम्नलिखित संदेश दिखाई देता है।

```text
हटाएं बटन पर क्लिक किया गया।
```

यदि `stopPropagation()` का उपयोग नहीं किया जाता, तो क्लिक इवेंट ऊपरी एलिमेंट के लिसनर तक भी पहुंच जाता।

### stopImmediatePropagation()

इवेंट के फैलने को रोकता है और उसी लक्ष्य पर अभी तक न चले अन्य इवेंट लिसनरों को चलने से रोकता है।

```dart
details.stopImmediatePropagation();
```

| मेथड | डिफ़ॉल्ट व्यवहार रोकता है | फैलाव रोकता है |
|---|---|---|
| `preventDefault()` | हां, यदि इवेंट रद्द करने योग्य हो | नहीं |
| `stopPropagation()` | नहीं | हां |
| `stopImmediatePropagation()` | नहीं | हां |

अधिक विस्तृत जानकारी के लिए आप संबंधित ब्राउज़र दस्तावेज़ देख सकते हैं।

- [MDN | preventDefault](https://developer.mozilla.org/en-US/docs/Web/API/Event/preventDefault)
- [MDN | stopPropagation](https://developer.mozilla.org/en-US/docs/Web/API/Event/stopPropagation)
- [MDN | stopImmediatePropagation](https://developer.mozilla.org/en-US/docs/Web/API/Event/stopImmediatePropagation)

## 12. रनटाइम के दौरान एट्रिब्यूट्स बदलना

किसी Block के बनने के बाद उसके एट्रिब्यूट्स को पढ़ने या बदलने के लिए आप `State` क्लास का उपयोग कर सकते हैं।

सबसे पहले आइए एक बटन परिभाषित करें।

```dart
Block.button(
  id: 'save-button',
  text: 'सहेजें',
  disabled: true,
)
```

### मौजूदा एट्रिब्यूट्स पढ़ना

```dart
final attributes = State('save-button').getAttributes();

print(attributes);
```

हम यह जांच सकते हैं कि कोई विशेष एट्रिब्यूट मौजूद है या नहीं।

```dart
final isDisabled = State('save-button')
    .getAttributes()
    .containsKey('disabled');

print(isDisabled);
```

HTML में `disabled` जैसे बूलियन एट्रिब्यूट्स की उपस्थिति दर्शाती है कि संबंधित विशेषता सक्रिय है।

इसलिए `disabled` एट्रिब्यूट की जांच करते समय यह देखना उपयुक्त होता है कि एट्रिब्यूट मौजूद है या नहीं।

### एट्रिब्यूट्स अपडेट करना

```dart
State('save-button').setAttributes(
  Attributes(
    disabled: .no,
    title: HtmlTitle('अब आप सहेज सकते हैं।'),
  ),
);
```

बटन की सक्रिय स्थिति बदलने के लिए एक छोटा तरीका भी उपलब्ध है।

```dart
State('save-button').setEnabled(true);
```

### इवेंट्स अपडेट करना

आप किसी Block पर मौजूद इवेंट लिसनरों को रनटाइम के दौरान बदल सकते हैं।

```dart
State('save-button').setEvents({
  'click': (details) {
    print('नया क्लिक कार्य चलाया गया।');
  },
  'mouseenter': (details) {
    print('माउस बटन के ऊपर है।');
  },
});
```

`setEvents()` मौजूदा इवेंट सेट को दिए गए नए इवेंट सेट से बदल देता है।

सभी इवेंट लिसनरों को हटाने के लिए आप एक खाली कलेक्शन भेज सकते हैं।

```dart
State('save-button').setEvents({});
```

इन कार्यों में उपयोग किए जाने वाले `State` मेथड्स ब्राउज़र में मौजूद एलिमेंट्स के साथ काम करते हैं। इसलिए संबंधित Block का बना होना और सुलभ स्थिति में होना आवश्यक है।

[सोर्स कोड देखें | State संचालन](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/state_operations.dart)

## 13. व्यावहारिक उदाहरण: पसंदीदा बटन

आइए अब सीखी गई विशेषताओं को एक साथ मिलाकर एक ऐसा इंटरफ़ेस बनाएं जहां हम किसी पुस्तक की पसंदीदा स्थिति बदल सकें।

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      Block.h1('चालिकुशु'),

      Block.button(
        id: 'favorite',
        text: 'पसंदीदा',
        attributes: Attributes(
          ariaPressed: .falseValue,

          dataAttributes: {
            'book-id': HtmlDataValue.text('42'),
          },

          onMouseEnter: HtmlOnMouseEnter((details) {
            State('hint').setText(
              'पसंदीदा स्थिति बदलने के लिए क्लिक करें।',
            );
          }),

          onMouseLeave: HtmlOnMouseLeave((details) {
            State('hint').setText('');
          }),

          onClick: HtmlOnClick((details) {
            final button = State('favorite');
            final attributes = button.getAttributes();

            final selected =
                attributes['aria-pressed'] == 'true';

            button.setAttributes(
              Attributes(
                ariaPressed: HtmlAriaPressed.fromBool(
                  !selected,
                ),
              ),
            );

            State('result').setText(
              selected
                  ? 'पसंदीदा से हटाया गया।'
                  : 'पसंदीदा में जोड़ा गया।',
            );
          }),
        ),
      ),

      Block.p('', id: 'hint'),

      Block.p(
        'अभी तक नहीं चुना गया।',
        id: 'result',
      ),
    ],
  ),
];
```

आइए इस एप्लिकेशन में हमारे द्वारा किए गए कार्यों की समीक्षा करें।

1. `dataAttributes` के साथ बटन से एक पुस्तक संख्या जोड़ी।
2. `ariaPressed` के साथ बटन की प्रारंभिक स्थिति निर्धारित की।
3. `onMouseEnter` के साथ पहचाना कि माउस कर्सर बटन के ऊपर आया है।
4. `onMouseLeave` के साथ विवरण टेक्स्ट हटाया।
5. `onClick` के साथ उपयोगकर्ता की क्लिक क्रिया को पकड़ा।
6. `getAttributes()` के साथ वर्तमान पसंदीदा स्थिति पढ़ी।
7. `setAttributes()` के साथ बटन की स्थिति बदली।
8. `setText()` के साथ उपयोगकर्ता को क्रिया का परिणाम बताया।

`aria-pressed` एट्रिब्यूट का उपयोग सहायक तकनीकों को टॉगल किए जा सकने वाले बटनों की स्थिति बताने के लिए किया जाता है।

इस उदाहरण में पसंदीदा जानकारी केवल वर्तमान इंटरफ़ेस पर रखी जाती है। यदि आप चाहते हैं कि जानकारी स्थायी रहे, तो आपको स्टोरेज सिस्टम या सर्वर सेवा का उपयोग करना चाहिए।

[MDN | aria-pressed एट्रिब्यूट](https://developer.mozilla.org/en-US/docs/Web/Accessibility/ARIA/Reference/Attributes/aria-pressed)

## 14. इवेंट्स बैकग्राउंड में कैसे काम करते हैं?

आप यह सोच रहे होंगे कि Tutisella! में हमारे द्वारा परिभाषित Dart फ़ंक्शन HTML दस्तावेज़ में कैसे स्थानांतरित किए जाते हैं।

आइए नीचे दिए गए Block को देखें।

```dart
Block.button(
  id: 'example',
  text: 'क्लिक करें',
  onClick: (details) {
    print('क्लिक किया गया।');
  },
)
```

जब सर्वर इस घटक को HTML प्रारूप में बदलता है, तो वह नीचे दिए गए जैसा आउटपुट बनाता है।

```html
<button
  id="example"
  type="button"
  data-tutisella-id="0"
>
  क्लिक करें
</button>
```

आप देख सकते हैं कि HTML के भीतर कोई `onclick` एट्रिब्यूट मौजूद नहीं है।

Tutisella! इवेंट फ़ंक्शनों को HTML एट्रिब्यूट्स से अलग एक कलेक्शन में सहेजता है।

`Attributes` क्लास में मौजूद `events` प्रॉपर्टी मूल रूप से नीचे दिए गए तर्क से काम करती है।

```dart
Map<String, EventCallback> get events => {
  if (onClick != null)
    'click': onClick!.callback,

  if (onMouseEnter != null)
    'mouseenter': onMouseEnter!.callback,

  if (onMouseLeave != null)
    'mouseleave': onMouseLeave!.callback,
};
```

जब क्लाइंट-साइड JavaScript चलता है, तो Tutisella! Block ट्री का मूल्यांकन करके संबंधित HTML एलिमेंट्स को ढूंढता है और ब्राउज़र के `addEventListener()` तंत्र के माध्यम से इवेंट लिसनरों को जोड़ता है।

हम इस प्रक्रिया को सरल बनाकर नीचे दिए गए अनुसार दिखा सकते हैं।

```text
Attributes
    │
    ├── toMap()
    │     └── HTML एट्रिब्यूट्स
    │
    └── events
          └── Dart इवेंट फ़ंक्शन
                    │
                    ▼
            क्लाइंट प्रारंभ होता है
                    │
                    ▼
          data-tutisella-id से
          HTML एलिमेंट मिलता है
                    │
                    ▼
            addEventListener()
                    │
                    ▼
             उपयोगकर्ता क्रिया
                    │
                    ▼
           EventDetails बनता है
                    │
                    ▼
           Dart फ़ंक्शन चलता है
```

जब इंटरफ़ेस का पुनर्मूल्यांकन किया जाता है, तो Tutisella! मौजूदा इवेंट कनेक्शनों की भी जांच करता है। वह उपयोग में रहने वाले लिसनरों के फ़ंक्शन अपडेट करता है और अब उपयोग में न आने वाले कनेक्शनों को हटा देता है।

यह तंत्र इंटरफ़ेस अपडेट के दौरान एक ही इवेंट को अनावश्यक रूप से कई बार जुड़ने से रोकता है।

- [सोर्स कोड देखें | HTML एट्रिब्यूट्स का निर्माण](https://github.com/Welverus/Tutisella/blob/main/lib/src/attributes/html_attribute_value.dart)
- [सोर्स कोड देखें | इवेंट कलेक्शन का निर्माण](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/attributes/attributes.dart#L1016-L1131)
- [सोर्स कोड देखें | HTML एलिमेंट्स से इवेंट्स का जुड़ना](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/state/reactive_web.dart#L168-L297)

## सारांश

Tutisella! में किसी घटक की संरचना, रूप-रंग, एट्रिब्यूट्स और उपयोगकर्ता इंटरैक्शन को एक-दूसरे से जुड़ी विभिन्न क्लासों के माध्यम से प्रबंधित किया जाता है।

| क्लास | जिम्मेदारी |
|---|---|
| `Block` | घटक की संरचना और सामग्री |
| `Decoration` | घटक की CSS प्रॉपर्टीज़ |
| `Attributes` | HTML एट्रिब्यूट्स और इवेंट परिभाषाएं |
| `EventDetails` | घटित हुए इवेंट से संबंधित जानकारी |
| `EventTargetDetails` | इवेंट से जुड़े लक्ष्य की प्रॉपर्टीज़ |
| `State` | रनटाइम के दौरान घटक को पढ़ना और अपडेट करना |

इन संरचनाओं का एक साथ उपयोग करके आप ऐसे घटक विकसित कर सकते हैं जो उपयोगकर्ता इंटरैक्शन का उत्तर देते हैं, अपनी स्थिति को स्वयं अपडेट कर सकते हैं और ब्राउज़र सुविधाओं का लाभ उठाते हैं।
