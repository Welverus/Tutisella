# JSON अनुरोध और त्रुटि प्रबंधन

हर इंटरैक्शन के लिए पेज को फिर से लोड करना या पूरी तरह नया `Page` लौटाना ज़रूरी नहीं है। बैकग्राउंड में फ़ॉर्म सबमिट करने, लाइक जोड़ने, खोज परिणाम लाने या साइन इन करने के लिए आप क्लाइंट से सर्वर पर सीधे JSON डेटा भेज सकते हैं और उत्तर प्राप्त कर सकते हैं।

इसके लिए Tutisella! ब्राउज़र में `Client.send`, और सर्वर पर `Server.read` तथा `Server.reply` संरचनाएँ प्रदान करता है।

## 1. क्लाइंट से अनुरोध भेजना (`Client.send`)

`Client.send`, ब्राउज़र से आपके अपने सर्वर पर सुरक्षित रूप से JSON `POST` अनुरोध भेजता है और सर्वर द्वारा लौटाए गए JSON ऑब्जेक्ट को पार्स करता है।

```dart
.button(
  text: 'सहेजें',
  onClick: (details) async {
    final res = await Client.send('/api/profile', {
      'name': 'Ada',
      'role': 'डेवलपर',
    });
    if (res != null && res['ok'] == true) {
      showSuccessToast('प्रोफ़ाइल अपडेट हो गई।');
    } else {
      showErrorToast('कार्रवाई पूरी नहीं हो सकी।');
    }
  },
)
```

### पैरामीटर

| पैरामीटर | प्रकार | डिफ़ॉल्ट | विवरण |
|---|---|---|---|
| `path` | `String` | अनिवार्य | `/` से शुरू होने वाला समान-ऑरिजिन सर्वर पथ। |
| `data` | `Map<String, dynamic>` | अनिवार्य | JSON के रूप में भेजा जाने वाला डेटा मैप। |
| `timeout` | `Duration` | `20 सेकंड` | यदि अनुरोध निर्धारित समय में पूरा न हो तो रद्द हो जाता है (`408`)। |
| `maxBytes` | `int` | `1048576` (1 MB) | भेजे जाने वाले JSON बॉडी का अधिकतम बाइट आकार। |

> `Client.send` बाहरी पतों (`https://...` या `//...`) पर अनुरोध भेजने की अनुमति नहीं देता है और भेजे गए अनुरोध में अपने आप `X-Tutisella-Request: 1` हेडर जोड़ता है।

## 2. सर्वर पर अनुरोध पढ़ना और उत्तर देना

सर्वर पर `handle` के अंदर आने वाले JSON बॉडी को पढ़ने के लिए `Server.read(request)`, और JSON उत्तर लौटाने के लिए `Server.reply(...)` का उपयोग किया जाता है।

```dart
Tutisella().init(
  pages,
  handle: (request) async {
    final path = '/${request.url.path}';
    if (path == '/api/profile') {
      final body = await Server.read(request);
      if (body == null) {
        return null;
      }
      final name = body['name']?.toString().trim() ?? '';
      if (name.isEmpty) {
        return Server.reply({'error': 'नाम खाली नहीं हो सकता।'}, statusCode: 400);
      }
      return Server.reply({'ok': true, 'savedName': name});
    }
    return null;
  },
);
```

### `Server.read` किन चीज़ों की स्वचालित जाँच करता है?

जब `Server.read` कॉल किया जाता है, तो यह केवल बॉडी ही नहीं पढ़ता, बल्कि बुनियादी सुरक्षा और प्रारूप जाँच भी स्वयं करता है:

- अनुरोध विधि के `POST` होने की अपेक्षा करता है (यदि नहीं है तो `405`)।
- `X-Tutisella-Request: 1` हेडर और `same-origin` ऑरिजिन को सत्यापित करता है (मेल न खाने पर `403`)।
- `Content-Type` हेडर के `application/json` होने की मांग करता है (यदि नहीं है तो `415`)।
- बॉडी के आकार को `maxBytes` सीमा और पढ़ने के समय को `timeout` सीमा से अधिक होने से रोकता है (`413` और `408`)।
- JSON बॉडी का एक `Map<String, dynamic>` ऑब्जेक्ट होना अनिवार्य करता है (अन्यथा `400`)।

