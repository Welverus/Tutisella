# सत्र और भंडारण

वेरिएबल्स में सहेजा गया डेटा पेज के पूरी तरह रीफ्रेश होने पर खो जाता है। यूजर की लॉगिन स्थिति बनाए रखने, शॉपिंग कार्ट सहेजने या थीम की प्राथमिकता याद रखने के लिए आपको स्थायी भंडारण की आवश्यकता होती है।

Tutisella! इसके लिए दो अलग-अलग सिस्टम प्रदान करता है।

| सिस्टम | कहाँ चलता है? | किसलिए उपयोग किया जाता है? |
|---|---|---|
| `Session` | सर्वर | लॉगिन जानकारी, सेशन कुंजी और यूजर-विशिष्ट सुरक्षित डेटा। |
| `TutisellaDB` | क्लाइंट (ब्राउज़र) | प्राथमिकताएँ, कैश, ड्राफ्ट और वह डेटा जो ब्राउज़र में रहना चाहिए। |

## 1. सर्वर साइड पर Session

`Session` HTTP कुकीज़ (`Cookie`) के माध्यम से काम करता है। डेटा `HttpOnly` और `SameSite=Lax` सुरक्षा के साथ सहेजा जाता है; यानी ब्राउज़र में मौजूद JavaScript कोड इन मानों तक पहुँच नहीं सकता।

### बुनियादी संचालन

```dart
Session.setSession('user', 'ali', duration: Duration(days: 7));
final user = Session.getSession('user');
Session.removeSession('user');
```

| मेथड | रिटर्न | विवरण |
|---|---|---|
| `Session.isAvailable` | `bool` | क्या हम इस समय किसी वैध सर्वर अनुरोध के भीतर हैं? |
| `Session.getSession(key)` | `String?` | सेशन मान पढ़ता है। न मिलने पर `null` लौटाता है। |
| `Session.setSession(key, value, {duration})` | `bool` | सेशन मान लिखता है। सफल होने पर `true` लौटाता है। |
| `Session.removeSession(key)` | `bool` | सेशन मान हटाता है। सफल होने पर `true` लौटाता है। |

यदि `duration` न दिया जाए, तो सेशन तब तक वैध रहता है जब तक यूजर ब्राउज़र बंद नहीं करता। यदि दिया जाए, तो यह कम से कम 1 सेकंड होना चाहिए।

### महत्वपूर्ण सुरक्षा नियम

गलत उपयोग को रोकने के लिए `Session` सख्त नियम लागू करता है।

- **लिखना और हटाना केवल `POST`, `PUT`, `PATCH`, `DELETE` अनुरोधों में काम करता है।** यदि आप पेज खुलने जैसे `GET` अनुरोधों में `setSession` या `removeSession` कॉल करते हैं, तो कार्रवाई अस्वीकार कर दी जाती है और `false` लौटता है।
- **पढ़ना (`getSession`) सभी अनुरोधों में काम करता है।** आप पेज अनुरोध के दौरान `handle` के भीतर `getSession` कॉल करके परिणाम को `Server.getPage(..., data: ...)` के माध्यम से पेज में पास कर सकते हैं।
- **समान-मूल (Same-origin) जाँच की जाती है।** किसी अन्य साइट से आने वाले अनुरोधों को सेशन बदलने की अनुमति नहीं होती।
- **कुंजी नियम:** कुंजी में केवल अक्षर, अंक, `_` और `-` हो सकते हैं और इसकी लंबाई 1 से 100 वर्णों के बीच होनी चाहिए।
- **आकार सीमा:** बनने वाली कुकी अधिकतम 4096 बाइट की हो सकती है। बड़ा डेटा कुकी में नहीं बल्कि सर्वर डेटाबेस में रखें, कुकी में केवल एक सेशन कुंजी सहेजें।
- **प्रोडक्शन वातावरण:** जब `isDebugMode: false` हो, तो कुकीज़ `Secure` और `__Host-tutisella-` उपसर्ग के साथ भेजी जाती हैं (यह HTTPS कनेक्शन पर मान्य होता है)। डेवलपमेंट मोड (`isDebugMode: true`) में स्थानीय `http://localhost` पर काम करने के लिए `Secure` की अनिवार्यता हटा दी जाती है।

### उदाहरण: लॉगिन प्रवाह

सर्वर पर `handle` के भीतर सेशन शुरू करने, पढ़ने और बंद करने का उदाहरण:

