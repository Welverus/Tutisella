# Handle के साथ अनुरोध पकड़ना

जब आप किसी वेबसाइट पर जाते हैं, तो आपका ब्राउज़र संबंधित सर्वर को एक HTTP अनुरोध भेजता है। सर्वर इस अनुरोध का मूल्यांकन करता है और एक HTTP प्रतिक्रिया लौटाता है।

यह प्रतिक्रिया एक HTML दस्तावेज़, JSON डेटा, छवि, फ़ाइल या सीधे एक टेक्स्ट हो सकती है।

जब आप Tutisella! में एक `Page` परिभाषित करते हैं, तो आने वाले अनुरोधों का मूल्यांकन और संबंधित HTML दस्तावेज़ बनाना जैसी प्रक्रियाएँ अपने आप होती हैं।

हालांकि, कुछ स्थितियों में आप पेज बनने से पहले डेटाबेस से जानकारी प्राप्त करना, उपयोगकर्ता की अनुमतियों की जाँच करना या सीधे API प्रतिक्रिया लौटाना चाह सकते हैं।

आप ये कार्य `handle` फ़ंक्शन के साथ कर सकते हैं।

## 1. Handle क्या है?

`handle` एक फ़ंक्शन है जो आपको Tutisella! सर्वर पर आने वाले HTTP अनुरोधों को एप्लिकेशन स्तर पर संभालने की अनुमति देता है।

अपना एप्लिकेशन शुरू करते समय इसे `Tutisella().init()` मेथड में पैरामीटर के रूप में दिया जाता है।

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

void main() {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
    handle: (request) async {
      print(request.url.path);

      return null;
    },
  );
}
```

इस उदाहरण में, हम `handle` फ़ंक्शन तक पहुँचने वाले प्रत्येक अनुरोध का पता सर्वर कंसोल पर प्रिंट कर रहे हैं।

जब आप अपने ब्राउज़र से `http://localhost:8884/about` पर जाते हैं, तो आप कंसोल में नीचे जैसा आउटपुट देख सकते हैं।

```text
about
main.js
```

ध्यान रखें कि जब आप किसी वेब पेज पर जाते हैं, तो ब्राउज़र एक से अधिक HTTP अनुरोध भेज सकता है। JavaScript फ़ाइलें, छवियाँ और अन्य संसाधन अलग-अलग HTTP अनुरोधों के माध्यम से प्राप्त किए जा सकते हैं।

### Handle फ़ंक्शन की परिभाषा

Tutisella! सोर्स कोड में `handle` को नीचे दिए अनुसार परिभाषित किया गया है।

```dart
FutureOr<Response?> Function(Request request)? handle
```

इस परिभाषा से हम चार महत्वपूर्ण निष्कर्ष निकाल सकते हैं।

- `handle` का उपयोग वैकल्पिक है।
- यह पैरामीटर के रूप में एक `Request` ऑब्जेक्ट लेता है।
- यह सिंक्रोनस या एसिंक्रोनस रूप से काम कर सकता है।
- यह एक `Response` ऑब्जेक्ट या `null` लौटा सकता है।

