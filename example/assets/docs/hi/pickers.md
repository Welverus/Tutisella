# पिकर्स

उपयोगकर्ता से रंग, दिनांक, समय, अवधि, संख्या, सूची चयन या फ़ाइल लेने के लिए आपको शुरुआत से विंडो डिज़ाइन करने की आवश्यकता नहीं है। Tutisella! इन सभी चयनों के लिए एक ही फ़ंक्शन कॉल से खुलने वाले तैयार पिकर्स प्रदान करता है।

प्रत्येक पिकर एक `Future` लौटाता है। जब उपयोगकर्ता चयन की पुष्टि करता है तो चुना गया मान मिलता है, और यदि वह रद्द करता है या विंडो बंद कर देता है तो `null` लौटता है।

## 1. पिकर सूची

| श्रेणी | फ़ंक्शन | लौटाया गया प्रकार |
|---|---|---|
| रंग | `showColorPicker` | `Color?` |
| दिनांक | `showDatePicker` | `DateTime?` |
| दिनांक सीमा | `showDateRangePicker` | `DateTimeRange?` |
| दिनांक और समय | `showDateTimePicker` | `DateTime?` |
| समय | `showTimePicker` | `TimeOfDay?` |
| अवधि | `showDurationPicker` | `Duration?` |
| संख्या | `showNumberPicker` | `num?` |
| एकल आइटम | `showItemPicker<T>` | `T?` |
| एकाधिक आइटम | `showMultiItemPicker<T>` | `List<T>?` |
| एकल फ़ाइल | `showFilePicker` | `PickedFile?` |
| एकाधिक फ़ाइलें | `showFilesPicker` | `List<PickedFile>?` |
| छवि | `showImagePicker` | `PickedFile?` |

> सभी पिकर्स की प्रतीक्षा `await` के साथ की जाती है। इसलिए आपको इन्हें किसी `async` ईवेंट फ़ंक्शन के भीतर कॉल करना चाहिए।

## 2. रंग पिकर

`showColorPicker` उपयोगकर्ता को रंग पैलेट या रंग चैनलों से रंग चुनने की सुविधा देता है।

```dart
.button(
  text: 'रंग चुनें',
  onClick: (details) async {
    final color = await showColorPicker(
      initialColor: Colors.turquoise,
      enableAlpha: true,
    );
    if (color != null) {
      State('preview').setDecoration(
        Decoration(backgroundColor: color),
      );
    }
  },
)
```

| पैरामीटर | डिफ़ॉल्ट | विवरण |
|---|---|---|
| `initialColor` | `null` | प्रारंभिक रंग। |
| `enableAlpha` | `true` | पारदर्शिता (अल्फ़ा) सेटिंग दिखाता है। |

## 3. दिनांक, दिनांक सीमा और समय पिकर्स

### दिनांक पिकर

`firstDate` और `lastDate` अनिवार्य हैं। ये चुने जा सकने वाले दिनांक की सीमा तय करते हैं।

```dart
final date = await showDatePicker(
  initialDate: DateTime.now(),
  firstDate: DateTime(2020),
  lastDate: DateTime(2030),
);
```

कुछ विशेष दिनों को अक्षम करने के लिए आप `selectableDayPredicate` का उपयोग कर सकते हैं। उदाहरण के लिए सप्ताहांत को बंद करने के लिए:

```dart
final workDay = await showDatePicker(
  firstDate: DateTime(2025),
  lastDate: DateTime(2027),
  selectableDayPredicate: (day) {
    return day.weekday != DateTime.saturday && day.weekday != DateTime.sunday;
  },
);
```

### दिनांक सीमा पिकर

दो तिथियों के बीच की सीमा चुनने के लिए `showDateRangePicker` का उपयोग किया जाता है। इसका रिटर्न मान `DateTimeRange` प्रकार का होता है।

```dart
final range = await showDateRangePicker(
  firstDate: DateTime(2025),
  lastDate: DateTime(2027),
);
if (range != null) {
  print('${range.start} - ${range.end}');
  print('कुल दिन: ${range.duration.inDays}');
}
```

### दिनांक और समय पिकर

एक ही विंडो में दिन और समय दोनों लेने के लिए `showDateTimePicker` का उपयोग किया जाता है।

```dart
final dateTime = await showDateTimePicker(
  initialDate: DateTime.now(),
  firstDate: DateTime(2025),
  lastDate: DateTime(2027),
  use24HourFormat: true,
);
```

### समय पिकर

केवल घंटे और मिनट लेने के लिए `showTimePicker` का उपयोग किया जाता है। इसका रिटर्न मान `TimeOfDay` प्रकार का होता है।

