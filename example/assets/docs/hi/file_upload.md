# फ़ाइल अपलोड

किसी उपयोगकर्ता के डिवाइस से छवि, दस्तावेज़ या कोई अन्य फ़ाइल लेकर सर्वर पर संग्रहीत करने के लिए सुरक्षा की दृष्टि से सावधानी आवश्यक है। फ़ाइल का आकार, एक्सटेंशन, कौन अपलोड कर सकता है और कौन डाउनलोड कर सकता है, इसकी जांच अवश्य की जानी चाहिए।

Tutisella! फ़ाइल अपलोड प्रक्रिया को दो भागों में विभाजित करता है।

| भाग | कहाँ चलता है? | क्या करता है? |
|---|---|---|
| `FileUpload` | सर्वर | नियम लागू करता है, अनुमतियों की जांच करता है और फ़ाइलों को डिस्क पर संग्रहीत करता है। |
| `pickFile()` | क्लाइंट (ब्राउज़र) | उपयोगकर्ता को फ़ाइल चुनने देता है, सर्वर पर अपलोड करता है और फ़ाइल का पता लौटाता है। |

> यदि आप फ़ाइल को सर्वर पर भेजे बिना केवल ब्राउज़र मेमोरी में पढ़ना चाहते हैं, तो [पिकर्स](/docs/pickers) अनुभाग में `showFilePicker`, `showFilesPicker` और `showImagePicker` फ़ंक्शन का उपयोग करें।

## 1. सर्वर पर FileUpload सेटअप

फ़ाइल अपलोड सक्षम करने के लिए आपको `Tutisella().init()` में एक `FileUpload` ऑब्जेक्ट पास करना होगा।

```dart
import 'package:tutisella/tutisella.dart';

void main(List<String> arguments) {
  final uploads = FileUpload(
    directory: '.uploads',
    allowedExtensions: ['png', 'jpg', 'jpeg', 'webp'],
    maxFileSize: 5 * 1024 * 1024,
    onAuthorize: (request) {
      return true;
    },
    onApprove: (request, file) {
      return UploadApproval(
        access: .public,
        data: {'uploadedBy': 'guest'},
      );
    },
  );

  Tutisella().init(
    pages,
    fileUpload: uploads,
  );
}
```

सर्वर शुरू होने पर `uploads` स्वचालित रूप से तैयार हो जाता है, अपलोड के लिए `POST /_tutisella/upload` पता और डाउनलोड के लिए `GET /_tutisella/files/<id>` पता खोलता है।

> `FileUpload` केवल सर्वर कोड (`main`) में होना चाहिए। इसे उस क्लाइंट कोड में नहीं रखा जाना चाहिए जहाँ पृष्ठ और ईवेंट लिखे जाते हैं।

### FileUpload पैरामीटर

| पैरामीटर | डिफ़ॉल्ट | विवरण |
|---|---|---|
| `onAuthorize` | आवश्यक | अनुरोध आते ही यह तय करता है कि अपलोड की अनुमति दी जाए या नहीं। |
| `onApprove` | आवश्यक | फ़ाइल को अस्थायी रूप से पढ़ने के बाद स्थायी संग्रहण को स्वीकृत या अस्वीकृत करता है। |
| `onAccess` | `null` | सशर्त (`conditional`) फ़ाइलों के लिए डाउनलोड अनुमति की जांच। |
| `directory` | `'.uploads'` | फ़ोल्डर जहाँ फ़ाइलें संग्रहीत की जाएंगी। |
| `origin` | `null` | अपेक्षित मूल पता (`https://ornek.com`)। यदि खाली है, तो अनुरोध का मूल उपयोग किया जाता है। |
| `maxFileSize` | 20 MB | एकल फ़ाइल का अधिकतम बाइट आकार। |
| `maxTotalSize` | 1 GB | सभी अपलोड की गई फ़ाइलों की कुल बाइट सीमा। |
| `maxFiles` | `10000` | संग्रहीत की जा सकने वाली फ़ाइलों की अधिकतम संख्या। |
| `maxConcurrentUploads` | `4` | एक साथ संसाधित किए जा सकने वाले अपलोड की अधिकतम संख्या। |
| `uploadTimeout` | 120 सेकंड | अपलोड अनुरोध के लिए टाइमआउट अवधि। |
| `allowedExtensions` | `[]` | अनुमत एक्सटेंशन। यदि खाली है, तो अवरुद्ध न किए गए सभी एक्सटेंशन स्वीकार किए जाते हैं। |
| `blockedExtensions` | `FileRules.defaultBlocked` | प्रतिबंधित एक्सटेंशन की सूची। |

