# फ़ॉर्म, तालिका और सूची

अधिकांश वेब ऐप्लिकेशन उपयोगकर्ता से डेटा लेने, उस डेटा को व्यवस्थित रूप में दिखाने और मदों के रूप में सूचीबद्ध करने पर आधारित होते हैं। इसके लिए Tutisella! सीधे HTML संरचना के अनुरूप `Form`, `Table` और `ListView` ब्लॉक प्रदान करता है।

| क्लास | शॉर्टकट | किस लिए उपयोग होता है? |
|---|---|---|
| `Form` | `.form`, `.fieldset`, `.legend`, `.formLabel`, `.output` | उपयोगकर्ता से डेटा एकत्र करना, समूहीकरण और सत्यापन। |
| `Table` | `.table`, `.tableRow`, `.tableHeader`, `.tableCell` | पंक्तियों और स्तंभों से बनी डेटा तालिकाएँ। |
| `ListView` | `.unordered`, `.ordered`, `.item`, `.description` | अक्रमित, क्रमित और विवरण सूचियाँ। |

## 1. फ़ॉर्म

फ़ॉर्म बनाने के लिए `Block.form(...)` या `.form(...)` का उपयोग किया जाता है। इसके अंदर इनपुट फ़ील्ड, लेबल और सबमिट बटन रखे जाते हैं।

### फ़ॉर्म घटक

| ब्लॉक | विवरण |
|---|---|
| `.form(...)` | फ़ॉर्म कंटेनर (`method` डिफ़ॉल्ट रूप से `'post'`)। |
| `.fieldset(...)` | संबंधित फ़ील्ड को समूहीकृत करता है, `disabled` से एक साथ बंद किया जा सकता है। |
| `.legend(...)` | `fieldset` समूह को शीर्षक देता है। |
| `.formLabel(...)` | `forId` के साथ किसी इनपुट फ़ील्ड से लेबल जोड़ता है। |
| `.output(...)` | गणना या प्रक्रिया का परिणाम दिखाता है। |
| `.submit(...)` | फ़ॉर्म भेजने वाला बटन (`type="submit"`)। |
| `.reset(...)` | फ़ॉर्म रीसेट करने वाला बटन (`type="reset"`)। |

### व्यावहारिक उदाहरण: पंजीकरण फ़ॉर्म

ब्राउज़र में पेज को फिर से लोड होने से रोकने के लिए `onSubmit` के अंदर `details.preventDefault()` कॉल किया जाता है। मान `State('id').getValue()` से पढ़े जाते हैं या `Client.send()` से सर्वर पर भेजे जाते हैं।

```dart
.form(
  onSubmit: (details) async {
    details.preventDefault();
    final name = State('full-name').getValue() ?? '';
    final email = State('user-email').getValue() ?? '';
    final role = State('user-role').getValue() ?? 'member';
    final accepted = State('terms').getChecked() ?? false;
    if (name.trim().isEmpty) {
      showWarningToast('पूरा नाम खाली नहीं छोड़ा जा सकता।');
      State('full-name').focus();
      return;
    }
    if (!accepted) {
      showWarningToast('आपको शर्तें स्वीकार करनी होंगी।');
      return;
    }
    final result = await Client.send('/api/register', {
      'name': name.trim(),
      'email': email.trim(),
      'role': role,
    });
    if (result != null && result['ok'] == true) {
      showSuccessToast('पंजीकरण पूरा हुआ।');
    } else {
      showErrorToast('पंजीकरण के दौरान त्रुटि हुई।');
    }
  },
  contents: [
    .fieldset(
      contents: [
        .legend('खाता जानकारी'),
        .column(
          gap: .px(12),
          contents: [
            .formLabel('पूरा नाम', forId: 'full-name'),
            .inputText(
              id: 'full-name',
              name: 'name',
              placeholder: 'आपका नाम और उपनाम',
              isRequired: true,
            ),
            .formLabel('ईमेल', forId: 'user-email'),
            .email(
              id: 'user-email',
              name: 'email',
              placeholder: 'example@site.com',
              isRequired: true,
            ),
            .formLabel('भूमिका', forId: 'user-role'),
            .select(
              id: 'user-role',
              name: 'role',
              contents: [
                .option('सदस्य', value: 'member', selected: true),
                .option('लेखक', value: 'author'),
                .option('प्रशासक', value: 'admin'),
              ],
            ),
            .row(
              gap: .px(8),
              crossAlignment: .center,
              contents: [
                .checkbox(id: 'terms', name: 'terms', isRequired: true),
                .formLabel('मैं उपयोग की शर्तों को स्वीकार करता हूँ', forId: 'terms'),
              ],
            ),
            .row(
              gap: .px(8),
              contents: [
                .submit('पंजीकरण करें'),
                .reset('साफ़ करें'),
              ],
            ),
          ],
        ),
      ],
    ),
  ],
)
```

