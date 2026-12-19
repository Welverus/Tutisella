# Handle ile Yakalama

Bir internet sitesini ziyaret ettiğinde tarayıcın, ilgili sunucuya bir HTTP isteği gönderir. Sunucu bu isteği değerlendirir ve geriye bir HTTP yanıtı döndürür.

Bu yanıt bir HTML belgesi, JSON verisi, görsel, dosya veya doğrudan bir metin olabilir.

Tutisella! içerisinde bir `Page` tanımladığında, gelen isteklerin değerlendirilmesi ve ilgili HTML belgesinin oluşturulması gibi işlemler otomatik olarak gerçekleştirilir.

Ancak bazı durumlarda sayfa oluşturulmadan önce veritabanından bilgi almak, kullanıcının yetkilerini kontrol etmek veya doğrudan bir API yanıtı döndürmek isteyebilirsin.

Bu işlemleri `handle` fonksiyonuyla gerçekleştirebilirsin.

## 1. Handle nedir?

`handle`, Tutisella! sunucusuna gelen HTTP isteklerini uygulama düzeyinde işleyebilmeni sağlayan bir fonksiyondur.

Uygulamanı başlatırken `Tutisella().init()` metoduna parametre olarak verilir.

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

Bu örnekte `handle` fonksiyonuna ulaşan her isteğin adresini sunucu konsoluna yazdırıyoruz.

Tarayıcından `http://localhost:8884/about` adresini ziyaret ettiğinde konsolda aşağıdakine benzer bir çıktı görebilirsin.

```text
about
main.js
```

Bir web sayfasını ziyaret ettiğinde tarayıcının birden fazla HTTP isteği gönderebileceğini unutma. JavaScript dosyaları, görseller ve diğer kaynaklar ayrı HTTP istekleriyle alınabilir.

### Handle fonksiyonunun tanımı

Tutisella! kaynak kodunda `handle` aşağıdaki şekilde tanımlanmıştır.

```dart
FutureOr<Response?> Function(Request request)? handle
```

Bu tanımdan dört önemli sonuç çıkarabiliriz.

- `handle` kullanımı isteğe bağlıdır.
- Parametre olarak bir `Request` nesnesi alır.
- Senkron veya asenkron çalışabilir.
- Geriye bir `Response` nesnesi veya `null` döndürebilir.