`directory` पथ `assets` या सार्वजनिक फ़ाइल फ़ोल्डरों के अंदर या ऊपर नहीं हो सकता। यदि कोई टकराव है, तो सर्वर शुरू नहीं होगा।

## 2. तीन-चरणीय सुरक्षा प्रवाह

प्रत्येक अपलोड और एक्सेस तीन जांचों से गुजरता है।

### 1) onAuthorize

जैसे ही ब्राउज़र अपलोड अनुरोध भेजता है, फ़ाइल बॉडी पढ़े जाने से पहले यह चलता है। आप यहाँ सत्र, कुकी या हेडर की जांच कर सकते हैं। यदि आप `false` लौटाते हैं, तो अनुरोध `403` के साथ तुरंत अस्वीकृत कर दिया जाता है।

```dart
onAuthorize: (request) {
  final token = request.headers['authorization'];
  return token != null && token.isNotEmpty;
},
```

### 2) onApprove

फ़ाइल को अस्थायी क्षेत्र में ले जाने के बाद चलता है। आपको एक `UploadCandidate` ऑब्जेक्ट प्राप्त होता है।

| सदस्य | प्रकार | विवरण |
|---|---|---|
| `name` | `String` | फ़ाइल का नाम। |
| `size` | `int` | बाइट्स में फ़ाइल का आकार। |
| `mimeType` | `String` | फ़ाइल की सामग्री से पहचाना गया प्रकार। |
| `extension` | `String` | लोअरकेस एक्सटेंशन। |
| `read()` | `Stream<List<int>>` | फ़ाइल की सामग्री को स्ट्रीम के रूप में पढ़ता है। |

स्वीकृत करने के लिए `UploadApproval` लौटाएं, अस्वीकृत करने के लिए `null` लौटाएं।

```dart
onApprove: (request, file) {
  if (!file.mimeType.startsWith('image/')) {
    return null;
  }
  return UploadApproval(
    access: .conditional,
    data: {'originalName': file.name},
  );
},
```

`UploadApproval` के अंदर `data` मैप फ़ाइल के साथ मेटाडेटा के रूप में संग्रहीत किया जाता है।

### 3) onAccess

किसी फ़ाइल को डाउनलोड या प्रदर्शित करते समय एक्सेस नियंत्रण करता है।

`UploadApproval` दो एक्सेस मोड प्रदान करता है:

| एक्सेस | व्यवहार |
|---|---|
| `FileAccess.public` | फ़ाइल का पता जानने वाला कोई भी व्यक्ति फ़ाइल तक पहुंच सकता है। |
| `FileAccess.conditional` | यह डिफ़ॉल्ट मोड है। डाउनलोड के दौरान `onAccess` को कॉल किया जाता है। |

> `UploadApproval` डिफ़ॉल्ट रूप से `FileAccess.conditional` का उपयोग करता है। यदि आप चाहते हैं कि फ़ाइल सीधे सभी के लिए सार्वजनिक हो, तो `access: .public` निर्दिष्ट करें, अन्यथा `onAccess` को अवश्य परिभाषित करें। यदि `onAccess` परिभाषित नहीं है, तो सशर्त फ़ाइलों तक पहुंच अस्वीकृत कर दी जाती है।

```dart
onAccess: (request, file) {
  return file.data['owner'] == 'ali';
},
```

## 3. फ़ाइल नियम (FileRules)

`FileRules` फ़ाइल नामों और एक्सटेंशन के लिए अंतर्निहित सुरक्षा प्रदान करता है।