```dart
final time = await showTimePicker(
  initialTime: TimeOfDay(hour: 9, minute: 30),
  use24HourFormat: true,
);
if (time != null) {
  print(time.format());
}
```

`TimeOfDay` के साथ आप घंटे (`hour`), मिनट (`minute`), कुल मिनट (`totalMinutes`) और फ़ॉर्मेट किए गए टेक्स्ट (`format(use24HourFormat: true)`) की जानकारी प्राप्त कर सकते हैं। `TimeOfDay.now()` वर्तमान समय देता है।

## 4. अवधि, संख्या और सूची पिकर्स

### अवधि पिकर

घंटे, मिनट या सेकंड के रूप में अवधि लेने के लिए `showDurationPicker` का उपयोग किया जाता है।

```dart
final duration = await showDurationPicker(
  initialDuration: Duration(minutes: 15),
  maxHours: 24,
);
```

### संख्या पिकर

एक निश्चित सीमा और अंतराल में संख्या चुनने के लिए `showNumberPicker` का उपयोग किया जाता है।

```dart
final count = await showNumberPicker(
  title: 'मात्रा चुनें',
  initialValue: 1,
  min: 1,
  max: 20,
  step: 1,
);
```

### एकल और एकाधिक आइटम पिकर्स

किसी भी सूची से एक आइटम चुनने के लिए `showItemPicker` और एक से अधिक आइटम चुनने के लिए `showMultiItemPicker` का उपयोग किया जाता है।

```dart
final city = await showItemPicker<String>(
  title: 'शहर चुनें',
  items: ['इस्तांबुल', 'अंकारा', 'इज़मिर', 'बर्सा'],
  initialValue: 'इस्तांबुल',
  searchable: true,
);
```

यदि आप सूची में अपनी स्वयं की क्लास का उपयोग कर रहे हैं, तो `labelBuilder` के माध्यम से यह तय कर सकते हैं कि वे स्क्रीन पर कैसे दिखेंगी।

```dart
final selectedTags = await showMultiItemPicker<String>(
  title: 'टैग',
  items: ['Dart', 'वेब', 'सर्वर', 'गेम'],
  initialValues: ['Dart'],
  searchable: true,
  labelBuilder: (item) => '#$item',
);
```

`searchable: true` देने पर सूची के ऊपर एक खोज बॉक्स खुल जाता है।

## 5. फ़ाइल और छवि पिकर्स

ब्राउज़र से फ़ाइल चुनने के लिए तीन फ़ंक्शन हैं। ये चुनी गई फ़ाइल को सीधे मेमोरी में पढ़े जाने योग्य `PickedFile` ऑब्जेक्ट के रूप में लौटाते हैं।

```dart
final file = await showFilePicker(
  allowedExtensions: ['pdf', 'txt'],
  maxFileSize: 5 * 1024 * 1024,
);
if (file != null) {
  final bytes = await file.readBytes();
  print('${file.name} (${bytes.length} बाइट्स)');
}
```

एक से अधिक फ़ाइलें चुनने के लिए `showFilesPicker` का उपयोग किया जाता है।

```dart
final files = await showFilesPicker(
  allowedExtensions: ['png', 'jpg'],
  maxFiles: 5,
  maxFileSize: 2 * 1024 * 1024,
);
```

केवल छवि फ़ाइलें स्वीकार करने के लिए `showImagePicker` उपलब्ध है।

```dart
final image = await showImagePicker(
  maxFileSize: 4 * 1024 * 1024,
);
```

### PickedFile गुण

| सदस्य | प्रकार | विवरण |
|---|---|---|
| `name` | `String` | फ़ाइल का नाम। |
| `mimeType` | `String` | ब्राउज़र द्वारा बताया गया फ़ाइल प्रकार। |
| `size` | `int` | बाइट्स में फ़ाइल का आकार। |
| `extension` | `String` | फ़ाइल एक्सटेंशन (छोटे अक्षरों में)। |
| `readBytes()` | `Future<Uint8List>` | फ़ाइल की सामग्री को बाइट सरणी के रूप में पढ़ता है। |

> `showFilePicker`, `showFilesPicker` और `showImagePicker` फ़ाइल को केवल उपयोगकर्ता के डिवाइस से पढ़ते हैं। सर्वर पर अपलोड करने के लिए [फ़ाइल अपलोड](/docs/file-upload) अनुभाग में दिए गए `pickFile` फ़ंक्शन का उपयोग करें।

यदि फ़ाइल एक्सटेंशन अनुमत सूची में नहीं है, उसका आकार `maxFileSize` सीमा से अधिक है, या `maxFiles` सीमा से अधिक फ़ाइलें चुनी गई हैं, तो चेतावनी लॉग लिखा जाता है और परिणाम `null` लौटता है।

## 6. अनुकूलन: थीम, टेक्स्ट और सेटिंग्स