[Kaynak kodu incele | Tutisella! sunucu yapılandırması](https://github.com/Welverus/Tutisella/blob/main/lib/src/services/initialize.dart)

## 2. Request ve Response

Tutisella!, HTTP isteklerinin ve yanıtlarının yönetiminde Dart ekosisteminde bulunan [Shelf](https://pub.dev/packages/shelf) paketinden yararlanır.

Bu nedenle `Request` ve `Response` sınıflarını doğrudan Tutisella! üzerinden kullanabilirsin.

### Request

`Request`, istemciden sunucuya gönderilen HTTP isteğini temsil eder.

Aşağıdaki adresin ziyaret edildiğini düşünelim.

```text
http://localhost:8884/books/42?lang=tr&view=detail
```

Bu isteğe ait çeşitli bilgilere aşağıdaki şekilde erişebiliriz.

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

| Özellik | Örnek değer |
|---|---|
| `request.method` | `GET` |
| `request.url.path` | `books/42` |
| `request.url.pathSegments` | `[books, 42]` |
| `request.url.queryParameters` | `{lang: tr, view: detail}` |
| `request.requestedUri` | `http://localhost:8884/books/42?lang=tr&view=detail` |
| `request.headers` | HTTP istek başlıkları |

Burada özellikle dikkat etmen gereken bir ayrıntı bulunmaktadır.

`request.url.path` değeri `/` karakteriyle başlamaz. `Page` sınıfında kullandığımız `path` değeri ise `/` karakteriyle başlar.

```dart
// Request
request.url.path == 'books/42'

// Page
Page(path: '/books/42')
```

Ana sayfaya yapılan bir istekte `request.url.path` boş bir `String` olacaktır.

[Dart Shelf | Request dokümantasyonu](https://pub.dev/documentation/shelf/latest/shelf/Request-class.html)

### Response

`Response`, sunucunun istemciye göndereceği HTTP yanıtını temsil eder.

Basit bir örnek oluşturalım.

```dart
handle: (request) async {
  if (request.url.path == 'hello') {
    return Response.ok('Merhaba Dünya!');
  }

  return null;
},
```

Artık `http://localhost:8884/hello` adresini ziyaret ettiğinde aşağıdaki metinle karşılaşırsın.

```text
Merhaba Dünya!
```

Bu işlem için herhangi bir `Page` tanımlamamız gerekmedi.

`Response` sınıfı farklı HTTP durum kodlarına karşılık gelen çeşitli kurucu metotlar sunar.

| Kullanım | HTTP kodu | Açıklama |
|---|---|---|
| `Response.ok()` | `200` | İstek başarıyla işlendi. |
| `Response.movedPermanently()` | `301` | Kaynak kalıcı olarak taşındı. |
| `Response.found()` | `302` | İstemci başka bir adrese yönlendirilir. |
| `Response.badRequest()` | `400` | Geçersiz istek. |
| `Response.forbidden()` | `403` | Erişim izni bulunmuyor. |
| `Response.notFound()` | `404` | Kaynak bulunamadı. |
| `Response.internalServerError()` | `500` | Sunucu içerisinde bir hata oluştu. |

Özel bir HTTP yanıtı da oluşturabilirsin.

```dart
return Response(
  201,
  body: 'Kayıt başarıyla oluşturuldu.',
  headers: {
    'Content-Type': 'text/plain; charset=utf-8',
  },
);
```

[Dart Shelf | Response dokümantasyonu](https://pub.dev/documentation/shelf/latest/shelf/Response-class.html)

## 3. Return null ne anlama geliyor?

`handle` fonksiyonunun çalışma prensibini anlayabilmek için `return null` ifadesinin görevini kavramamız gerekir.

```dart
handle: (request) async {
  if (request.url.path == 'hello') {
    return Response.ok('Merhaba!');
  }

  return null;
},
```

Bu örnekte `/hello` adresine gönderilen isteği kendimiz yanıtlıyoruz. Diğer isteklerin işlenmesini ise Tutisella!'ya bırakıyoruz.

| Döndürülen değer | Davranış |
|---|---|
| `Response` | Hazırlanan HTTP yanıtı istemciye gönderilir. |
| `Server.getPage()` | İlgili sayfa oluşturularak HTTP yanıtı döndürülür. |
| `Server.reply()` | JSON biçiminde bir HTTP yanıtı döndürülür. |
| `null` | Normal HTTP istekleri için Tutisella!'nın varsayılan işleyişi devam eder. |

Örneğin aşağıdaki kullanım uygulamanın çalışmasını engelleyebilir.

```dart
handle: (request) async {
  if (request.url.path == 'hello') {
    return Response.ok('Merhaba!');
  }

  return Response.notFound('Bulunamadı.');
},
```

Çünkü `/hello` dışındaki bütün adreslere `404` yanıtı göndermiş olduk. Buna kayıtlı sayfalarımız, `/main.js` dosyası ve `/assets/` üzerinden sunulan kaynaklarımız da dahildir.

Özel olarak işlemediğin istekler için genellikle `return null` kullanmalısın.

> `Client.send()` üzerinden gönderilen ve karşılığı bulunamayan özel Tutisella! isteklerinde sunucu otomatik olarak `404` durum koduyla bir JSON hata yanıtı oluşturur.

## 4. HTTP yöntemlerini kontrol etmek

Bir HTTP isteğini değerlendirirken adresin yanında isteğin hangi yöntemle gönderildiğini de kontrol edebiliriz.

| HTTP yöntemi | Genel kullanım amacı |
|---|---|
| `GET` | Bir kaynağı okumak |
| `POST` | Veri göndermek veya yeni bir kaynak oluşturmak |
| `PUT` | Bir kaynağı bütünüyle güncellemek |
| `PATCH` | Bir kaynağı kısmen güncellemek |
| `DELETE` | Bir kaynağı silmek |
| `HEAD` | Kaynağın yanıt başlıklarını almak |

Aynı adres üzerinden farklı işlemler gerçekleştirmek mümkündür.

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

Bu örnekte `/api/books` adresi yalnızca `GET` ve `POST` yöntemlerini kabul etmektedir.

Desteklenmeyen bir yöntem kullanıldığında `405 Method Not Allowed` yanıtı gönderilir.

## 5. Server.getPage ile sayfa döndürmek

Bir kitap detay sayfası oluşturmak istediğimizi düşünelim.

Kullanıcı `/books/42` adresini ziyaret ettiğinde sunucunun ilgili kitabı bulmasını ve kitap bilgilerini kullanarak bir sayfa oluşturmasını istiyoruz.

Öncelikle `app.dart` içerisinde sayfamızı tanımlayalım.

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

Şimdi uygulamamızı başlattığımız dosyada örnek bir veri kaynağı oluşturalım.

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

Artık `/books/42` adresini ziyaret ettiğimizde aşağıdaki içerik oluşturulacaktır.

```text
Çalıkuşu
Reşat Nuri Güntekin
Kitap numarası: 42
```

### Arka planda ne gerçekleşti?

1. Tarayıcı `/books/42` adresine bir HTTP isteği gönderdi.
2. `handle` fonksiyonu isteğin adresini değerlendirdi.
3. `pathSegments` üzerinden `42` değeri elde edildi.
4. Veri kaynağından ilgili kitap bulundu.
5. `Server.getPage()` metoduna kitap bilgileri aktarıldı.
6. Tutisella! `/books/:id` sayfasını buldu.
7. Sayfanın `builder` fonksiyonu çalıştırıldı.
8. Oluşturulan HTML belgesi tarayıcıya gönderildi.

Bu işlemler sonucunda `builder` fonksiyonunun aldığı `data` nesnesi aşağıdaki yapıya sahip olur.

```json
{
  "title": "Çalıkuşu",
  "author": "Reşat Nuri Güntekin",
  "routeParams": {
    "id": "42"
  }
}
```

`title` ve `author` değerlerini biz gönderdik. `routeParams` alanı ise Tutisella! tarafından dinamik sayfa adresinden otomatik olarak oluşturuldu.

Gerçek bir uygulamada örneğimizdeki `books` değişkeninin yerine bir veritabanı, dosya sistemi veya harici servis kullanabilirsin.

[Kaynak kodu incele | Server.getPage](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/server.dart)

[Kaynak kodu incele | Sayfanın oluşturulması](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart)

## 6. Sayfa döndürmek ve yönlendirme yapmak

`Server.getPage()` kullanırken dikkat etmen gereken önemli bir kural bulunmaktadır.

Tutisella!, gelen isteğin adresiyle oluşturulmak istenen sayfanın adresinin eşleşmesini zorunlu tutar.

Örneğin `/books/42` adresine gelen bir istek için aşağıdaki kullanım doğrudur.

```dart
return Server.getPage(
  '/books/42',
  data: book,
);
```

Ancak aşağıdaki kullanımlar adres uyuşmazlığına neden olur.

```dart
return Server.getPage('/books/:id');
```

```dart
return Server.getPage('/404');
```

Bu durumda Tutisella! `400` durum koduyla yanıt döndürür.

Dinamik adresler üzerinde çalışırken mevcut istek yolunu kullanabilirsin.

```dart
return Server.getPage(
  '/${request.url.path}',
  data: book,
);
```

Kullanıcıyı gerçekten başka bir adrese yönlendirmek istiyorsan HTTP yönlendirmelerinden yararlanabilirsin.

```dart
handle: (request) async {
  if (request.url.path == 'old-profile') {
    return Response.found('/profile');
  }

  return null;
},
```

Tarayıcı `302` yanıtını aldıktan sonra `/profile` adresine yeni bir istek gönderir.

[Kaynak kodu incele | Sayfa adresi doğrulaması](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/services/initialize.dart#L164-L183)

## 7. Query parametrelerini okumak

Query parametreleri, bir URL içerisinde `?` karakterinden sonra gönderilen ek bilgilerdir.

```text
/search?q=dart&page=2&limit=10
```

Bu parametrelere `request.url.queryParameters` üzerinden erişebilirsin.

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

Ardından ilgili sayfada bu verileri kullanabiliriz.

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

Query parametreleri `String` olarak elde edilir. Sayısal değerlerle çalışırken tür dönüşümü yapmalı ve kabul edilebilir değer aralıklarını ayrıca doğrulamalısın.

## 8. Server.reply ile JSON yanıtı oluşturmak

Tutisella! içerisinde kendi API servislerini oluşturabilirsin.

`Server.reply()` metodu, kendisine verilen `Map<String, dynamic>` nesnesini JSON biçimine dönüştürerek uygun HTTP başlıklarıyla birlikte istemciye gönderir.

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

`/api/status` adresini ziyaret ettiğimizde aşağıdaki JSON yanıtını alırız.

```json
{
  "success": true,
  "message": "Sunucu çalışıyor.",
  "version": "1.0.0"
}
```

HTTP durum kodunu kendin de belirleyebilirsin.

```dart
return Server.reply(
  {
    'success': false,
    'error': 'Kitap bulunamadı.',
  },
  statusCode: 404,
);
```

`Server.reply()` varsayılan olarak `200` durum kodunu kullanır ve aşağıdaki HTTP başlıklarını oluşturur.

```http
Content-Type: application/json; charset=utf-8
Cache-Control: no-store
X-Content-Type-Options: nosniff
```

## 9. Server.read ile istemciden veri almak

Tutisella!, istemci ve sunucu arasında JSON tabanlı veri alışverişi gerçekleştirebilmek için birbirleriyle uyumlu üç metot sunar.

| Metot | Çalışma ortamı | Görevi |
|---|---|---|
| `Client.send()` | İstemci | Sunucuya veri gönderir. |
| `Server.read()` | Sunucu | Gelen isteği doğrular ve JSON verisini okur. |
| `Server.reply()` | Sunucu | İstemciye JSON yanıtı gönderir. |

Önceki kitap örneğimizde oluşturduğumuz `books` veri kaynağını kullanarak bir kitap sorgulama servisi hazırlayalım.

### Sunucu tarafı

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

### İstemci tarafı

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

Butona tıklandığında istemci sunucuya bir `POST` isteği gönderir. Sunucu isteği doğrular, ilgili kitabı bulur ve sonucunu JSON biçiminde döndürür.

```json
{
  "title": "Çalıkuşu",
  "author": "Reşat Nuri Güntekin"
}
```

Bu işlem sırasında sayfanın yeniden yüklenmesi gerekmez.

İstek başarısız olduğunda veya sunucu başarılı olmayan bir HTTP durum kodu döndürdüğünde `Client.send()` hatayı kaydeder ve `null` döndürür.

### Server.read hangi kontrolleri gerçekleştirir?

`Server.read()` gelen veriyi okumadan önce çeşitli doğrulamalar gerçekleştirir.

| Kontrol | Varsayılan davranış |
|---|---|
| HTTP yöntemi | Yalnızca `POST` kabul edilir. |
| İçerik türü | `application/json` olmalıdır. |
| Tutisella! istek başlığı | `X-Tutisella-Request: 1` aranır. |
| İstek kaynağı | Kaynak ve aynı köken kontrolleri gerçekleştirilir. |
| Maksimum veri boyutu | 1 MiB |
| Zaman aşımı | 10 saniye |
| Veri yapısı | JSON nesnesi olmalıdır. |

Bazı parametreleri ihtiyacına göre değiştirebilirsin.

```dart
final body = await Server.read(
  request,
  maxBytes: 524288,
  timeout: const Duration(seconds: 5),
);
```

Doğrulama başarısız olduğunda `Server.read()` değeri `null` olur. Tutisella! ilgili HTTP hata yanıtını otomatik olarak hazırlar.

Bu nedenle okuma işleminden sonra aşağıdaki kontrolü yapmalısın.

```dart
if (body == null) return null;
```

Bu kontroller kullanıcı kimlik doğrulaması veya yetkilendirme işlemlerinin yerini tutmaz.

[Kaynak kodu incele | Server.read ve Server.reply](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/server.dart)

[Kaynak kodu incele | Client.send](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/client_web.dart)

## 10. Handle arka planda nasıl çalışıyor?

Tutisella! sunucusunun genel istek işleme sırasını sadeleştirerek aşağıdaki şekilde gösterebiliriz.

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

Tutisella!'nın dosya yükleme, istemci günlükleri ve geliştirme sürümü kontrolü gibi dahili servisleri `handle` fonksiyonundan önce değerlendirilebilir.

Uygulama düzeyindeki isteklerin işlenmesini ise `Server.dispatch()` metodu yönetir.

Bu metot, Dart'ın [Zone](https://api.dart.dev/dart-async/Zone-class.html) mekanizmasından yararlanarak her isteğe özgü bir çalışma bağlamı oluşturur.

Böylece `Server.getPage()` ve `Server.read()` gibi statik metotlar, o anda işlenmekte olan isteğe ait bilgilere erişebilir.

Ayrıca `handle` içerisinde yakalanmayan bir hata oluştuğunda `Server.dispatch()` hatayı kaydeder ve uygun bir HTTP hata yanıtı oluşturmaya çalışır.

[Kaynak kodu incele | Server.dispatch algoritması](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/network/server.dart#L124-L156)

## 11. Sunucu kodlarını düzenlemek

Uygulaman büyüdükçe bütün işlemleri doğrudan `init()` içerisinde tanımlamak kodun okunabilirliğini zorlaştırabilir.

`handle` fonksiyonunu ayrı bir dosyaya taşıyabilirsin.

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

Böylece sunucu işlemlerini ve kullanıcı arayüzünü farklı dosyalarda yönetebilirsin.

## 12. Güvenlik açısından dikkat edilmesi gerekenler

`handle` fonksiyonu sunucu tarafında çalışır. Bu nedenle veritabanı bağlantıları, özel API anahtarları, kimlik doğrulama ve yetkilendirme işlemleri burada veya yalnızca sunucu tarafından kullanılan dosyalarda gerçekleştirilebilir.

Ancak istemciye gönderdiğin bütün verilerin kullanıcı tarafından incelenebileceğini unutmamalısın.

Örneğin aşağıdaki kullanım güvenli değildir.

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

Tutisella!, sayfaya aktarılan verileri JSON biçimine dönüştürür, Base64 ile kodlar ve oluşturulan HTML belgesine ekler.

Base64 bir şifreleme yöntemi değildir. Arayüz içerisinde görüntülemediğin bir veri dahi kullanıcı tarafından okunabilir.

Yalnızca istemcinin ihtiyaç duyduğu bilgileri göndermelisin.

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': 'JeaFriday',
  },
);
```

Ayrıca aşağıdaki kurallara dikkat etmelisin.

- İstemciden gelen bütün verileri sunucu tarafında doğrula.
- Kullanıcının ilgili işlemi gerçekleştirme yetkisini kontrol et.
- Hassas bilgileri `Server.reply()` veya `Server.getPage()` üzerinden gönderme.
- Sunucuya özel dosyaları `app.dart` içerisinden içe aktarma.
- Kullanıcıya doğrudan veritabanı hatalarını veya dahili hata ayrıntılarını gösterme.

Tutisella!, derleme sırasında sunucu ve istemci bağımlılıklarını denetleyen bir mekanizmaya da sahiptir.

[Kaynak kodu incele | Bağımlılık denetimi](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/dependency_check.dart)

## Özet

`handle`, Tutisella! uygulamanın HTTP isteklerini programatik olarak yönetmeni sağlar.

| İhtiyaç | Kullanılabilecek yöntem |
|---|---|
| İstek adresini öğrenmek | `request.url.path` |
| Adres parçalarını almak | `request.url.pathSegments` |
| Query parametrelerini okumak | `request.url.queryParameters` |
| HTTP yöntemini öğrenmek | `request.method` |
| Metin yanıtı döndürmek | `Response.ok()` |
| Sayfa oluşturmak | `Server.getPage()` |
| JSON verisi okumak | `Server.read()` |
| JSON yanıtı döndürmek | `Server.reply()` |
| Başka bir adrese yönlendirmek | `Response.found()` |
| Varsayılan işleyişi sürdürmek | `return null` |

Bu yapıyla aynı Tutisella! uygulaması içerisinde dinamik web sayfaları oluşturabilir, veritabanı işlemleri gerçekleştirebilir ve kendi HTTP API servislerini geliştirebilirsin.