### चयन सूची समूहीकरण (.optionGroup)

लंबी `.select(...)` सूचियों को विषयों के अनुसार बाँटने के लिए आप `.optionGroup` का उपयोग कर सकते हैं।

```dart
.select(
  id: 'city',
  contents: [
    .optionGroup(
      label: 'मारमरा',
      contents: [
        .option('इस्तांबुल', value: '34'),
        .option('बर्सा', value: '16'),
      ],
    ),
    .optionGroup(
      label: 'मध्य अनातोलिया',
      contents: [
        .option('अंकारा', value: '06'),
        .option('कोन्या', value: '42'),
      ],
    ),
  ],
)
```

### त्वरित गणना और .output()

```dart
.row(
  gap: .px(8),
  crossAlignment: .center,
  contents: [
    .number(
      id: 'price',
      value: 100,
      min: 0,
      onInput: (details) {
        final raw = num.tryParse(details.value) ?? 0;
        State('total-out').setText('कर सहित: ${(raw * 1.2).toStringAsFixed(2)} रुपये');
      },
    ),
    .output(
      id: 'total-out',
      forId: 'price',
      value: 'कर सहित: 120.00 रुपये',
    ),
  ],
)
```

## 2. तालिकाएँ

तालिकाएँ `Table.create` (`.table`) के माध्यम से बनाई जाती हैं। आप `headers`, `rows`, `footer` और `caption` पैरामीटर एक ही स्थान पर दे सकते हैं।

### तालिका घटक

| ब्लॉक | HTML समतुल्य | विवरण |
|---|---|---|
| `.table(...)` | `table` | `rows` अनिवार्य है। `headers`, `footer`, `caption` वैकल्पिक हैं। |
| `.tableRow(...)` | `tr` | एक तालिका पंक्ति। `onClick` का समर्थन करता है। |
| `.tableHeader(...)` | `th` | शीर्षक सेल (`scope`, `colSpan`, `rowSpan`)। |
| `.tableCell(...)` | `td` | डेटा सेल (`colSpan`, `rowSpan`, `onClick`)। |
| `.tableHead(...)` | `thead` | जब आप स्वयं `thead` से लपेटना चाहते हैं। |
| `.tableBody(...)` | `tbody` | जब आप स्वयं `tbody` से लपेटना चाहते हैं। |
| `.tableFoot(...)` | `tfoot` | जब आप स्वयं `tfoot` से लपेटना चाहते हैं। |

### व्यावहारिक उदाहरण: उत्पाद तालिका

```dart
.table(
  caption: 'मासिक बिक्री सारांश',
  headers: [
    .tableRow(
      contents: [
        .tableHeader('उत्पाद', scope: 'col'),
        .tableHeader('मात्रा', scope: 'col'),
        .tableHeader('राशि', scope: 'col'),
      ],
    ),
  ],
  rows: [
    .tableRow(
      onClick: (details) => showInfoToast('नोटबुक पंक्ति चुनी गई।'),
      contents: [
        .tableCell(text: 'नोटबुक'),
        .tableCell(text: '12'),
        .tableCell(text: '600 रुपये'),
      ],
    ),
    .tableRow(
      contents: [
        .tableCell(text: 'पेन'),
        .tableCell(text: '30'),
        .tableCell(text: '450 रुपये'),
      ],
    ),
  ],
  footer: [
    .tableRow(
      contents: [
        .tableHeader('कुल', scope: 'row', colSpan: 2),
        .tableCell(text: '1050 रुपये'),
      ],
    ),
  ],
)
```

`.tableCell` के अंदर आप केवल `text` ही नहीं, बल्कि `contents` पैरामीटर के साथ बटन, आइकन या अन्य ब्लॉक भी रख सकते हैं।

```dart
.tableCell(
  contents: [
    .button(
      text: 'संपादित करें',
      onClick: (details) {
        details.stopPropagation();
        print('संपादित करें पर क्लिक किया गया।');
      },
    ),
  ],
)
```

यदि पंक्ति पर भी `onClick` है, तो सेल के अंदर का बटन पंक्ति के क्लिक को ट्रिगर न करे इसके लिए `details.stopPropagation()` कॉल करें।

## 3. सूचियाँ (ListView)