फ़ाइल पिकर्स को छोड़कर सभी पिकर्स `dismissible`, `theme`, `texts` और `settings` पैरामीटर स्वीकार करते हैं।

### एक कॉल के लिए विशेष सेटिंग

```dart
final date = await showDatePicker(
  firstDate: DateTime(2020),
  lastDate: DateTime(2030),
  dismissible: false,
  theme: PickerTheme(
    primaryColor: Colors.turquoise,
    borderRadius: 16,
  ),
  texts: PickerTexts(
    title: 'जन्म तिथि',
    cancel: 'रद्द करें',
    confirm: 'चुनें',
  ),
  settings: PickerSettings(
    language: 'tr',
    mondayFirst: true,
  ),
);
```

### थीम के साथ पूरे पृष्ठ पर लागू करना

प्रत्येक पिकर में समान रूप और भाषा सेटिंग्स को बार-बार लिखने के बजाय, आप उन्हें `TutisellaTheme` के भीतर रख सकते हैं।

```dart
final appTheme = TutisellaTheme(
  pickerTheme: PickerTheme(
    primaryColor: Colors.turquoise,
    backgroundColor: Color(0x141414),
    textColor: Color(0xFAFAFA),
  ),
  pickerTexts: PickerTexts(
    cancel: 'रद्द करें',
    confirm: 'ठीक है',
  ),
  pickerSettings: PickerSettings(
    language: 'tr',
    dateFormat: .dayMonthYear,
    mondayFirst: true,
    use24HourFormat: true,
  ),
);
```

| क्लास | यह क्या करती है? |
|---|---|
| `PickerTheme` | रंग, फ़ॉन्ट, आकार, कोनों की गोलाई और अतिरिक्त `styles` नियम। |
| `PickerTexts` | `title`, `cancel`, `confirm`, `months`, `weekdays` और `messages` के अनुवाद। |
| `PickerSettings` | `language`, `dateFormat`, `mondayFirst`, `use24HourFormat`, `dismissible`। |

यदि `language` सेटिंग `'tr'` से शुरू होती है (या पृष्ठ की HTML भाषा तुर्की है), तो सप्ताह का पहला दिन डिफ़ॉल्ट रूप से सोमवार चुना जाता है।

## 7. सर्वर और क्लाइंट

पिकर्स केवल ब्राउज़र में काम करते हैं। जब इन्हें सर्वर पर कॉल किया जाता है, तो वे चेतावनी लॉग लिखते हैं और `null` लौटाते हैं।

इसलिए पिकर्स का उपयोग केवल ईवेंट फ़ंक्शन या क्लाइंट जीवनचक्र में ही करें।

## 8. सामान्य गलतियाँ

**मैंने फ़ाइल चुनी लेकिन `showFilePicker` ने `null` लौटाया।**
चुनी गई फ़ाइल `allowedExtensions` सूची में नहीं हो सकती है या उसने `maxFileSize` सीमा को पार कर लिया होगा। इसके अलावा, जब उपयोगकर्ता विंडो रद्द करता है तब भी `null` लौटता है।

**मेरी कस्टम क्लास सूची में आइटम ठीक से दिखाई नहीं दे रहे हैं।**
`showItemPicker` या `showMultiItemPicker` में `labelBuilder` देकर यह निर्दिष्ट करें कि प्रत्येक आइटम से कौन-सा टेक्स्ट दिखाया जाना है।

**मैं चाहता हूँ कि उपयोगकर्ता द्वारा बाहर क्लिक करने पर पिकर बंद न हो।**
`dismissible: false` पास करें। इससे उपयोगकर्ता केवल रद्द करें या पुष्टि करें बटन के माध्यम से ही बाहर निकल सकेगा।

**समय पिकर 12-घंटे के प्रारूप में खुल रहा है।**
`use24HourFormat: true` पास करें या `PickerSettings` के माध्यम से इसे पूरे ऐप के लिए परिभाषित करें।

## सारांश

| आवश्यकता | उपयोग करें |
|---|---|
| रंग चयन | `showColorPicker` |
| दिनांक या सीमा चयन | `showDatePicker`, `showDateRangePicker` |
| दिनांक और समय चयन | `showDateTimePicker`, `showTimePicker` |
| अवधि और संख्या चयन | `showDurationPicker`, `showNumberPicker` |
| सूची से चयन | `showItemPicker`, `showMultiItemPicker` |
| डिवाइस से फ़ाइल या छवि पढ़ना | `showFilePicker`, `showFilesPicker`, `showImagePicker` |
| सभी पिकर्स को समान रूप से स्टाइल करना | `TutisellaTheme` के भीतर `pickerTheme`, `pickerTexts`, `pickerSettings` |