- `FileRules.defaultBlocked` सूची डिफ़ॉल्ट रूप से निष्पादन योग्य और पैकेज फ़ाइलों (`exe`, `apk`, `msi`, `bat`, `sh`, `ps1`, `jar`, `dll` आदि) को अवरुद्ध करती है।
- फ़ाइल का नाम खाली नहीं हो सकता, 200 वर्णों से अधिक नहीं हो सकता, डॉट के साथ समाप्त नहीं हो सकता और इसमें `/` या `\` नहीं हो सकता।
- Tutisella! फ़ाइल सामग्री के पहले बाइट्स की जांच करके छिपी हुई निष्पादन योग्य फ़ाइलों को भी अस्वीकृत करता है।
- छवियों (`png`, `jpeg`, `gif`, `webp`) में यह फ़ाइल बाइट्स से वास्तविक सामग्री प्रकार का स्वयं निर्धारण करता है।

## 4. क्लाइंट पर pickFile() का उपयोग

उपयोगकर्ता को ब्राउज़र से फ़ाइल चुनने और सर्वर पर भेजने के लिए `pickFile()` को कॉल किया जाता है।

```dart
String? uploadedUrl;

Page(
  path: '/',
  builder: (data) => [
    .column(
      gap: .px(12),
      contents: [
        .button(
          text: 'Görsel Yükle',
          onClick: (details) async {
            final url = await pickFile(
              allowedExtensions: ['png', 'jpg', 'webp'],
              maxFileSize: 5 * 1024 * 1024,
            );
            if (url == null) {
              showErrorToast('Dosya yüklenemedi.');
              return;
            }
            uploadedUrl = url;
            setState();
          },
        ),
        if (uploadedUrl != null)
          .image(uploadedUrl!, width: 240),
      ],
    ),
  ],
)
```

अपलोड सफल होने पर `pickFile()`, `/_tutisella/files/<32-karakter-kimlik>` प्रारूप में एक पता लौटाता है। यदि उपयोगकर्ता चयन रद्द करता है, नियम का पालन नहीं करता है या सर्वर अस्वीकृत करता है, तो `null` लौटता है।

### pickFile पैरामीटर

| पैरामीटर | डिफ़ॉल्ट | विवरण |
|---|---|---|
| `allowedExtensions` | `[]` | फ़ाइल पिकर में अनुमत एक्सटेंशन। |
| `blockedExtensions` | `FileRules.defaultBlocked` | वे एक्सटेंशन जिन्हें चुना नहीं जा सकता। |
| `maxFileSize` | `null` | क्लाइंट-साइड अधिकतम बाइट सीमा। |
| `timeout` | 150 सेकंड | अपलोड अनुरोध टाइमआउट अवधि। |

क्लाइंट-साइड `allowedExtensions` और `maxFileSize` जांच उपयोगकर्ता को त्वरित प्रतिक्रिया प्रदान करती हैं। वास्तविक सुरक्षा सीमा हमेशा सर्वर पर `FileUpload` सेटिंग्स होती हैं।

## 5. सर्वर पर अपलोड की गई फ़ाइलों का प्रबंधन

आप `FileUpload` ऑब्जेक्ट के माध्यम से सर्वर पर सहेजी गई फ़ाइलों को पढ़, बना या हटा सकते हैं।

```dart
final file = uploads.get(url);
if (file != null) {
  print('${file.name} - ${file.size} bayt');
}
```

### UploadedFile गुण

| सदस्य | प्रकार | विवरण |
|---|---|---|
| `id` | `String` | 32-वर्णों की अद्वितीय आईडी। |
| `url` | `String` | `/_tutisella/files/<id>` एक्सेस पता। |
| `name` | `String` | मूल फ़ाइल नाम। |
| `extension` | `String` | लोअरकेस एक्सटेंशन। |
| `size` | `int` | बाइट्स में आकार। |
| `mimeType` | `String` | सत्यापित सामग्री प्रकार। |
| `createdAt` | `DateTime` | अपलोड समय। |
| `access` | `FileAccess` | एक्सेस प्रकार (`public` या `conditional`)। |
| `data` | `Map<String, dynamic>` | `onApprove` के भीतर सहेजा गया मेटाडेटा। |

### प्रबंधन विधियाँ

कई विधियाँ अकेले `id` और पूर्ण `url` (`/ _tutisella/files/<id>`) दोनों को स्वीकार करती हैं।

| विधि | विवरण |
|---|---|
| `get(idOrUrl)` | सहेजी गई `UploadedFile` जानकारी लौटाता है। |
| `getAll()` | सभी फ़ाइलों की सूची लौटाता है। |
| `exists(idOrUrl)` | जांचता है कि फ़ाइल मौजूद है या नहीं। |
| `getSize(idOrUrl)` | एकल फ़ाइल का बाइट आकार देता है। |
| `getTotalSize()` | कुल उपयोग किया गया स्थान बाइट्स में देता है। |
| `getCount()` | सहेजी गई फ़ाइलों की संख्या देता है। |
| `openRead(idOrUrl)` | फ़ाइल सामग्री को `Stream<List<int>>` के रूप में खोलता है। |
| `create(name:, bytes:, approval:)` | सर्वर के भीतर से सीधे नई फ़ाइल सहेजता है। |
| `remove(idOrUrl)` | फ़ाइल को डिस्क और रिकॉर्ड से हटाता है। |
| `removeWhere(condition)` | शर्त को पूरा करने वाली फ़ाइलों को हटाता है, हटाई गई संख्या लौटाता है। |
| `removeAll()` | सभी अपलोड की गई फ़ाइलों को हटाता है। |

उदाहरण के लिए, 30 दिनों से पुरानी फ़ाइलों को साफ करने के लिए:

```dart
final sinir = DateTime.now().subtract(Duration(days: 30));
await uploads.removeWhere((file) => file.createdAt.isBefore(sinir));
```

## 6. सामान्य त्रुटियाँ

**फ़ाइल अपलोड हो गई, लेकिन छवि या पते पर जाने पर `403` मिल रहा है।**
`UploadApproval()` डिफ़ॉल्ट रूप से `access: .conditional` का उपयोग करता है। यदि आप चाहते हैं कि फ़ाइल सभी के लिए सार्वजनिक हो, तो `access: .public` दें, यदि यह प्रतिबंधित होगी, तो `FileUpload` के अंदर `onAccess` को परिभाषित करें।

**मैंने `pickFile()` के साथ फ़ाइल चुनी, लेकिन `null` लौटा।**
इसके कारणों में से एक हो सकता है:
- उपयोगकर्ता ने फ़ाइल विंडो रद्द कर दी है।
- एक्सटेंशन `allowedExtensions` से बाहर है या `blockedExtensions` के अंदर है।
- आकार `maxFileSize` सीमा से अधिक हो गया है।
- सर्वर पर `fileUpload` परिभाषित नहीं है या `onAuthorize` / `onApprove` ने अस्वीकृत कर दिया है।

**मैंने एक ही समय में `allowedExtensions` और `blockedExtensions` दोनों दिए, पिकर नहीं खुला।**
यदि आपके द्वारा अनुमत सभी एक्सटेंशन अवरुद्ध सूची में भी हैं, तो चुनने के लिए कोई प्रकार नहीं बचता है और `pickFile()` तुरंत `null` लौटाता है।

**मैंने `.uploads` फ़ोल्डर को `assets/` के अंदर रखा, सर्वर शुरू नहीं हुआ।**
सुरक्षा कारणों से अपलोड निर्देशिका सार्वजनिक `assets` फ़ोल्डर के साथ टकरा नहीं सकती। `.uploads` जैसा एक अलग फ़ोल्डर नाम उपयोग करें।

## सारांश

| आवश्यकता | उपयोग करें |
|---|---|
| सर्वर पर अपलोड सिस्टम सक्षम करना | `Tutisella().init(pages, fileUpload: FileUpload(...))` |
| यह तय करना कि कौन अपलोड कर सकता है | `onAuthorize` |
| फ़ाइल की जांच करना और एक्सेस प्रकार चुनना | `onApprove` और `UploadApproval` |
| सशर्त डाउनलोड अनुमति देना | `onAccess` |
| ब्राउज़र से फ़ाइल चुनकर अपलोड करना | `pickFile()` |
| केवल ब्राउज़र में फ़ाइल पढ़ना | `showFilePicker()`, `showImagePicker()` |
| सहेजी गई फ़ाइलों को पढ़ना या हटाना | `get`, `openRead`, `remove`, `removeWhere` |
