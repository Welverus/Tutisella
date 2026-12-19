# Block संरचना और Blocks

Tutisella! में उपयोगकर्ता इंटरफ़ेस बनाते समय आप जिस क्लास का सबसे अधिक उपयोग करेंगे, वह `Block` क्लास है। एक शीर्षक से लेकर एक जटिल फ़ॉर्म संरचना तक, और एक छवि से लेकर एक एनिमेटेड घटक तक, सभी इंटरफ़ेस तत्व इसी क्लास के माध्यम से दर्शाए जाते हैं।

Tutisella!, 110 (या उससे अधिक!) तैयार घटक विधियों के साथ-साथ Markdown समर्थन और एक सामान्य Block संरचना प्रदान करता है जिससे आप कस्टम HTML तत्व बना सकते हैं।

इस अनुभाग में हम तैयार घटकों, उनके उपयोग के तरीकों और पृष्ठभूमि में होने वाली प्रक्रियाओं की जाँच करेंगे।

## 1. Block क्लास की संरचना

Block ऑब्जेक्ट बनाने का सबसे बुनियादी तरीका सीधे `Block` क्लास के कंस्ट्रक्टर का उपयोग करना है।

```dart
Block(
  tag: 'div',
  id: 'welcome',
  className: 'welcome-container',
  decoration: Decoration(
    padding: .px(16),
    backgroundColor: Color(0x171717),
    borderRadius: .px(12),
  ),
  contents: [
    .h1('नमस्ते दुनिया!'),
    .p('मेरे Tutisella ऐप में आपका स्वागत है।'),
  ],
)
```

इस उदाहरण में हमने एक HTML `div` तत्व बनाया, उसका रूप निर्धारित किया और उसके भीतर दो अलग-अलग घटक रखे।

### Block पैरामीटर

| पैरामीटर | प्रकार | विवरण |
|---|---|---|
| `tag` | `String` | बनाए जाने वाले HTML टैग को निर्धारित करता है। |
| `id` | `String` | घटक की पहचान (ID) निर्धारित करता है। |
| `text` | `String?` | घटक की टेक्स्ट सामग्री निर्धारित करता है। |
| `contents` | `List<Block>?` | उप-घटकों को शामिल करता है। |
| `decoration` | `Decoration?` | CSS गुणों को परिभाषित करता है। |
| `attributes` | `Attributes?` | HTML विशेषताओं और ईवेंट्स को परिभाषित करता है। |
| `className` | `String?` | CSS क्लासों को निर्धारित करता है। |
| `title` | `String?` | घटक के बारे में अतिरिक्त जानकारी प्रदान करता है। |
| `role` | `String?` | घटक की एक्सेसिबिलिटी भूमिका निर्धारित करता है। |
| `tabindex` | `String?` | कीबोर्ड फ़ोकस व्यवहार को नियंत्रित करता है। |
| `lang` | `String?` | सामग्री की भाषा निर्दिष्ट करता है। |
| `dir` | `String?` | टेक्स्ट के लिखने की दिशा निर्धारित करता है। |
| `dataName` | `String?` | HTML तत्व में `data-name` विशेषता जोड़ता है। |
| `onClick` | `EventCallback?` | क्लिक ईवेंट को प्रबंधित करता है। |

सामान्य Block कंस्ट्रक्टर का एकमात्र अनिवार्य पैरामीटर `tag` मान है। तैयार घटकों के उपयोग के उद्देश्य के आधार पर उनके अलग-अलग अनिवार्य पैरामीटर हो सकते हैं।

[सोर्स कोड देखें | Block क्लास](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/block.dart)

## 2. तैयार Blocks कैसे काम करते हैं?

Tutisella! कई सहायक विधियाँ प्रदान करता है ताकि आपको हर HTML तत्व को मैन्युअल रूप से न बनाना पड़े।

उदाहरण के लिए, मान लें कि हम एक शीर्षक बनाना चाहते हैं।

```dart
Block(
  tag: 'h1',
  text: 'नमस्ते दुनिया!',
)
```

हम इसी घटक को निम्नलिखित अभिव्यक्ति से भी बना सकते हैं।

```dart
Block.h1('नमस्ते दुनिया!')
```

जब हम `Block` क्लास के सोर्स कोड को देखते हैं, तो हमें ये परिभाषाएँ मिलती हैं।

```dart
static const h1 = Text.h1;
static const p = Text.p;
static const row = Layout.row;
static const column = Layout.column;
static const button = Button.create;
static const image = Media.image;
```

यहाँ Dart की उस विशेषता का उपयोग किया गया है जिसमें फ़ंक्शन को मान (value) के रूप में उपयोग किया जा सकता है। `Block.h1` सीधे `Text.h1` फ़ंक्शन को संदर्भित करता है।

इसलिए निम्नलिखित तीनों उपयोग समतुल्य हैं।

```dart
Block first = Block.h1('नमस्ते!');
Block second = Text.h1('नमस्ते!');
Block third = .h1('नमस्ते!');
```

तीसरा उपयोग Dart की **dot shorthand** सुविधा का लाभ उठाता है। चूँकि अपेक्षित डेटा प्रकार ज्ञात है, इसलिए क्लास का नाम दोबारा लिखने की आवश्यकता नहीं होती।

### buildBlock फ़ंक्शन

बटन, फ़ॉर्म तत्व, मीडिया घटक और टेबल जैसे कई तैयार घटक पृष्ठभूमि में `buildBlock()` नामक एक साझा सहायक फ़ंक्शन का उपयोग करते हैं।