```dart
Tutisella().init(
  pages,
  handle: (request) async {
    final path = '/${request.url.path}';
    if (path == '/api/login') {
      final body = await Server.read(request);
      if (body == null) {
        return Server.reply({'ok': false}, statusCode: 400);
      }
      if (body['user'] == 'ali' && body['pass'] == '1234') {
        final saved = Session.setSession('user', 'ali', duration: Duration(days: 7));
        if (!saved) {
          return Server.reply({'ok': false}, statusCode: 403);
        }
        return Server.reply({'ok': true});
      }
      return Server.reply({'ok': false}, statusCode: 401);
    }
    if (path == '/api/logout') {
      if (request.method != 'POST') {
        return Server.reply({'ok': false}, statusCode: 405);
      }
      final removed = Session.removeSession('user');
      if (!removed) {
        return Server.reply({'ok': false}, statusCode: 403);
      }
      return Server.reply({'ok': true});
    }
    if (path == '/profile') {
      final user = Session.getSession('user');
      if (user == null) {
        return Server.getPage('/login');
      }
      return Server.getPage('/profile', data: {'user': user});
    }
    return null;
  },
);
```

`setSession` और `removeSession` के परिणाम जाँचे जाते हैं। कार्रवाई अस्वीकार होने पर `403` और `ok: false` लौटते हैं; सफलता का उत्तर केवल तब भेजा जाता है जब कार्रवाई `true` लौटाती है।

वहीं क्लाइंट पर, लॉगिन बटन से `Client.send` के माध्यम से सर्वर को `POST` अनुरोध भेजा जाता है।

```dart
.button(
  text: 'लॉगिन करें',
  onClick: (details) async {
    final result = await Client.send('/api/login', {
      'user': 'ali',
      'pass': '1234',
    });
    if (result != null && result['ok'] == true) {
      await Navigator.goPage('/profile');
    } else {
      showErrorToast('लॉगिन विफल रहा।');
    }
  },
)
```

> `Session` का उपयोग करने वाले उत्तरों का कैश हेडर स्वचालित रूप से `private, no-store` कर दिया जाता है। इससे एक यूजर का निजी पेज कैश से किसी अन्य को नहीं परोसा जाता।

> सुरक्षा सत्यापन हमेशा सर्वर पर करें। कुकी मान को केवल अपने प्रमाणीकरण तंत्र के साथ ही सार्थक रखें।

## 2. ब्राउज़र साइड पर TutisellaDB

`TutisellaDB` एक स्थायी भंडारण टूल है जो ब्राउज़र के अंतर्निहित `IndexedDB` डेटाबेस पर काम करता है। पेज रीफ्रेश होने या ब्राउज़र बंद करके दोबारा खोलने पर भी डेटा यूजर के डिवाइस पर बना रहता है।

### शुरुआत और बॉक्स अवधारणा

डेटा दो स्तरों में व्यवस्थित होता है: `box` (बॉक्स) और `tag` (टैग)।

```dart
final db = TutisellaDB('my_app');
```

यदि डेटाबेस का नाम न दिया जाए, तो डिफ़ॉल्ट रूप से `'default'` का उपयोग होता है। सभी संचालन अतुल्यकालिक (asynchronous) होते हैं, इसलिए `await` के साथ प्रतीक्षा की जाती है।

### डेटा लिखना और पढ़ना

```dart
await db.add(
  box: 'settings',
  tag: 'theme',
  value: 'dark',
);

final theme = await db.get(
  box: 'settings',
  tag: 'theme',
);
```

आप `value` के रूप में वे सभी बुनियादी प्रकार सहेज सकते हैं जिन्हें JSON में बदला जा सकता है (`String`, `int`, `double`, `bool`, `List`, `Map`)। यदि आप उसी `box` और `tag` के साथ दोबारा `add` कॉल करते हैं, तो पुराना मान नए मान से बदल जाता है।

### सभी मेथड

| मेथड | रिटर्न | विवरण |
|---|---|---|
| `add(box:, tag:, value:)` | `Future<void>` | रिकॉर्ड जोड़ता या अपडेट करता है। |
| `get(box:, tag:)` | `Future<dynamic>` | एक रिकॉर्ड पढ़ता है। न मिलने पर `null` लौटाता है। |
| `getBox(box:)` | `Future<Map<String, dynamic>>` | बॉक्स में मौजूद सभी टैग और मान लौटाता है। |
| `contains(box:, tag:)` | `Future<bool>` | जाँचता है कि बॉक्स में कोई विशिष्ट टैग मौजूद है या नहीं। |
| `existsBox(box:)` | `Future<bool>` | जाँचता है कि बॉक्स में कम से कम एक रिकॉर्ड मौजूद है या नहीं। |
| `remove(box:, tag:)` | `Future<void>` | बॉक्स से एक रिकॉर्ड हटाता है। |
| `removeBox(box:)` | `Future<void>` | पूरा बॉक्स हटाता है। |
| `clear()` | `Future<void>` | डेटाबेस से सारा डेटा साफ करता है। |