[सोर्स कोड देखें | Tutisella! सर्वर कॉन्फ़िगरेशन](https://github.com/Welverus/Tutisella/blob/main/lib/src/services/initialize.dart)

## 2. Request और Response

Tutisella! HTTP अनुरोधों और प्रतिक्रियाओं के प्रबंधन के लिए Dart इकोसिस्टम में मौजूद [Shelf](https://pub.dev/packages/shelf) पैकेज का उपयोग करता है।

इसलिए आप सीधे Tutisella! के माध्यम से `Request` और `Response` क्लास का उपयोग कर सकते हैं।

### Request

`Request` क्लाइंट से सर्वर को भेजे गए HTTP अनुरोध का प्रतिनिधित्व करता है।

मान लें कि निम्नलिखित पते पर विज़िट किया गया है।

```text
http://localhost:8884/books/42?lang=tr&view=detail
```

हम इस अनुरोध से संबंधित विभिन्न जानकारियों तक नीचे दिए तरीके से पहुँच सकते हैं।

```dart
handle: (request) async {
  print(request.method);
  print(request.url.path);
  print(request.url.pathSegments);
  print(request.url.queryParameters);
  print(request.requestedUri);
  print(request.headers);

  return null;
},
```

| प्रॉपर्टी | उदाहरण मान |
|---|---|
| `request.method` | `GET` |
| `request.url.path` | `books/42` |
| `request.url.pathSegments` | `[books, 42]` |
| `request.url.queryParameters` | `{lang: tr, view: detail}` |
| `request.requestedUri` | `http://localhost:8884/books/42?lang=tr&view=detail` |
| `request.headers` | HTTP अनुरोध हेडर |

यहाँ एक विवरण है जिस पर आपको विशेष ध्यान देना चाहिए।

`request.url.path` का मान `/` अक्षर से शुरू नहीं होता है। वहीं `Page` क्लास में हम जो `path` मान उपयोग करते हैं, वह `/` अक्षर से शुरू होता है।

```dart
// Request
request.url.path == 'books/42'

// Page
Page(path: '/books/42')
```

होम पेज पर किए गए अनुरोध में `request.url.path` एक खाली `String` होगा।

[Dart Shelf | Request दस्तावेज़ीकरण](https://pub.dev/documentation/shelf/latest/shelf/Request-class.html)

### Response

`Response` उस HTTP प्रतिक्रिया का प्रतिनिधित्व करता है जिसे सर्वर क्लाइंट को भेजेगा।

आइए एक सरल उदाहरण बनाएँ।

```dart
handle: (request) async {
  if (request.url.path == 'hello') {
    return Response.ok('Merhaba Dünya!');
  }

  return null;
},
```

अब जब आप `http://localhost:8884/hello` पर जाएँगे, तो आपको निम्नलिखित टेक्स्ट दिखाई देगा।

```text
Merhaba Dünya!
```

इस कार्य के लिए हमें कोई `Page` परिभाषित करने की आवश्यकता नहीं पड़ी।

`Response` क्लास विभिन्न HTTP स्टेटस कोड के अनुरूप कई कंस्ट्रक्टर मेथड प्रदान करता है।

| उपयोग | HTTP कोड | विवरण |
|---|---|---|
| `Response.ok()` | `200` | अनुरोध सफलतापूर्वक संसाधित किया गया। |
| `Response.movedPermanently()` | `301` | संसाधन स्थायी रूप से स्थानांतरित हो गया है। |
| `Response.found()` | `302` | क्लाइंट को दूसरे पते पर रीडायरेक्ट किया जाता है। |
| `Response.badRequest()` | `400` | अमान्य अनुरोध। |
| `Response.forbidden()` | `403` | पहुँच की अनुमति नहीं है। |
| `Response.notFound()` | `404` | संसाधन नहीं मिला। |
| `Response.internalServerError()` | `500` | सर्वर के भीतर एक त्रुटि हुई। |

आप एक कस्टम HTTP प्रतिक्रिया भी बना सकते हैं।

```dart
return Response(
  201,
  body: 'Kayıt başarıyla oluşturuldu.',
  headers: {
    'Content-Type': 'text/plain; charset=utf-8',
  },
);
```

[Dart Shelf | Response दस्तावेज़ीकरण](https://pub.dev/documentation/shelf/latest/shelf/Response-class.html)

## 3. Return null का क्या अर्थ है?

`handle` फ़ंक्शन के कार्य करने के सिद्धांत को समझने के लिए हमें `return null` कथन की भूमिका को समझना होगा।

```dart
handle: (request) async {
  if (request.url.path == 'hello') {
    return Response.ok('Merhaba!');
  }

  return null;
},
```

इस उदाहरण में हम `/hello` पते पर भेजे गए अनुरोध का उत्तर स्वयं दे रहे हैं। अन्य अनुरोधों को संभालने का काम हम Tutisella! पर छोड़ देते हैं।

| लौटाया गया मान | व्यवहार |
|---|---|
| `Response` | तैयार की गई HTTP प्रतिक्रिया क्लाइंट को भेजी जाती है। |
| `Server.getPage()` | संबंधित पेज बनाकर HTTP प्रतिक्रिया लौटाई जाती है। |
| `Server.reply()` | JSON प्रारूप में एक HTTP प्रतिक्रिया लौटाई जाती है। |
| `null` | सामान्य HTTP अनुरोधों के लिए Tutisella! का डिफ़ॉल्ट व्यवहार जारी रहता है। |

उदाहरण के लिए, नीचे दिया गया उपयोग एप्लिकेशन के काम करने में बाधा डाल सकता है।

```dart
handle: (request) async {
  if (request.url.path == 'hello') {
    return Response.ok('Merhaba!');
  }

  return Response.notFound('Bulunamadı.');
},
```

क्योंकि हमने `/hello` के अलावा सभी पतों पर `404` प्रतिक्रिया भेज दी है। इसमें हमारे पंजीकृत पेज, `/main.js` फ़ाइल और `/assets/` के माध्यम से परोसे जाने वाले संसाधन भी शामिल हैं।

जिन अनुरोधों को आप विशेष रूप से नहीं संभालते हैं, उनके लिए आपको सामान्यतः `return null` का उपयोग करना चाहिए।

> `Client.send()` के माध्यम से भेजे गए और जिनका कोई मिलान नहीं मिलता, ऐसे विशेष Tutisella! अनुरोधों में सर्वर स्वचालित रूप से `404` स्टेटस कोड के साथ एक JSON त्रुटि प्रतिक्रिया बनाता है।

## 4. HTTP मेथड की जाँच करना

किसी HTTP अनुरोध का मूल्यांकन करते समय पते के साथ-साथ यह भी जाँचा जा सकता है कि अनुरोध किस मेथड से भेजा गया है।

| HTTP मेथड | सामान्य उपयोग का उद्देश्य |
|---|---|
| `GET` | किसी संसाधन को पढ़ना |
| `POST` | डेटा भेजना या नया संसाधन बनाना |
| `PUT` | किसी संसाधन को पूरी तरह अपडेट करना |
| `PATCH` | किसी संसाधन को आंशिक रूप से अपडेट करना |
| `DELETE` | किसी संसाधन को हटाना |
| `HEAD` | संसाधन के प्रतिक्रिया हेडर प्राप्त करना |

एक ही पते के माध्यम से अलग-अलग कार्य करना संभव है।

```dart
handle: (request) async {
  if (request.url.path == 'api/books') {
    switch (request.method) {
      case 'GET':
        return Response.ok('Kitaplar listelendi.');

      case 'POST':
        return Response.ok('Kitap ekleme isteği alındı.');

      default:
        return Response(
          405,
          headers: {'Allow': 'GET, POST'},
        );
    }
  }

  return null;
},
```

इस उदाहरण में `/api/books` पता केवल `GET` और `POST` मेथड को स्वीकार करता है।

जब कोई असमर्थित मेथड उपयोग किया जाता है, तो `405 Method Not Allowed` प्रतिक्रिया भेजी जाती है।

## 5. Server.getPage के साथ पेज लौटाना

मान लें कि हम एक पुस्तक विवरण पेज बनाना चाहते हैं।

जब उपयोगकर्ता `/books/42` पते पर जाता है, तो हम चाहते हैं कि सर्वर संबंधित पुस्तक खोजे और पुस्तक की जानकारी का उपयोग करके एक पेज बनाए।

सबसे पहले `app.dart` में अपना पेज परिभाषित करें।

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/books/:id',
    builder: (data) {
      return [
        .h1(data['title'] as String),
        .p(data['author'] as String),
        .p('Kitap numarası: ${data['routeParams']['id']}'),
      ];
    },
  ),
];
```

अब जिस फ़ाइल में हम अपना एप्लिकेशन शुरू करते हैं, उसमें एक उदाहरण डेटा स्रोत बनाएँ।

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

const books = {
  '42': {
    'title': 'Çalıkuşu',
    'author': 'Reşat Nuri Güntekin',
  },
  '43': {
    'title': 'Kürk Mantolu Madonna',
    'author': 'Sabahattin Ali',
  },
};

void main() {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
    handle: (request) async {
      final parts = request.url.pathSegments;

      if (parts.length == 2 && parts.first == 'books') {
        if (request.method != 'GET' &&
            request.method != 'HEAD') {
          return Response(
            405,
            headers: {'Allow': 'GET, HEAD'},
          );
        }

        final id = parts[1];
        final book = books[id];

        if (book == null) {
          return Response.notFound('Kitap bulunamadı.');
        }

        return Server.getPage(
          '/${request.url.path}',
          data: book,
        );
      }

      return null;
    },
  );
}
```

अब जब हम `/books/42` पते पर जाएँगे, तो निम्नलिखित सामग्री तैयार होगी।

```text
Çalıkuşu
Reşat Nuri Güntekin
Kitap numarası: 42
```

### पृष्ठभूमि में क्या हुआ?

1. ब्राउज़र ने `/books/42` पते पर एक HTTP अनुरोध भेजा।
2. `handle` फ़ंक्शन ने अनुरोध के पते का मूल्यांकन किया।
3. `pathSegments` के माध्यम से `42` मान प्राप्त किया गया।
4. डेटा स्रोत से संबंधित पुस्तक मिली।
5. `Server.getPage()` मेथड को पुस्तक की जानकारी दी गई।
6. Tutisella! ने `/books/:id` पेज ढूँढा।
7. पेज का `builder` फ़ंक्शन चलाया गया।
8. बनाया गया HTML दस्तावेज़ ब्राउज़र को भेजा गया।

इन प्रक्रियाओं के परिणामस्वरूप `builder` फ़ंक्शन को मिलने वाले `data` ऑब्जेक्ट की संरचना नीचे जैसी होती है।

```json
{
  "title": "Çalıkuşu",
  "author": "Reşat Nuri Güntekin",
  "routeParams": {
    "id": "42"
  }
}
```

`title` और `author` मान हमने भेजे। वहीं `routeParams` फ़ील्ड को Tutisella! ने डायनामिक पेज पते से स्वचालित रूप से बनाया।

एक वास्तविक एप्लिकेशन में आप हमारे उदाहरण के `books` वेरिएबल के स्थान पर डेटाबेस, फ़ाइल सिस्टम या बाहरी सेवा का उपयोग कर सकते हैं।

[सोर्स कोड देखें | Server.getPage](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/server.dart)

[सोर्स कोड देखें | पेज का निर्माण](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart)

## 6. पेज लौटाना और रीडायरेक्ट करना

`Server.getPage()` का उपयोग करते समय एक महत्वपूर्ण नियम है जिस पर आपको ध्यान देना चाहिए।

Tutisella! यह अनिवार्य करता है कि आने वाले अनुरोध का पता और बनाए जाने वाले पेज का पता आपस में मेल खाएँ।

उदाहरण के लिए `/books/42` पते पर आने वाले अनुरोध के लिए निम्नलिखित उपयोग सही है।

```dart
return Server.getPage(
  '/books/42',
  data: book,
);
```

हालांकि निम्नलिखित उपयोग पते के असंगत होने का कारण बनते हैं।

```dart
return Server.getPage('/books/:id');
```

```dart
return Server.getPage('/404');
```

इस स्थिति में Tutisella! `400` स्टेटस कोड के साथ प्रतिक्रिया लौटाता है।

डायनामिक पतों पर काम करते समय आप वर्तमान अनुरोध पथ का उपयोग कर सकते हैं।

```dart
return Server.getPage(
  '/${request.url.path}',
  data: book,
);
```

यदि आप वास्तव में उपयोगकर्ता को किसी दूसरे पते पर रीडायरेक्ट करना चाहते हैं, तो आप HTTP रीडायरेक्ट का उपयोग कर सकते हैं।

```dart
handle: (request) async {
  if (request.url.path == 'old-profile') {
    return Response.found('/profile');
  }

  return null;
},
```

ब्राउज़र `302` प्रतिक्रिया प्राप्त करने के बाद `/profile` पते पर एक नया अनुरोध भेजता है।

[सोर्स कोड देखें | पेज पता सत्यापन](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/services/initialize.dart#L164-L183)

## 7. Query पैरामीटर पढ़ना

Query पैरामीटर किसी URL में `?` अक्षर के बाद भेजी जाने वाली अतिरिक्त जानकारियाँ होती हैं।

```text
/search?q=dart&page=2&limit=10
```

आप इन पैरामीटरों तक `request.url.queryParameters` के माध्यम से पहुँच सकते हैं।

```dart
handle: (request) async {
  if (request.url.path == 'search') {
    final params = request.url.queryParameters;

    final query = params['q'] ?? '';
    final page = int.tryParse(params['page'] ?? '') ?? 1;
    final limit = int.tryParse(params['limit'] ?? '') ?? 10;

    return Server.getPage(
      '/search',
      data: {
        'query': query,
        'page': page,
        'limit': limit,
      },
    );
  }

  return null;
},
```

इसके बाद हम संबंधित पेज में इस डेटा का उपयोग कर सकते हैं।

```dart
Page(
  path: '/search',
  builder: (data) => [
    .h1('Arama Sonuçları'),
    .p('Aranan kelime: ${data['query']}'),
    .p('Sayfa: ${data['page']}'),
    .p('Sonuç sınırı: ${data['limit']}'),
  ],
)
```

Query पैरामीटर `String` के रूप में प्राप्त होते हैं। संख्यात्मक मानों के साथ काम करते समय आपको टाइप रूपांतरण करना चाहिए और स्वीकार्य मान सीमाओं को अलग से सत्यापित करना चाहिए।

## 8. Server.reply के साथ JSON प्रतिक्रिया बनाना

आप Tutisella! के भीतर अपनी स्वयं की API सेवाएँ बना सकते हैं।

`Server.reply()` मेथड अपने को दिए गए `Map<String, dynamic>` ऑब्जेक्ट को JSON प्रारूप में बदलकर उपयुक्त HTTP हेडर के साथ क्लाइंट को भेजता है।

```dart
handle: (request) async {
  if (request.url.path == 'api/status' &&
      request.method == 'GET') {
    return Server.reply({
      'success': true,
      'message': 'Sunucu çalışıyor.',
      'version': '1.0.0',
    });
  }

  return null;
},
```

जब हम `/api/status` पते पर जाते हैं, तो हमें निम्नलिखित JSON प्रतिक्रिया मिलती है।

```json
{
  "success": true,
  "message": "Sunucu çalışıyor.",
  "version": "1.0.0"
}
```

आप HTTP स्टेटस कोड स्वयं भी निर्धारित कर सकते हैं।

```dart
return Server.reply(
  {
    'success': false,
    'error': 'Kitap bulunamadı.',
  },
  statusCode: 404,
);
```

`Server.reply()` डिफ़ॉल्ट रूप से `200` स्टेटस कोड का उपयोग करता है और निम्नलिखित HTTP हेडर बनाता है।

```http
Content-Type: application/json; charset=utf-8
Cache-Control: no-store
X-Content-Type-Options: nosniff
```

## 9. Server.read के साथ क्लाइंट से डेटा प्राप्त करना

Tutisella! क्लाइंट और सर्वर के बीच JSON-आधारित डेटा विनिमय करने के लिए एक-दूसरे के अनुकूल तीन मेथड प्रदान करता है।

| मेथड | कार्य वातावरण | भूमिका |
|---|---|---|
| `Client.send()` | क्लाइंट | सर्वर को डेटा भेजता है। |
| `Server.read()` | सर्वर | आने वाले अनुरोध को सत्यापित करता है और JSON डेटा पढ़ता है। |
| `Server.reply()` | सर्वर | क्लाइंट को JSON प्रतिक्रिया भेजता है। |

पिछले पुस्तक उदाहरण में बनाए गए `books` डेटा स्रोत का उपयोग करके आइए एक पुस्तक खोज सेवा तैयार करें।

### सर्वर पक्ष

```dart
handle: (request) async {
  if (request.url.path == 'api/books/find') {
    final body = await Server.read(request);

    if (body == null) return null;

    final id = body['id'];

    if (id is! String || id.isEmpty) {
      return Server.reply(
        {'error': 'Geçersiz kitap numarası.'},
        statusCode: 400,
      );
    }

    final book = books[id];

    if (book == null) {
      return Server.reply(
        {'error': 'Kitap bulunamadı.'},
        statusCode: 404,
      );
    }

    return Server.reply(book);
  }

  return null;
},
```

### क्लाइंट पक्ष

```dart
Block.button(
  text: 'Kitabı getir',
  onClick: (details) async {
    final result = await Client.send(
      '/api/books/find',
      {'id': '42'},
    );

    if (result == null) return;

    print(result['title']);
    print(result['author']);
  },
)
```

बटन पर क्लिक करने पर क्लाइंट सर्वर को एक `POST` अनुरोध भेजता है। सर्वर अनुरोध को सत्यापित करता है, संबंधित पुस्तक खोजता है और परिणाम JSON प्रारूप में लौटाता है।

```json
{
  "title": "Çalıkuşu",
  "author": "Reşat Nuri Güntekin"
}
```

इस प्रक्रिया के दौरान पेज को रीलोड करने की आवश्यकता नहीं होती।

जब अनुरोध विफल होता है या सर्वर कोई असफल HTTP स्टेटस कोड लौटाता है, तो `Client.send()` त्रुटि को लॉग करता है और `null` लौटाता है।

### Server.read कौन-सी जाँचें करता है?

`Server.read()` आने वाले डेटा को पढ़ने से पहले कई सत्यापन करता है।

| जाँच | डिफ़ॉल्ट व्यवहार |
|---|---|
| HTTP मेथड | केवल `POST` स्वीकार किया जाता है। |
| सामग्री प्रकार | `application/json` होना चाहिए। |
| Tutisella! अनुरोध हेडर | `X-Tutisella-Request: 1` की जाँच की जाती है। |
| अनुरोध स्रोत | Origin और same-origin जाँचें की जाती हैं। |
| अधिकतम डेटा आकार | 1 MiB |
| टाइमआउट | 10 सेकंड |
| डेटा संरचना | JSON ऑब्जेक्ट होना चाहिए। |

आप अपनी आवश्यकता के अनुसार कुछ पैरामीटर बदल सकते हैं।

```dart
final body = await Server.read(
  request,
  maxBytes: 524288,
  timeout: const Duration(seconds: 5),
);
```

जब सत्यापन विफल होता है, तो `Server.read()` का मान `null` होता है। Tutisella! संबंधित HTTP त्रुटि प्रतिक्रिया अपने आप तैयार कर देता है।

इसलिए पढ़ने की प्रक्रिया के बाद आपको निम्नलिखित जाँच करनी चाहिए।

```dart
if (body == null) return null;
```

ये जाँचें उपयोगकर्ता प्रमाणीकरण या प्राधिकरण प्रक्रियाओं का स्थान नहीं लेती हैं।

[सोर्स कोड देखें | Server.read और Server.reply](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/server.dart)

[सोर्स कोड देखें | Client.send](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/client_web.dart)

## 10. Handle पृष्ठभूमि में कैसे काम करता है?

हम Tutisella! सर्वर के सामान्य अनुरोध प्रसंस्करण क्रम को सरल बनाकर नीचे दिखाए अनुसार प्रदर्शित कर सकते हैं।

```text
HTTP İsteği
    │
    ├── Sağlık kontrolü
    │
    ├── İstek kuyruğu
    │
    ├── Oturum yönetimi
    │
    ├── Tutisella! dahili servisleri
    │
    ├── Server.dispatch()
    │       │
    │       └── handle(request)
    │               │
    │               ├── Response → Yanıtı gönder
    │               │
    │               └── null → Varsayılan işleyiş
    │
    ├── Yayın yapılandırma dosyaları
    │
    ├── /assets/
    │
    ├── /main.js
    │
    └── Sayfa eşleştirme ve HTML üretimi
```

फ़ाइल अपलोड, क्लाइंट लॉग और डेवलपमेंट वर्ज़न जाँच जैसी Tutisella! की आंतरिक सेवाओं का मूल्यांकन `handle` फ़ंक्शन से पहले किया जा सकता है।

एप्लिकेशन स्तर के अनुरोधों के प्रसंस्करण का प्रबंधन `Server.dispatch()` मेथड करता है।

यह मेथड Dart के [Zone](https://api.dart.dev/dart-async/Zone-class.html) तंत्र का उपयोग करके प्रत्येक अनुरोध के लिए एक विशिष्ट निष्पादन संदर्भ बनाता है।

इस प्रकार `Server.getPage()` और `Server.read()` जैसे स्टैटिक मेथड उस समय संसाधित हो रहे अनुरोध से संबंधित जानकारी तक पहुँच सकते हैं।

इसके अलावा जब `handle` के भीतर कोई अनहैंडल्ड त्रुटि होती है, तो `Server.dispatch()` त्रुटि को लॉग करता है और एक उपयुक्त HTTP त्रुटि प्रतिक्रिया बनाने का प्रयास करता है।

[सोर्स कोड देखें | Server.dispatch एल्गोरिदम](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/network/server.dart#L124-L156)

## 11. सर्वर कोड को व्यवस्थित करना

जैसे-जैसे आपका एप्लिकेशन बढ़ता है, सभी प्रक्रियाओं को सीधे `init()` के भीतर परिभाषित करना कोड की पठनीयता को कठिन बना सकता है।

आप `handle` फ़ंक्शन को एक अलग फ़ाइल में ले जा सकते हैं।

```text
bin/
├── my_app.dart
├── app.dart
├── server/
│   ├── handle.dart
│   ├── books.dart
│   └── authentication.dart
└── app/
    └── pages/
        ├── home.dart
        └── books.dart
```

### server/handle.dart

```dart
import 'package:tutisella/tutisella.dart';

Future<Response?> handleRequest(Request request) async {
  final path = request.url.path;

  if (path == 'api/status') {
    return Server.reply({
      'online': true,
    });
  }

  return null;
}
```

### my_app.dart

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';
import 'server/handle.dart';

void main() {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
    handle: handleRequest,
  );
}
```

इस प्रकार आप सर्वर प्रक्रियाओं और उपयोगकर्ता इंटरफ़ेस को अलग-अलग फ़ाइलों में प्रबंधित कर सकते हैं।

## 12. सुरक्षा की दृष्टि से ध्यान देने योग्य बातें

`handle` फ़ंक्शन सर्वर पक्ष पर चलता है। इसलिए डेटाबेस कनेक्शन, निजी API कुंजियाँ, प्रमाणीकरण और प्राधिकरण प्रक्रियाएँ यहाँ या केवल सर्वर द्वारा उपयोग की जाने वाली फ़ाइलों में की जा सकती हैं।

हालांकि आपको यह नहीं भूलना चाहिए कि क्लाइंट को भेजा गया सारा डेटा उपयोगकर्ता द्वारा देखा जा सकता है।

उदाहरण के लिए निम्नलिखित उपयोग सुरक्षित नहीं है।

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': 'JeaFriday',
    'password': 'gizli-parola',
    'apiKey': 'gizli-api-anahtari',
  },
);
```

Tutisella! पेज को भेजे गए डेटा को JSON प्रारूप में बदलता है, Base64 से एनकोड करता है और बनाए गए HTML दस्तावेज़ में जोड़ता है।

Base64 कोई एन्क्रिप्शन विधि नहीं है। इंटरफ़ेस में न दिखाया गया डेटा भी उपयोगकर्ता द्वारा पढ़ा जा सकता है।

आपको केवल वही जानकारी भेजनी चाहिए जिसकी क्लाइंट को आवश्यकता है।

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': 'JeaFriday',
  },
);
```

इसके अलावा आपको निम्नलिखित नियमों पर भी ध्यान देना चाहिए।

- क्लाइंट से आने वाले सभी डेटा को सर्वर पक्ष पर सत्यापित करें।
- संबंधित कार्य को करने के लिए उपयोगकर्ता की अनुमति की जाँच करें।
- संवेदनशील जानकारी `Server.reply()` या `Server.getPage()` के माध्यम से न भेजें।
- सर्वर-विशिष्ट फ़ाइलों को `app.dart` के भीतर से इम्पोर्ट न करें।
- उपयोगकर्ता को सीधे डेटाबेस त्रुटियाँ या आंतरिक त्रुटि विवरण न दिखाएँ।

Tutisella! में बिल्ड के समय सर्वर और क्लाइंट निर्भरताओं की जाँच करने वाला एक तंत्र भी है।

[सोर्स कोड देखें | निर्भरता जाँच](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/dependency_check.dart)

## सारांश

`handle` आपको अपने Tutisella! एप्लिकेशन के HTTP अनुरोधों को प्रोग्रामेटिक रूप से प्रबंधित करने की सुविधा देता है।

| आवश्यकता | उपयोग किया जा सकने वाला तरीका |
|---|---|
| अनुरोध का पता जानना | `request.url.path` |
| पते के भाग प्राप्त करना | `request.url.pathSegments` |
| Query पैरामीटर पढ़ना | `request.url.queryParameters` |
| HTTP मेथड जानना | `request.method` |
| टेक्स्ट प्रतिक्रिया लौटाना | `Response.ok()` |
| पेज बनाना | `Server.getPage()` |
| JSON डेटा पढ़ना | `Server.read()` |
| JSON प्रतिक्रिया लौटाना | `Server.reply()` |
| दूसरे पते पर रीडायरेक्ट करना | `Response.found()` |
| डिफ़ॉल्ट व्यवहार जारी रखना | `return null` |

इस संरचना के साथ आप एक ही Tutisella! एप्लिकेशन के भीतर डायनामिक वेब पेज बना सकते हैं, डेटाबेस संचालन कर सकते हैं और अपनी स्वयं की HTTP API सेवाएँ विकसित कर सकते हैं।