Tutisella! तीन प्रकार की सूचियाँ प्रदान करता है: अक्रमित (`ul`), क्रमित (`ol`) और परिभाषा सूची (`dl`)।

### अक्रमित सूची (.unordered)

```dart
.unordered(
  contents: [
    .item(text: 'Dart SDK'),
    .item(text: 'Tutisella पैकेज'),
    .item(
      contents: [
        .link('/docs/quick-started', text: 'त्वरित शुरुआत'),
      ],
    ),
  ],
)
```

### क्रमित सूची (.ordered)

`start` प्रारंभिक संख्या, `type` क्रमांकन प्रारूप (`'1'`, `'a'`, `'A'`, `'i'`, `'I'`), और `reversed` उल्टा क्रम निर्धारित करता है।

```dart
.ordered(
  start: 1,
  type: '1',
  contents: [
    .item(text: 'प्रोजेक्ट बनाएं'),
    .item(text: 'app.dart के अंदर पेज जोड़ें'),
    .item(text: 'सर्वर शुरू करें'),
  ],
)
```

### क्लिक करने योग्य सूची आइटम

प्रत्येक `.item(...)` अपनी स्वयं की `onClick` घटना ले सकता है।

```dart
String selectedItem = 'अभी तक नहीं चुना गया';

.column(
  gap: .px(8),
  contents: [
    .p('चयन: $selectedItem'),
    .unordered(
      contents: [
        for (final name in ['सेब', 'नाशपाती', 'केला'])
          .item(
            id: 'fruit-$name',
            text: name,
            decoration: Decoration(cursor: .pointer),
            onClick: (details) {
              selectedItem = name;
              setState();
            },
          ),
      ],
    ),
  ],
)
```

### विवरण सूची (.description)

पद और विवरण के जोड़े दिखाने के लिए `.description`, `.term` और `.definition` का उपयोग किया जाता है।

```dart
.description(
  contents: [
    .term('Page'),
    .definition('ऐप्लिकेशन में एक एकल पते और उसकी सामग्री का प्रतिनिधित्व करता है।'),
    .term('Block'),
    .definition('पेज पर दिखने वाले प्रत्येक इंटरफ़ेस हिस्से की मूल निर्माण इकाई है।'),
  ],
)
```

## 4. सर्वर और क्लाइंट

फ़ॉर्म, तालिका और सूची के सभी ब्लॉक सर्वर पर वैध HTML टैग के रूप में बनाए जाते हैं। वहीं `onSubmit`, `onInput`, `onChange` और `onClick` जैसी घटनाएँ ब्राउज़र में चलती हैं।

## 5. सामान्य त्रुटियाँ

**सबमिट बटन दबाने पर पूरा पेज रीलोड हो जाता है।**
`.form` के अंदर `onSubmit` परिभाषित करते समय आप पहली पंक्ति में `details.preventDefault()` कॉल करना भूल गए होंगे। ब्राउज़र डिफ़ॉल्ट रूप से फ़ॉर्म को नए पेज अनुरोध के साथ भेजता है।

**`.formLabel` टेक्स्ट पर क्लिक करने से इनपुट फ़ील्ड पर फ़ोकस नहीं होता।**
सुनिश्चित करें कि `.formLabel` के अंदर का `forId` मान संबंधित इनपुट फ़ील्ड के `id` से बिल्कुल मेल खाता है।

**तालिका सेल के बटन पर क्लिक करने पर पंक्ति का `onClick` इवेंट भी चलता है।**
सेल में मौजूद बटन के `onClick` हैंडलर में `details.stopPropagation()` कॉल करें।

**तालिका के शीर्षक स्तंभों के साथ संरेखित नहीं हो रहे हैं।**
सुनिश्चित करें कि `headers` की पंक्तियों में सेल की संख्या `rows` में सेल की संख्या (या `colSpan` के योग) के बराबर है।

## सारांश

| आवश्यकता | उपयोग करें |
|---|---|
| फ़ॉर्म बनाना और सबमिशन प्रबंधित करना | `.form`, `onSubmit` + `details.preventDefault()` |
| फ़ील्ड को लेबल करना और समूहीकृत करना | `.formLabel`, `.fieldset`, `.legend`, `.output` |
| चयन बॉक्स और समूह बनाना | `.select`, `.option`, `.optionGroup` |
| तालिका बनाना | `.table`, `.tableRow`, `.tableHeader`, `.tableCell` |
| क्रमित या अक्रमित सूची बनाना | `.ordered`, `.unordered`, `.item` |
| पद और विवरण सूचीबद्ध करना | `.description`, `.term`, `.definition` |