### उदाहरण: थीम प्राथमिकता याद रखना

```dart
final db = TutisellaDB('app');
String activeMode = 'dark';

Page(
  path: '/',
  pageStarted: () async {
    final saved = await db.get(box: 'prefs', tag: 'mode');
    if (saved is String) {
      activeMode = saved;
      setState();
    }
  },
  builder: (data) => [
    .column(
      gap: .px(12),
      contents: [
        .p('सक्रिय मोड: $activeMode'),
        .button(
          text: 'मोड बदलें',
          onClick: (details) async {
            activeMode = activeMode == 'dark' ? 'light' : 'dark';
            await db.add(box: 'prefs', tag: 'mode', value: activeMode);
            setState();
          },
        ),
      ],
    ),
  ],
)
```

## 3. सर्वर और क्लाइंट का अंतर

दोनों सिस्टम एक-दूसरे के विपरीत वातावरण में काम करते हैं।

| कॉल | सर्वर पर | क्लाइंट पर |
|---|---|---|
| `Session` पढ़ना | कुकी से पढ़ता है। | `null` लौटाता है। |
| `Session` लिखना या हटाना | `POST/PUT/PATCH/DELETE` अनुरोध में लिखता है। | चेतावनी लॉग लिखता है, `false` लौटाता है। |
| `TutisellaDB` मेथड | चेतावनी लॉग लिखता है, खाली मान लौटाता है। | ब्राउज़र के `IndexedDB` पर काम करता है। |

इसलिए `Session` कॉल का उपयोग `handle` (या सर्वर-विशिष्ट कोड) के भीतर करें, और `TutisellaDB` कॉल का उपयोग इवेंट फ़ंक्शन या `pageStarted` के भीतर करें।

## 4. आम गलतियाँ

**मैंने `handle` के अंदर `Session.setSession` कॉल किया, लेकिन यह ब्राउज़र में नहीं लिखा गया।**
संभव है कि आपने पेज नेविगेशन जैसे किसी `GET` अनुरोध के भीतर लिखने की कोशिश की हो। लिखने और हटाने की अनुमति केवल `POST`, `PUT`, `PATCH` या `DELETE` अनुरोधों में होती है। ब्राउज़र से `Client.send(...)` द्वारा `POST` अनुरोध भेजकर सर्वर पर लिखें।

**ब्राउज़र में `Session.getSession` हमेशा `null` लौटाता है।**
`Session` कुकीज़ `HttpOnly` के रूप में चिह्नित होती हैं और ब्राउज़र कोड के लिए बंद रहती हैं। मान को सर्वर पर पढ़ें और पेज डेटा (`data`) या `Server.reply` के माध्यम से क्लाइंट को भेजें।

**मैंने `TutisellaDB` से एक मान सहेजा, लेकिन पेज खुलते समय यह दिखाई नहीं दे रहा।**
जब `builder` पहली बार सर्वर पर चलता है, तो वह ब्राउज़र डेटाबेस तक नहीं पहुँच सकता। सहेजे गए डेटा को `pageStarted` के भीतर पढ़ें और फिर `setState()` से इंटरफ़ेस अपडेट करें।

**मैंने `TutisellaDB` में एक कस्टम Dart क्लास दी और मुझे त्रुटि मिली।**
मान JSON के रूप में सहेजे जाते हैं। अपनी क्लास सहेजने से पहले उसे `Map<String, dynamic>` रूप में बदलें।

**मैंने `duration: Duration.zero` दिया, सेशन नहीं हटा।**
`setSession` में अवधि कम से कम 1 सेकंड होनी चाहिए। सेशन हटाने के लिए `Session.removeSession('कुंजी')` का उपयोग करें।

## सारांश

| आवश्यकता | उपयोग करें |
|---|---|
| सर्वर पर सेशन पढ़ना | `Session.getSession(key)` |
| सर्वर पर `POST` अनुरोध से सेशन लिखना | `Session.setSession(key, value, duration: ...)` |
| सर्वर पर सेशन बंद करना | `Session.removeSession(key)` |
| ब्राउज़र में स्थायी डेटा सहेजना | `TutisellaDB` में `add` और `get` |
| बॉक्स से सारा डेटा प्राप्त करना या हटाना | `getBox`, `removeBox`, `clear` |