यदि इनमें से कोई नियम टूटता है, तो `Server.read` `null` लौटाता है और `handle` से बाहर निकलते समय Tutisella! संबंधित HTTP स्थिति कोड के साथ `{"error": "..."}` JSON उत्तर अपने आप भेज देता है।

### `Server.read` और `Server.reply` के पैरामीटर

| विधि | पैरामीटर | डिफ़ॉल्ट | विवरण |
|---|---|---|---|
| `Server.read` | `maxBytes` | `1048576` (1 MB) | स्वीकार किया जाने वाला सबसे बड़ा JSON बॉडी। |
| `Server.read` | `timeout` | `10 सेकंड` | स्ट्रीम पढ़ने का टाइमआउट। |
| `Server.read` | `allowedOrigin` | `null` | चाहें तो विशेष ऑरिजिन पते का सत्यापन। |
| `Server.reply` | `data` | अनिवार्य | उत्तर बॉडी में लिखा जाने वाला JSON मैप। |
| `Server.reply` | `statusCode` | `200` | HTTP स्थिति कोड। |

## 3. रिटर्न मानों के साथ त्रुटियों का प्रबंधन करना

सर्विस फ़ंक्शन विफलता पर `null` लौटा सकता है। कॉल करने वाला फ़ंक्शन परिणाम की जाँच करके त्रुटि संदेश और HTTP स्थिति कोड `Server.reply` के साथ लौटाता है; `return` आगे की प्रक्रिया को रोकता है।

```dart
import 'package:tutisella/tutisella.dart';

Future<Map<String, dynamic>?> loadUser(String id) async {
  if (id.isEmpty) return null;
  return {'id': id, 'name': 'Ada'};
}

Future<Response?> handleUser(Request request) async {
  if (request.url.path != 'api/user') return null;
  final user = await loadUser(request.url.queryParameters['id'] ?? '');
  if (user == null) {
    return Server.reply({'error': 'उपयोगकर्ता आईडी आवश्यक है।'}, statusCode: 400);
  }
  return Server.reply(user);
}
```

इस उदाहरण में `handleUser` को `init()` कॉल में `handle: handleUser` के रूप में दिया जाता है। `/api/user` अनुरोध में यदि `id` खाली हो, तो `400` स्थिति कोड के साथ त्रुटि संदेश लौटता है। अन्य पथों के लिए लौटने वाला `null` सामान्य रूटिंग को जारी रखता है। इस तरह आप बिना एक्सेप्शन फेंके एप्लिकेशन त्रुटियों को स्पष्ट रूप से संभाल सकते हैं।

## 4. `Client.send` के त्रुटि लौटाने पर क्या होता है?

यदि सर्वर `2xx` के अलावा कोई HTTP कोड लौटाता है या नेटवर्क कनेक्शन टूट जाता है, तो `Client.send` एक्सेप्शन नहीं फेंकता, क्लाइंट कंसोल में `[STATUS] संदेश` प्रारूप में त्रुटि लॉग लिखता है और `null` लौटाता है। इस तरह `if (res == null)` जाँच से आप उपयोगकर्ता को सुरक्षित सूचना दिखा सकते हैं।

## 5. सर्वर और क्लाइंट

`Client.send` केवल ब्राउज़र में सार्थक है; यदि इसे सर्वर पर कॉल किया जाए तो चेतावनी देता है और `null` लौटाता है। वहीं `Server.read` और `Server.reply` का उपयोग केवल `handle` के अंदर सर्वर पक्ष पर ही किया जा सकता है।

यदि कोई `X-Tutisella-Request: 1` अनुरोध किसी भी `handle` शाखा द्वारा संभाला नहीं जाता है और `null` लौटता है, तो सर्वर अपने आप `404` स्थिति कोड के साथ `{"error": "कार्रवाई नहीं मिली।"}` JSON उत्तर लौटाता है।

## सारांश

| आवश्यकता | उपयोग करें |
|---|---|
| ब्राउज़र से सर्वर पर JSON भेजना | `await Client.send('/api/yol', {...})` |
| सर्वर पर JSON बॉडी पढ़ना | `await Server.read(request)` |
| सर्वर से JSON उत्तर लौटाना | `Server.reply({...}, statusCode: 200)` |
| प्रक्रिया के भीतर से HTTP त्रुटि के साथ बाहर निकलना | `return Server.reply({'error': 'उपयोगकर्ता आईडी आवश्यक है।'}, statusCode: 400);` |