उदाहरण के लिए:

```dart
Block.button(
  text: 'सहेजें',
  disabled: false,
  onClick: (details) {
    print('सहेजें बटन पर क्लिक किया गया।');
  },
)
```

यह कॉल निम्नलिखित चरणों से होकर गुजरती है।

```text
Block.button()
      │
      ▼
Button.create()
      │
      ▼
buildBlock()
      │
      ├── HTML विशेषताएँ तैयार करता है
      ├── ईवेंट फ़ंक्शन मैप करता है
      ├── विज़ुअल गुण पास करता है
      └── Block ऑब्जेक्ट बनाता है
```

प्रत्येक घटक के लिए इस सहायक फ़ंक्शन का उपयोग करना आवश्यक नहीं है। उदाहरण के लिए, टेक्स्ट और लेआउट घटकों की अपनी निर्माण प्रणाली होती है।

`buildBlock()` का उपयोग फ़्रेमवर्क की आंतरिक प्रणाली में किया जाता है। ऐप विकसित करते समय सामान्य `Block` क्लास और तैयार विधियों का उपयोग करना पर्याप्त है।

- [Block विधियों की परिभाषाएँ](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/block.dart#L351-L460)
- [buildBlock फ़ंक्शन का सोर्स कोड](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/block_builder.dart)

## 3. टेक्स्ट घटक

टेक्स्ट घटक `Text` क्लास के भीतर परिभाषित किए गए हैं।

Tutisella! आपको HTML की सिमेंटिक संरचना को बनाए रखते हुए विभिन्न उद्देश्यों के लिए टेक्स्ट तत्व बनाने की सुविधा देता है।

| Block | उपयोग का उद्देश्य |
|---|---|
| `.h1()` – `.h6()` | विभिन्न स्तरों के शीर्षक |
| `.p()` | पैराग्राफ |
| `.span()` | इनलाइन टेक्स्ट समूह |
| `.b()` | दृश्य रूप से उभारा गया टेक्स्ट |
| `.strong()` | महत्वपूर्ण सामग्री |
| `.i()` | भिन्न अभिव्यक्ति या शब्द |
| `.em()` | सिमेंटिक ज़ोर |
| `.u()` | टेक्स्ट चिह्नांकन |
| `.s()` | अप्रचलित सामग्री |
| `.small()` | अतिरिक्त टिप्पणियाँ और छोटा टेक्स्ट |
| `.mark()` | हाइलाइट किया गया टेक्स्ट |
| `.del()` | हटाई गई सामग्री |
| `.ins()` | बाद में जोड़ी गई सामग्री |
| `.sub()` | सबस्क्रिप्ट |
| `.sup()` | सुपरस्क्रिप्ट |
| `.code()` | सोर्स कोड |
| `.pre()` | पूर्व-फ़ॉर्मेट किया गया टेक्स्ट |
| `.blockquote()` | ब्लॉक-स्तरीय उद्धरण |
| `.q()` | इनलाइन उद्धरण |
| `.cite()` | कृति का नाम या स्रोत शीर्षक |
| `.abbr()` | संक्षिप्त रूप |
| `.kbd()` | कीबोर्ड इनपुट |
| `.samp()` | प्रोग्राम आउटपुट उदाहरण |
| `.variable()` | वेरिएबल या गणितीय अभिव्यक्ति |
| `.dfn()` | परिभाषित किया जा रहा शब्द |
| `.time()` | दिनांक या समय |
| `.address()` | संपर्क जानकारी |
| `.label()` | लेबल |
| `.a()` | HTML लिंक तत्व |
| `.br()` | लाइन ब्रेक |
| `.wbr()` | संभावित लाइन ब्रेक बिंदु |
| `.rich()` | एकाधिक टेक्स्ट घटकों को संयोजित करना |

उदाहरण के लिए:

```dart
Block.column(
  contents: [
    .h1('Tutisella!'),
    .h2('इंस्टॉलेशन'),
    .p('टर्मिनल में निम्नलिखित कमांड चलाएँ।'),
    .code('dart pub add tutisella'),
    .small('Dart SDK आवश्यक है।'),
  ],
)
```

### रिच टेक्स्ट

जब आप किसी टेक्स्ट के केवल एक विशिष्ट भाग को अलग रूप या अर्थ देना चाहते हैं, तो आप `.rich()` का उपयोग कर सकते हैं।

```dart
Block.rich(
  contents: [
    .span('यह क्रिया '),
    .strong('वापस नहीं ली जा सकती'),
    .span('. क्या आप जारी रखना चाहते हैं?'),
  ],
)
```

### कोड हाइलाइटिंग

`Decoration` में `highlightLanguage` गुण के साथ आप सोर्स कोड को उसके सिंटैक्स के अनुसार रंगीन कर सकते हैं।

```dart
Block.pre(
  '''
void main() {
  print("नमस्ते दुनिया!");
}
''',
  decoration: Decoration(
    highlightLanguage: 'dart',
    backgroundColor: Color(0x171717),
    padding: .px(16),
    borderRadius: .px(8),
  ),
)
```

Dart, Java, Kotlin, JavaScript, TypeScript, Python, HTML, CSS, SQL, JSON, YAML, Bash, PowerShell, C, C++ और CSV जैसे फ़ॉर्मेट समर्थित हैं।

- [Text सोर्स कोड](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/text.dart)
- [कोड हाइलाइटिंग प्रणाली](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/highlight_text.dart)

## 4. लेआउट घटक

लेआउट घटक यह निर्धारित करते हैं कि पृष्ठ के भीतर अन्य Block ऑब्जेक्ट्स को कैसे स्थित किया जाएगा।

ये घटक `Layout` क्लास के भीतर परिभाषित हैं और मुख्य रूप से CSS Flexbox और Grid सुविधाओं का उपयोग करते हैं।

| Block | विवरण |
|---|---|
| `.row()` | घटकों को क्षैतिज रूप से व्यवस्थित करता है। |
| `.column()` | घटकों को लंबवत रूप से व्यवस्थित करता है। |
| `.stack()` | घटकों को एक के ऊपर एक रखने की अनुमति देता है। |
| `.positioned()` | किसी घटक की पूर्ण (absolute) स्थिति निर्धारित करता है। |
| `.wrap()` | स्थान में फ़िट न होने वाले घटकों को अगली पंक्ति में ले जाता है। |
| `.grid()` | निर्धारित कॉलम संख्या के अनुसार ग्रिड बनाता है। |
| `.center()` | किसी घटक को क्षैतिज और लंबवत रूप से केंद्र में रखता है। |
| `.spacer()` | लचीला रिक्त स्थान बनाता है। |
| `.sizedBox()` | विशिष्ट आयामों वाला एक क्षेत्र बनाता है। |

### Row और Column

```dart
Block.column(
  gap: .px(16),
  contents: [
    .h1('उपयोगकर्ता प्रोफ़ाइल'),
    .row(
      gap: .px(8),
      contents: [
        .image('/assets/profile.png', width: 48),
        .strong('JeaFriday'),
        .spacer(),
        .button(text: 'संपादित करें'),
      ],
    ),
  ],
)
```

`Row` और `Column` में आपको अक्सर मिलने वाले पैरामीटर निम्नलिखित हैं।

| पैरामीटर | विवरण |
|---|---|
| `mainAlignment` | मुख्य अक्ष पर संरेखण निर्धारित करता है। |
| `crossAlignment` | क्रॉस अक्ष पर संरेखण निर्धारित करता है। |
| `gap` | घटकों के बीच की दूरी निर्धारित करता है। |
| `scrollable` | मुख्य अक्ष पर स्क्रॉलिंग सक्षम करता है। |
| `isExpanded` | घटक को लचीले लेआउट में उपलब्ध स्थान भरने देता है। |

`Row` के लिए मुख्य अक्ष क्षैतिज होता है, और `Column` के लिए लंबवत। यह स्थिति संरेखण पैरामीटर के व्यवहार को सीधे प्रभावित करती है।

### Grid

```dart
Block.grid(
  columns: 3,
  gap: .px(12),
  contents: [
    .p('पहला'),
    .p('दूसरा'),
    .p('तीसरा'),
    .p('चौथा'),
    .p('पाँचवाँ'),
    .p('छठा'),
  ],
)
```

यह उदाहरण तीन-कॉलम वाला लेआउट बनाता है।

```text
┌───────────┬───────────┬───────────┐
│ पहला      │ दूसरा     │ तीसरा     │
├───────────┼───────────┼───────────┤
│ चौथा      │ पाँचवाँ   │ छठा       │
└───────────┴───────────┴───────────┘
```

### Stack और Positioned

```dart
Block.stack(
  contents: [
    .image('/assets/product.png', width: 300),
    .positioned(
      top: 10,
      right: 10,
      content: .strong('नया'),
    ),
  ],
)
```

`Stack`, उप-घटकों को एक ही CSS Grid क्षेत्र में रखता है। `Positioned` दिए गए घटक की CSS पोजीशनिंग विशेषताओं को बदलता है।

जब इन दोनों घटकों का एक साथ उपयोग किया जाता है, तो छवियों के ऊपर लेबल, बटन या विवरण रखे जा सकते हैं।

### content और contents के बीच अंतर

Tutisella! के भीतर ये दोनों पैरामीटर अलग-अलग डेटा प्रकारों को दर्शाते हैं।

```dart
Block.center(
  content: .p('एकल घटक'),
)
```

```dart
Block.column(
  contents: [
    .p('पहला घटक'),
    .p('दूसरा घटक'),
  ],
)
```

`content` एकल Block स्वीकार करता है, जबकि `contents` एक `List<Block>` स्वीकार करता है।

[सोर्स कोड देखें | Layout](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/layout.dart)

## 5. बटन

बटन घटक `Button` क्लास में परिभाषित हैं।

| Block | विवरण |
|---|---|
| `.button()` | सामान्य उद्देश्य वाला, अनुकूलन योग्य बटन बनाता है। |
| `.normal()` | एक मानक बटन बनाता है। |
| `.submit()` | फ़ॉर्म सबमिट करने की प्रक्रिया शुरू करता है। |
| `.reset()` | फ़ॉर्म तत्वों को उनके प्रारंभिक मानों पर रीसेट करता है। |

```dart
Block.button(
  text: 'सहेजें',
  onClick: (details) {
    showSuccessToast('सहेजा गया।');
  },
)
```

आप बटन के भीतर अन्य घटकों का भी उपयोग कर सकते हैं।

```dart
Block.button(
  contents: [
    .row(
      gap: .px(8),
      contents: [
        .icon(Icons.user, size: 20),
        .span('मेरी प्रोफ़ाइल'),
      ],
    ),
  ],
  onClick: (_) {
    Navigator.goPage('/profile');
  },
)
```

`.button()` विधि का डिफ़ॉल्ट HTML प्रकार `button` निर्धारित किया गया है। इसलिए किसी फ़ॉर्म के भीतर रखने पर यह स्वतः फ़ॉर्म सबमिट नहीं करता।

[सोर्स कोड देखें | Button](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/button.dart)

## 6. इनपुट घटक

इनपुट घटकों का उपयोग उपयोगकर्ता से विभिन्न प्रकार का डेटा प्राप्त करने के लिए किया जाता है।

| Block | उपयोग का उद्देश्य |
|---|---|
| `.input()` | HTML इनपुट प्रकार को सीधे निर्धारित करना |
| `.inputText()` | एकल-पंक्ति टेक्स्ट |
| `.password()` | पासवर्ड इनपुट |
| `.email()` | ईमेल पता |
| `.number()` | संख्यात्मक मान |
| `.checkbox()` | चेक करने योग्य चयन |
| `.radio()` | एक समूह में से एकल चयन |
| `.range()` | स्लाइडर के माध्यम से संख्यात्मक चयन |
| `.file()` | फ़ाइल चयन |
| `.date()` | दिनांक चयन |
| `.color()` | रंग चयन |
| `.hidden()` | अदृश्य फ़ॉर्म फ़ील्ड |
| `.textarea()` | बहु-पंक्ति टेक्स्ट |
| `.select()` | चयन सूची |
| `.option()` | चयन सूची में विकल्प |
| `.optionGroup()` | विकल्पों का समूहन |

### टेक्स्ट इनपुट

```dart
Block.inputText(
  id: 'username',
  name: 'username',
  placeholder: 'आपका उपयोगकर्ता नाम',
  maxLength: 32,
  isRequired: true,
  onInput: (details) {
    print(details.value);
  },
)
```

आप बाद में ID के माध्यम से भी उपयोगकर्ता द्वारा दर्ज किया गया मान पढ़ सकते हैं।

```dart
final username = State('username').getValue();
```

### चयन सूची

```dart
Block.select(
  id: 'language',
  contents: [
    .option('Türkçe', value: 'tr'),
    .option('English', value: 'en'),
    .option('Deutsch', value: 'de'),
  ],
  onChange: (details) {
    print(details.value);
  },
)
```

### चेकबॉक्स

```dart
Block.checkbox(
  id: 'agreement',
  checked: false,
  onChange: (details) {
    print(details.checked);
  },
)
```

टेक्स्ट फ़ील्ड के मान `details.value` के माध्यम से, और चेक करने योग्य तत्वों की स्थिति `details.checked` के माध्यम से पढ़ी जा सकती है।

इनपुट घटकों द्वारा ब्राउज़र पक्ष पर किए जाने वाले सत्यापन उपयोगकर्ता अनुभव को बेहतर बनाते हैं। सर्वर पर भेजे गए डेटा को सर्वर पक्ष पर भी सत्यापित किया जाना चाहिए।

[सोर्स कोड देखें | Input](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/input.dart)

## 7. फ़ॉर्म घटक

फ़ॉर्म का उपयोग परस्पर संबंधित उपयोगकर्ता इनपुट को एक तार्किक इकाई के रूप में संयोजित करने के लिए किया जाता है।

| Block | HTML समतुल्य | विवरण |
|---|---|---|
| `.form()` | `form` | फ़ॉर्म बनाता है। |
| `.fieldset()` | `fieldset` | संबंधित फ़ील्ड को समूहित करता है। |
| `.legend()` | `legend` | फ़ील्ड समूह में शीर्षक जोड़ता है। |
| `.formLabel()` | `label` | इनपुट तत्व से वर्णनात्मक लेबल जोड़ता है। |
| `.output()` | `output` | किसी क्रिया का परिणाम दिखाता है। |

आइए एक सरल पुस्तक खोज फ़ॉर्म बनाएँ।

```dart
Block.form(
  onSubmit: (details) {
    details.preventDefault();

    final name = State('book-name').getValue();

    if (name == null || name.trim().isEmpty) {
      showWarningToast('कृपया एक पुस्तक का नाम दर्ज करें।');
      return;
    }

    State('result').setText('खोजी गई पुस्तक: $name');
  },
  contents: [
    .column(
      gap: .px(12),
      contents: [
        .formLabel(
          'पुस्तक का नाम',
          forId: 'book-name',
        ),
        .inputText(
          id: 'book-name',
          isRequired: true,
        ),
        .submit('खोजें'),
        .p('', id: 'result'),
      ],
    ),
  ],
)
```

`details.preventDefault()` ब्राउज़र के डिफ़ॉल्ट फ़ॉर्म सबमिट व्यवहार को रोकता है। इस प्रकार हम फ़ॉर्म डेटा को Dart के माध्यम से संसाधित कर सकते हैं।

`formLabel` में `forId` पैरामीटर लेबल और संबंधित इनपुट फ़ील्ड के बीच एक सिमेंटिक संबंध स्थापित करता है। यह संबंध कीबोर्ड और स्क्रीन रीडर का उपयोग करने वाले आगंतुकों के लिए महत्वपूर्ण है।

[सोर्स कोड देखें | Form](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/form.dart)

## 8. मीडिया घटक

Tutisella! छवियों, ऑडियो, वीडियो और वेक्टर चित्रों को `Media` क्लास के माध्यम से प्रबंधित करता है।

| Block | उपयोग का उद्देश्य |
|---|---|
| `.icon()` | तैयार वेक्टर आइकन |
| `.image()` | छवि |
| `.video()` | वीडियो प्लेयर |
| `.audio()` | ऑडियो प्लेयर |
| `.source()` | वैकल्पिक मीडिया स्रोत |
| `.track()` | उपशीर्षक और टेक्स्ट ट्रैक |
| `.picture()` | विभिन्न स्थितियों के लिए उपयुक्त छवि स्रोत |
| `.iframe()` | बाहरी HTML दस्तावेज़ |
| `.canvas()` | प्रोग्रामेटिक ड्राइंग क्षेत्र |
| `.svg()` | वेक्टर ग्राफ़िक |
| `.svgPath()` | SVG ड्राइंग पथ |

### छवि का उपयोग

```dart
Block.image(
  Assets.get('images/book.png'),
  alt: 'पुस्तक का फ्रंट कवर',
  width: 240,
  lazy: true,
  decoration: Decoration(
    borderRadius: .px(12),
  ),
)
```

`alt` पैरामीटर छवि का टेक्स्ट विकल्प प्रदान करता है। `lazy` गुण ब्राउज़र को छवि के लोड होने को विलंबित करने की अनुमति देता है।

### आइकन का उपयोग

```dart
Block.icon(
  Icons.user,
  size: 32,
  color: Colors.turquoise,
  label: 'उपयोगकर्ता प्रोफ़ाइल',
)
```

Tutisella! के तैयार आइकन SVG घटकों के रूप में बनाए जाते हैं। आप `IconWeight` के माध्यम से समर्थित विभिन्न आइकन वेट चुन सकते हैं।

### वीडियो का उपयोग

```dart
Block.video(
  controls: true,
  contents: [
    .source(
      Assets.get('videos/example.mp4'),
      type: 'video/mp4',
    ),
    .track(
      Assets.get('videos/subtitles.vtt'),
      lang: 'hi',
      label: 'हिन्दी',
    ),
  ],
)
```

- [Media सोर्स कोड](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/media.dart)
- [आइकन प्रणाली](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/icons/icon.dart)
- [तैयार आइकनों की सूची](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/icons/icons.dart)

## 9. सूची घटक

HTML के भीतर क्रमांकित, अक्रमांकित और वर्णनात्मक सूचियाँ बनाने के लिए अलग-अलग तत्व होते हैं। Tutisella! इन तत्वों को `ListView` क्लास के माध्यम से प्रदान करता है।

| Block | HTML समतुल्य |
|---|---|
| `.ordered()` | `ol` |
| `.unordered()` | `ul` |
| `.item()` | `li` |
| `.description()` | `dl` |
| `.term()` | `dt` |
| `.definition()` | `dd` |

### क्रमांकित सूची

```dart
Block.ordered(
  contents: [
    .item(text: 'Dart SDK इंस्टॉलेशन पूरा करें।'),
    .item(text: 'एक नया प्रोजेक्ट बनाएँ।'),
    .item(text: 'Tutisella पैकेज जोड़ें।'),
  ],
)
```

### डायनामिक सूची

आप Dart की कलेक्शन निर्माण सुविधाओं का उपयोग करके डेटा सूची को सीधे इंटरफ़ेस में बदल सकते हैं।

```dart
final languages = [
  'Dart',
  'Java',
  'Kotlin',
  'Python',
];

final list = Block.unordered(
  contents: [
    for (final language in languages)
      .item(text: language),
  ],
);
```

### वर्णनात्मक सूची

```dart
Block.description(
  contents: [
    .term('Page'),
    .definition('एक वेब पृष्ठ को दर्शाता है।'),
    .term('Block'),
    .definition('एक इंटरफ़ेस घटक को दर्शाता है।'),
  ],
)
```

[सोर्स कोड देखें | ListView](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/list_view.dart)

## 10. टेबल घटक

टेबल का उपयोग पंक्ति और स्तंभ संबंध वाले डेटा को प्रदर्शित करने के लिए किया जाता है।

| Block | HTML समतुल्य | कार्य |
|---|---|---|
| `.table()` | `table` | टेबल बनाता है। |
| `.tableHead()` | `thead` | हेडर अनुभाग बनाता है। |
| `.tableBody()` | `tbody` | डेटा अनुभाग बनाता है। |
| `.tableFoot()` | `tfoot` | फुटर अनुभाग बनाता है। |
| `.tableRow()` | `tr` | पंक्ति बनाता है। |
| `.tableCell()` | `td` | डेटा सेल बनाता है। |
| `.tableHeader()` | `th` | हेडर सेल बनाता है। |

```dart
Block.table(
  caption: 'पुस्तक सूची',
  headers: [
    .tableRow(
      contents: [
        .tableHeader(text: 'पुस्तक', scope: 'col'),
        .tableHeader(text: 'लेखक', scope: 'col'),
      ],
    ),
  ],
  rows: [
    .tableRow(
      contents: [
        .tableCell(text: 'Çalıkuşu'),
        .tableCell(text: 'Reşat Nuri Güntekin'),
      ],
    ),
    .tableRow(
      contents: [
        .tableCell(text: 'İnce Memed'),
        .tableCell(text: 'Yaşar Kemal'),
      ],
    ),
  ],
)
```

बनाया गया टेबल निम्नलिखित डेटा प्रदर्शित करता है।

| पुस्तक | लेखक |
|---|---|
| Çalıkuşu | Reşat Nuri Güntekin |
| İnce Memed | Yaşar Kemal |

`Block.table()` विधि `headers`, `rows` और `footer` पैरामीटर का उपयोग करके संबंधित HTML अनुभागों को स्वचालित रूप से बनाती है।

सेलों को मर्ज करने के लिए आप `colSpan` और `rowSpan` गुणों का उपयोग कर सकते हैं।

[सोर्स कोड देखें | Table](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/table.dart)

## 11. नेविगेशन घटक

नेविगेशन घटकों का उपयोग उपयोगकर्ताओं के लिए विभिन्न पृष्ठों तक पहुँचने और फ़ाइलें डाउनलोड करने के लिए किया जाता है।

| Block | विवरण |
|---|---|
| `.link()` | एक लिंक बनाता है। |
| `.nav()` | नेविगेशन लिंक को समूहित करता है। |
| `.download()` | फ़ाइल डाउनलोड लिंक बनाता है। |

```dart
Block.nav(
  label: 'मुख्य मेनू',
  contents: [
    .row(
      gap: .px(16),
      contents: [
        .link('/', text: 'मुखपृष्ठ'),
        .link('/books', text: 'पुस्तकें'),
        .link('/about', text: 'हमारे बारे में'),
      ],
    ),
  ],
)
```

`Block.link()` एक वास्तविक HTML `a` तत्व बनाता है। उपयुक्त लिंक को Tutisella! की क्लाइंट-साइड नेविगेशन प्रणाली द्वारा प्रबंधित किया जा सकता है।

जब आप ब्राउज़र के मानक रीडायरेक्ट व्यवहार का उपयोग करना चाहते हैं, तो आप `native` पैरामीटर को सक्षम कर सकते हैं।

```dart
Block.link(
  'https://dart.dev',
  text: 'Dart दस्तावेज़',
  target: '_blank',
  native: true,
)
```

फ़ाइल डाउनलोड लिंक बनाने के लिए:

```dart
Block.download(
  Assets.get('documents/guide.pdf'),
  text: 'गाइड डाउनलोड करें',
  fileName: 'guide.pdf',
)
```

[सोर्स कोड देखें | Navigation](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/navigation.dart)

## 12. Markdown घटक

Tutisella! Markdown फ़ॉर्मेट वाले टेक्स्ट को सीधे Block ट्री में बदल सकता है।

```dart
Block.markdown('''
# Tutisella!

यह एक **Markdown** उदाहरण है।

- पहला आइटम
- दूसरा आइटम
- तीसरा आइटम
''')
```

Markdown सामग्री को संसाधित करते समय निम्नलिखित चरण निष्पादित किए जाते हैं।

1. टेक्स्ट को Markdown पार्सर द्वारा पढ़ा जाता है।
2. शीर्षक, पैराग्राफ, सूचियाँ और अन्य सामग्री को पार्स किया जाता है।
3. समर्थित तत्वों को Block ऑब्जेक्ट्स में बदला जाता है।
4. लिंक और छवि पतों की जाँच की जाती है।
5. भाषा जानकारी वाले कोड ब्लॉक पर सिंटैक्स हाइलाइटिंग लागू की जाती है।

Markdown समर्थन GitHub Flavored Markdown एक्सटेंशन का उपयोग करता है। Tutisella! पार्स किए गए तत्वों को अपने समर्थित टैग तक सीमित रखता है।

आप `Assets.readFile()` से भी कोई Markdown फ़ाइल पढ़ सकते हैं।

```dart
final content = await Assets.readFile(
  'docs/introduction.md',
);
```

इसके बाद आप प्राप्त टेक्स्ट को इंटरफ़ेस में पास कर सकते हैं।

```dart
Block.markdown(content)
```

चूँकि फ़ाइल पढ़ने की प्रक्रिया एसिंक्रोनस है, इसलिए आपको इसे सीधे सिंक्रोनस रूप से चलने वाले `Page.builder` के भीतर निष्पादित नहीं करना चाहिए।

[सोर्स कोड देखें | Markdown प्रणाली](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/block.dart#L221-L327)

## 13. एनिमेटेड घटक

Tutisella! स्टेट परिवर्तनों के दौरान घटकों के विज़ुअल गुणों के बीच ट्रांज़िशन बनाने के लिए एनिमेटेड Block विधियाँ प्रदान करता है।

| Block | नियंत्रित गुण |
|---|---|
| `.animatedOpacity()` | अपारदर्शिता (Opacity) |
| `.animatedScale()` | स्केल |
| `.animatedRotation()` | घूर्णन (Rotation) |
| `.animatedSlide()` | क्षैतिज और लंबवत गति |
| `.animatedPadding()` | आंतरिक पैडिंग |
| `.animatedContainer()` | एकाधिक विज़ुअल गुण |
| `.animatedPositioned()` | स्थिति और आकार |
| `.animatedAlign()` | संरेखण |
| `.animatedSwitcher()` | सामग्री परिवर्तन |
| `.animatedSize()` | सामग्री के आधार पर आकार परिवर्तन |
| `.animatedCrossFade()` | दो घटकों के बीच अपारदर्शिता ट्रांज़िशन |

आइए एक सरल अपारदर्शिता एनिमेशन बनाएँ।

```dart
bool visible = true;

Block animationExample() {
  return .column(
    gap: .px(12),
    contents: [
      .animatedOpacity(
        opacity: visible ? 1.0 : 0.0,
        content: .h2('नमस्ते दुनिया!'),
      ),
      .button(
        text: 'दृश्यता बदलें',
        onClick: (_) {
          visible = !visible;
          setState();
        },
      ),
    ],
  );
}
```

जब `visible` वेरिएबल अपडेट होता है, तो `setState()` इंटरफ़ेस का पुनः मूल्यांकन करता है। जिस घटक का अपारदर्शिता मान बदलता है, वह परिभाषित ट्रांज़िशन गुणों के अनुसार एनिमेशन चलाता है।

एनिमेशन की अवधि और ट्रांज़िशन व्यवहार को `Motion` क्लास के माध्यम से कॉन्फ़िगर किया जा सकता है।

- [AnimatedBlocks सोर्स कोड](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/animated_blocks.dart)
- [Motion सोर्स कोड](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/motion.dart)

## 14. गेम सतह (Game Surface)

Tutisella! द्वि-आयामी गेम और रीयल-टाइम ड्राइंग बनाने के लिए एक विशेष गेम सतह प्रदान करता है।

```dart
Block.gameSurface(
  id: 'game',
  width: 800,
  height: 600,
)
```

यह घटक विशेष विशेषताओं वाला एक HTML Canvas तत्व बनाता है जिसे गेम इंजन पहचान सकता है।

गेम लूप `startGame()` फ़ंक्शन से शुरू किया जाता है।

```dart
startGame(
  'game',
  update: (game, delta) {
    // गेम की स्थिति अपडेट करें।
  },
  draw: (game) {
    game.canvas.clear('#171717');

    game.canvas.circle(
      400,
      300,
      40,
      color: '#40E0D0',
    );
  },
);
```

`update` फ़ंक्शन गेम लॉजिक को प्रबंधित करता है, और `draw` फ़ंक्शन ड्राइंग संचालन को। आप इस फ़ंक्शन को गेम सतह बनने के बाद, उदाहरण के लिए `pageStarted` के भीतर कॉल कर सकते हैं।

[सोर्स कोड देखें | GameSurface](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_surface.dart)

## 15. एक Block HTML में कैसे बदलता है?

Tutisella! की इंटरफ़ेस निर्माण प्रणाली के केंद्र में `toHTML()` विधि है।

```dart
final block = Block.p(
  'Dart & HTML',
  id: 'example',
);

print(block.toHTML());
```

उत्पन्न आउटपुट इस प्रकार है।

```html
<p id="example" data-tutisella-id="0">Dart &amp; HTML</p>
```

यहाँ ध्यान देने योग्य कुछ महत्वपूर्ण प्रक्रियाएँ हैं।

### पहचान (ID) निर्माण

जब किसी घटक को ID नहीं दी जाती है, तो Tutisella! ट्री के भीतर घटक की स्थिति का उपयोग करके एक स्वचालित पहचान बनाता है।

```dart
Block.column(
  contents: [
    .h1('शीर्षक'),
    .p('विवरण'),
    .button(text: 'सहेजें'),
  ],
)
```

यदि हम मान लें कि यह संरचना पहला शीर्ष-स्तरीय घटक है, तो स्वचालित पहचान निम्नलिखित तरीके से बनती है।

```text
tutisella-auto-0
├── tutisella-auto-0-0
├── tutisella-auto-0-1
└── tutisella-auto-0-2
```

`data-tutisella-id` विशेषता ट्री के भीतर घटक की स्थिति को दर्शाती है। फ़्रेमवर्क ईवेंट श्रोताओं को संबंधित HTML तत्वों से मैप करते समय इस जानकारी का उपयोग करता है।

घटकों का क्रम बदलने पर स्वचालित पहचान बदल सकती है। जिन घटकों को आप `State` से प्रबंधित करेंगे, उन्हें आपको स्वयं एक अद्वितीय और स्थिर ID देनी चाहिए।

### टेक्स्ट का प्रसंस्करण

जब HTML में विशेष अर्थ रखने वाले वर्णों का उपयोग टेक्स्ट सामग्री में किया जाता है, तो उन्हें उपयुक्त HTML वर्ण समतुल्यों में बदल दिया जाता है।

उदाहरण के लिए:

```dart
Block.p('<strong>नमस्ते</strong>')
```

यह उपयोग उपयोगकर्ता को HTML टैग को टेक्स्ट के रूप में दिखाता है। मोटा (bold) टेक्स्ट बनाने के लिए आपको संबंधित घटक का उपयोग करना चाहिए।

```dart
Block.strong('नमस्ते')
```

Tutisella! आवश्यक होने पर लाइन ब्रेक, टैब या लगातार रिक्त स्थान वाले टेक्स्ट के लिए `white-space: pre-wrap` स्टाइल को स्वचालित रूप से जोड़ता है।

### उप-घटकों का निर्माण

यदि किसी Block के भीतर अन्य Block ऑब्जेक्ट्स हैं, तो उनमें से प्रत्येक की `toHTML()` विधि को कॉल किया जाता है।

सोर्स कोड में यह प्रक्रिया निम्नलिखित तरीके से की जाती है।

```dart
String content = "";

for (int i = 0; i < (contents?.length ?? 0); i++) {
  content += contents![i].toHTML(path: "$path-$i");
}
```

यह प्रक्रिया तब तक जारी रहती है जब तक सभी उप-घटक नहीं बन जाते।

यदि `img`, `input`, `br` और `source` जैसे सामग्री स्वीकार न करने वाले HTML तत्वों को टेक्स्ट या उप-घटक दिए जाते हैं, तो फ़्रेमवर्क एक चेतावनी उत्पन्न करता है और संबंधित सामग्री को छोड़ देता है।

[सोर्स कोड देखें | Block.toHTML()](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/block.dart#L66-L185)

## 16. Block ऑब्जेक्ट्स को कॉपी करना और बदलना

Block क्लास मौजूदा घटकों से नए घटक बनाने और घटकों के डेटा को विभिन्न रूपों में दर्शाने के लिए कई विधियाँ प्रदान करता है।

### copyWith()

यह मौजूदा Block ऑब्जेक्ट के कुछ विशिष्ट गुणों को बदलकर एक नया Block बनाता है।

```dart
final original = Block.p(
  'पहला टेक्स्ट',
  decoration: Decoration(
    color: Colors.white,
    fontSize: .px(16),
  ),
);

final modified = original.copyWith(
  text: 'दूसरा टेक्स्ट',
);
```

`original` ऑब्जेक्ट का टेक्स्ट नहीं बदलता है। `modified` ऑब्जेक्ट समान विज़ुअल गुणों को बनाए रखते हुए नए टेक्स्ट का उपयोग करता है।

### toMap()

यह Block ऑब्जेक्ट के समर्थित गुणों को `Map<String, dynamic>` संरचना में बदलता है।

```dart
final block = Block.h1(
  'नमस्ते',
  id: 'title',
);

final map = block.toMap();
```

प्राप्त डेटा:

```json
{
  "tag": "h1",
  "id": "title",
  "text": "नमस्ते"
}
```

### toJson()

`toMap()` द्वारा उत्पन्न डेटा को JSON फ़ॉर्मेट में एक String में बदलता है।

```dart
final json = block.toJson();
```

ईवेंट फ़ंक्शन जैसे निष्पादन योग्य Dart कोड इस रूपांतरण में शामिल नहीं होते हैं। इसलिए JSON आउटपुट किसी घटक के सभी रनटाइम व्यवहारों को सहेजता नहीं है।

## 17. Blocks और स्टेट प्रबंधन के बीच संबंध

जब आप एक Block बनाते हैं, तो आप यह परिभाषित करते हैं कि इंटरफ़ेस कैसा दिखना चाहिए। ब्राउज़र में प्रदर्शित होने वाला घटक उस परिभाषा के परिणामस्वरूप बनाया गया DOM तत्व होता है।

Tutisella! इन दोनों संरचनाओं के बीच संबंध को रिएक्टिव स्टेट प्रबंधन के माध्यम से बनाए रखता है।

उदाहरण के लिए, आइए एक पुन: प्रयोज्य पुस्तक कार्ड बनाएँ।

```dart
Block bookCard(
  String id,
  String title,
  String author,
) {
  return Block(
    tag: 'article',
    id: 'book-$id',
    decoration: Decoration(
      padding: .px(16),
    ),
    contents: [
      .h2(title),
      .p(
        'लेखक अभी तक प्रदर्शित नहीं हुआ है।',
        id: 'author-$id',
      ),
      .button(
        text: 'लेखक दिखाएँ',
        onClick: (_) {
          State('author-$id').setText(author);
        },
      ),
    ],
  );
}
```

आइए इस घटक का उपयोग पृष्ठ के भीतर करें।

```dart
Page(
  path: '/',
  builder: (_) => [
    .h1('मेरा पुस्तकालय'),

    bookCard(
      '42',
      'Çalıkuşu',
      'Reşat Nuri Güntekin',
    ),

    bookCard(
      '57',
      'İnce Memed',
      'Yaşar Kemal',
    ),
  ],
)
```

हालाँकि प्रत्येक पुस्तक कार्ड एक ही फ़ंक्शन द्वारा बनाया गया है, लेकिन उनकी पहचान अलग-अलग है। जब उपयोगकर्ता पहले कार्ड के बटन पर क्लिक करता है, तो केवल `author-42` पहचान वाले घटक का टेक्स्ट अपडेट होता है।

सामान्य कार्यप्रवाह इस प्रकार है।

```text
Block परिभाषाएँ
       │
       ▼
HTML निर्माण
       │
       ▼
ब्राउज़र DOM ट्री
       │
       ▼
ईवेंट श्रोताओं का बंधन
       │
       ▼
उपयोगकर्ता सहभागिता
       │
       ├── setState()
       │     └── पृष्ठ ट्री का पुनः मूल्यांकन करें
       │
       └── State(id)
             └── संबंधित घटक को अपडेट करें
                      │
                      ▼
                DOM अपडेट
```

जब `setState()` को कॉल किया जाता है, तो पृष्ठ के Block ट्री का पुनः मूल्यांकन किया जाता है और मौजूदा DOM के साथ तुलना की जाती है। दूसरी ओर, `State(id)` के माध्यम से किए गए परिवर्तनों में संबंधित घटक और आवश्यक होने पर उसके उप-घटकों पर कार्रवाई की जाती है।

यह अंतर विशेष रूप से बड़ी संख्या में घटकों वाले पृष्ठों में यह तय करते समय महत्वपूर्ण होता है कि किस स्टेट प्रबंधन विधि का उपयोग करना है।

आप निम्नलिखित फ़ाइलों से संबंधित प्रणालियों के सोर्स कोड देख सकते हैं।

- [रिएक्टिव इंटरफ़ेस और DOM अपडेट प्रणाली](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart)
- [Block पर किए जाने वाले स्टेट संचालन](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/state_operations.dart)
- [इनपुट फ़ील्ड का स्टेट प्रबंधन](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/input_state.dart)
