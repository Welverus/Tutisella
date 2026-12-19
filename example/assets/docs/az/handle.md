# Handle ilə Tutma

Bir internet saytını ziyarət etdikdə brauzerin müvafiq serverə HTTP sorğusu göndərir. Server bu sorğunu qiymətləndirir və geriyə HTTP cavabı qaytarır.

Bu cavab HTML sənədi, JSON məlumatı, şəkil, fayl və ya birbaşa mətn ola bilər.

Tutisella! daxilində `Page` təyin etdikdə gələn sorğuların qiymətləndirilməsi və müvafiq HTML sənədinin yaradılması kimi əməliyyatlar avtomatik olaraq yerinə yetirilir.

Lakin bəzi hallarda səhifə yaradılmazdan əvvəl verilənlər bazasından məlumat almaq, istifadəçinin səlahiyyətlərini yoxlamaq və ya birbaşa API cavabı qaytarmaq istəyə bilərsən.

Bu əməliyyatları `handle` funksiyası ilə həyata keçirə bilərsən.

## 1. Handle nədir?

`handle`, Tutisella! serverinə gələn HTTP sorğularını tətbiq səviyyəsində emal etməyə imkan verən funksiyadır.

Tətbiqini işə salarkən `Tutisella().init()` metoduna parametr kimi ötürülür.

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

Bu nümunədə `handle` funksiyasına çatan hər sorğunun ünvanını server konsoluna yazdırırıq.

Brauzerindən `http://localhost:8884/about` ünvanını ziyarət etdikdə konsolda aşağıdakına bənzər çıxış görə bilərsən.

```text
about
main.js
```

Bir veb səhifəni ziyarət etdikdə brauzerin birdən çox HTTP sorğusu göndərə biləcəyini unutma. JavaScript faylları, şəkillər və digər resurslar ayrı HTTP sorğuları ilə alına bilər.

### Handle funksiyasının tərifi

Tutisella! mənbə kodunda `handle` aşağıdakı şəkildə təyin edilmişdir.

```dart
FutureOr<Response?> Function(Request request)? handle
```

Bu tərifdən dörd vacib nəticə çıxara bilərik.

- `handle` istifadəsi isteğe bağlıdır.
- Parametr kimi `Request` obyekti qəbul edir.
- Sinxron və ya asinxron işləyə bilər.
- Geriyə `Response` obyekti və ya `null` qaytara bilər.

[Mənbə koduna bax | Tutisella! server konfiqurasiyası](https://github.com/Welverus/Tutisella/blob/main/lib/src/services/initialize.dart)

## 2. Request və Response

Tutisella! HTTP sorğularının və cavablarının idarə olunmasında Dart ekosistemində yerləşən [Shelf](https://pub.dev/packages/shelf) paketindən istifadə edir.

Bu səbəbdən `Request` və `Response` siniflərini birbaşa Tutisella! üzərindən istifadə edə bilərsən.

### Request

`Request` müştəridən serverə göndərilən HTTP sorğusunu təmsil edir.

Aşağıdakı ünvanın ziyarət edildiyini düşünək.

```text
http://localhost:8884/books/42?lang=tr&view=detail
```

Bu sorğuya aid müxtəlif məlumatlara aşağıdakı şəkildə çıxış əldə edə bilərik.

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

| Xüsusiyyət | Nümunə dəyər |
|---|---|
| `request.method` | `GET` |
| `request.url.path` | `books/42` |
| `request.url.pathSegments` | `[books, 42]` |
| `request.url.queryParameters` | `{lang: tr, view: detail}` |
| `request.requestedUri` | `http://localhost:8884/books/42?lang=tr&view=detail` |
| `request.headers` | HTTP sorğu başlıqları |

Burada xüsusilə diqqət etməli olduğun bir detal var.

`request.url.path` dəyəri `/` simvolu ilə başlamır. `Page` sinfində istifadə etdiyimiz `path` dəyəri isə `/` simvolu ilə başlayır.

```dart
// Request
request.url.path == 'books/42'

// Page
Page(path: '/books/42')
```

Əsas səhifəyə edilən sorğuda `request.url.path` boş `String` olacaq.

[Dart Shelf | Request sənədləri](https://pub.dev/documentation/shelf/latest/shelf/Request-class.html)

### Response

`Response` serverin müştəriyə göndərəcəyi HTTP cavabını təmsil edir.

Sadə bir nümunə yaradaq.

```dart
handle: (request) async {
  if (request.url.path == 'hello') {
    return Response.ok('Salam Dünya!');
  }

  return null;
},
```

Artıq `http://localhost:8884/hello` ünvanını ziyarət etdikdə aşağıdakı mətnlə qarşılaşacaqsan.

```text
Salam Dünya!
```

Bu əməliyyat üçün hər hansı `Page` təyin etməyimizə ehtiyac qalmadı.

`Response` sinfi müxtəlif HTTP status kodlarına uyğun gələn müxtəlif konstruktor metodlar təqdim edir.

| İstifadə | HTTP kodu | İzah |
|---|---|---|
| `Response.ok()` | `200` | Sorğu uğurla emal edildi. |
| `Response.movedPermanently()` | `301` | Resurs daimi olaraq köçürüldü. |
| `Response.found()` | `302` | Müştəri başqa ünvana yönləndirilir. |
| `Response.badRequest()` | `400` | Etibarsız sorğu. |
| `Response.forbidden()` | `403` | Giriş icazəsi yoxdur. |
| `Response.notFound()` | `404` | Resurs tapılmadı. |
| `Response.internalServerError()` | `500` | Server daxilində xəta baş verdi. |

Xüsusi HTTP cavabı da yarada bilərsən.

```dart
return Response(
  201,
  body: 'Qeyd uğurla yaradıldı.',
  headers: {
    'Content-Type': 'text/plain; charset=utf-8',
  },
);
```

[Dart Shelf | Response sənədləri](https://pub.dev/documentation/shelf/latest/shelf/Response-class.html)

## 3. Return null nə deməkdir?

`handle` funksiyasının işləmə prinsipini anlamaq üçün `return null` ifadəsinin vəzifəsini qavramalıyıq.

```dart
handle: (request) async {
  if (request.url.path == 'hello') {
    return Response.ok('Salam!');
  }

  return null;
},
```

Bu nümunədə `/hello` ünvanına göndərilən sorğunu özümüz cavablandırırıq. Digər sorğuların emalını isə Tutisella!-ya buraxırıq.

| Qaytarılan dəyər | Davranış |
|---|---|
| `Response` | Hazırlanan HTTP cavabı müştəriyə göndərilir. |
| `Server.getPage()` | Müvafiq səhifə yaradılaraq HTTP cavabı qaytarılır. |
| `Server.reply()` | JSON formatında HTTP cavabı qaytarılır. |
| `null` | Normal HTTP sorğuları üçün Tutisella!-nın susmaya görə işləməsi davam edir. |

Məsələn, aşağıdakı istifadə tətbiqin işləməsinə mane ola bilər.

```dart
handle: (request) async {
  if (request.url.path == 'hello') {
    return Response.ok('Salam!');
  }

  return Response.notFound('Tapılmadı.');
},
```

Çünki `/hello` xaricindəki bütün ünvanlara `404` cavabı göndərmiş olduq. Buna qeydiyyatda olan səhifələrimiz, `/main.js` faylı və `/assets/` üzərindən təqdim edilən resurslarımız da daxildir.

Xüsusi olaraq emal etmədiyin sorğular üçün adətən `return null` istifadə etməlisən.

> `Client.send()` üzərindən göndərilən və qarşılığı tapılmayan xüsusi Tutisella! sorğularında server avtomatik olaraq `404` status kodu ilə JSON xəta cavabı yaradır.

## 4. HTTP metodlarını yoxlamaq

HTTP sorğusunu qiymətləndirərkən ünvanla yanaşı sorğunun hansı metodla göndərildiyini də yoxlaya bilərik.

| HTTP metodu | Ümumi istifadə məqsədi |
|---|---|
| `GET` | Resursu oxumaq |
| `POST` | Məlumat göndərmək və ya yeni resurs yaratmaq |
| `PUT` | Resursu tamamilə yeniləmək |
| `PATCH` | Resursu qismən yeniləmək |
| `DELETE` | Resursu silmək |
| `HEAD` | Resursun cavab başlıqlarını almaq |

Eyni ünvan üzərindən fərqli əməliyyatlar həyata keçirmək mümkündür.

```dart
handle: (request) async {
  if (request.url.path == 'api/books') {
    switch (request.method) {
      case 'GET':
        return Response.ok('Kitablar siyahıya alındı.');

      case 'POST':
        return Response.ok('Kitab əlavə etmə sorğusu qəbul edildi.');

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

Bu nümunədə `/api/books` ünvanı yalnız `GET` və `POST` metodlarını qəbul edir.

Dəstəklənməyən bir metod istifadə edildikdə `405 Method Not Allowed` cavabı göndərilir.

## 5. Server.getPage ilə səhifə qaytarmaq

Kitab detalları səhifəsi yaratmaq istədiyimizi düşünək.

İstifadəçi `/books/42` ünvanını ziyarət etdikdə serverin müvafiq kitabı tapmasını və kitab məlumatlarından istifadə edərək səhifə yaratmasını istəyirik.

Əvvəlcə `app.dart` daxilində səhifəmizi təyin edək.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/books/:id',
    builder: (data) {
      return [
        .h1(data['title'] as String),
        .p(data['author'] as String),
        .p('Kitab nömrəsi: ${data['routeParams']['id']}'),
      ];
    },
  ),
];
```

İndi tətbiqimizi işə saldığımız faylda nümunə bir məlumat mənbəyi yaradaq.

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
          return Response.notFound('Kitab tapılmadı.');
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

Artıq `/books/42` ünvanını ziyarət etdikdə aşağıdakı məzmun yaradılacaq.

```text
Çalıkuşu
Reşat Nuri Güntekin
Kitab nömrəsi: 42
```

### Arxa planda nə baş verdi?

1. Brauzer `/books/42` ünvanına HTTP sorğusu göndərdi.
2. `handle` funksiyası sorğunun ünvanını qiymətləndirdi.
3. `pathSegments` üzərindən `42` dəyəri əldə edildi.
4. Məlumat mənbəyindən müvafiq kitab tapıldı.
5. `Server.getPage()` metoduna kitab məlumatları ötürüldü.
6. Tutisella! `/books/:id` səhifəsini tapdı.
7. Səhifənin `builder` funksiyası işə salındı.
8. Yaradılan HTML sənədi brauzerə göndərildi.

Bu əməliyyatlar nəticəsində `builder` funksiyasının aldığı `data` obyekti aşağıdakı struktura malik olur.

```json
{
  "title": "Çalıkuşu",
  "author": "Reşat Nuri Güntekin",
  "routeParams": {
    "id": "42"
  }
}
```

`title` və `author` dəyərlərini biz göndərdik. `routeParams` sahəsi isə Tutisella! tərəfindən dinamik səhifə ünvanından avtomatik olaraq yaradıldı.

Real tətbiqdə nümunəmizdəki `books` dəyişəninin yerinə verilənlər bazası, fayl sistemi və ya xarici xidmət istifadə edə bilərsən.

[Mənbə koduna bax | Server.getPage](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/server.dart)

[Mənbə koduna bax | Səhifənin yaradılması](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart)

## 6. Səhifə qaytarmaq və yönləndirmə etmək

`Server.getPage()` istifadə edərkən diqqət etməli olduğun vacib bir qayda var.

Tutisella! gələn sorğunun ünvanı ilə yaradılmaq istənən səhifənin ünvanının uyğunlaşmasını məcburi edir.

Məsələn, `/books/42` ünvanına gələn sorğu üçün aşağıdakı istifadə doğrudur.

```dart
return Server.getPage(
  '/books/42',
  data: book,
);
```

Lakin aşağıdakı istifadələr ünvan uyğunsuzluğuna səbəb olur.

```dart
return Server.getPage('/books/:id');
```

```dart
return Server.getPage('/404');
```

Bu halda Tutisella! `400` status kodu ilə cavab qaytarır.

Dinamik ünvanlar üzərində işləyərkən mövcud sorğu yolunu istifadə edə bilərsən.

```dart
return Server.getPage(
  '/${request.url.path}',
  data: book,
);
```

İstifadəçini həqiqətən başqa ünvana yönləndirmək istəyirsənsə, HTTP yönləndirmələrindən yararlana bilərsən.

```dart
handle: (request) async {
  if (request.url.path == 'old-profile') {
    return Response.found('/profile');
  }

  return null;
},
```

Brauzer `302` cavabını aldıqdan sonra `/profile` ünvanına yeni sorğu göndərir.

[Mənbə koduna bax | Səhifə ünvanı doğrulaması](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/services/initialize.dart#L164-L183)

## 7. Query parametrlərini oxumaq

Query parametrləri bir URL daxilində `?` simvolundan sonra göndərilən əlavə məlumatlardır.

```text
/search?q=dart&page=2&limit=10
```

Bu parametrlərə `request.url.queryParameters` üzərindən çıxış əldə edə bilərsən.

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

Daha sonra müvafiq səhifədə bu məlumatları istifadə edə bilərik.

```dart
Page(
  path: '/search',
  builder: (data) => [
    .h1('Axtarış Nəticələri'),
    .p('Axtarılan söz: ${data['query']}'),
    .p('Səhifə: ${data['page']}'),
    .p('Nəticə limiti: ${data['limit']}'),
  ],
)
```

Query parametrləri `String` olaraq əldə edilir. Rəqəmsal dəyərlərlə işləyərkən tip çevrilməsi etməli və qəbul edilə bilən dəyər aralıqlarını ayrıca doğrulamalısan.

## 8. Server.reply ilə JSON cavabı yaratmaq

Tutisella! daxilində öz API xidmətlərini yarada bilərsən.

`Server.reply()` metodu özünə verilən `Map<String, dynamic>` obyektini JSON formatına çevirərək uyğun HTTP başlıqları ilə birlikdə müştəriyə göndərir.

```dart
handle: (request) async {
  if (request.url.path == 'api/status' &&
      request.method == 'GET') {
    return Server.reply({
      'success': true,
      'message': 'Server işləyir.',
      'version': '1.0.0',
    });
  }

  return null;
},
```

`/api/status` ünvanını ziyarət etdikdə aşağıdakı JSON cavabını alırıq.

```json
{
  "success": true,
  "message": "Server işləyir.",
  "version": "1.0.0"
}
```

HTTP status kodunu özün də təyin edə bilərsən.

```dart
return Server.reply(
  {
    'success': false,
    'error': 'Kitab tapılmadı.',
  },
  statusCode: 404,
);
```

`Server.reply()` susmaya görə `200` status kodundan istifadə edir və aşağıdakı HTTP başlıqlarını yaradır.

```http
Content-Type: application/json; charset=utf-8
Cache-Control: no-store
X-Content-Type-Options: nosniff
```

## 9. Server.read ilə müştəridən məlumat almaq

Tutisella! müştəri və server arasında JSON əsaslı məlumat mübadiləsi aparmaq üçün bir-biri ilə uyğun işləyən üç metod təqdim edir.

| Metod | İşləmə mühiti | Vəzifəsi |
|---|---|---|
| `Client.send()` | Müştəri | Serverə məlumat göndərir. |
| `Server.read()` | Server | Gələn sorğunu doğrulayır və JSON məlumatını oxuyur. |
| `Server.reply()` | Server | Müştəriyə JSON cavabı göndərir. |

Əvvəlki kitab nümunəmizdə yaratdığımız `books` məlumat mənbəyindən istifadə edərək kitab sorğulama xidməti hazırlayaq.

### Server tərəfi

```dart
handle: (request) async {
  if (request.url.path == 'api/books/find') {
    final body = await Server.read(request);

    if (body == null) return null;

    final id = body['id'];

    if (id is! String || id.isEmpty) {
      return Server.reply(
        {'error': 'Etibarsız kitab nömrəsi.'},
        statusCode: 400,
      );
    }

    final book = books[id];

    if (book == null) {
      return Server.reply(
        {'error': 'Kitab tapılmadı.'},
        statusCode: 404,
      );
    }

    return Server.reply(book);
  }

  return null;
},
```

### Müştəri tərəfi

```dart
Block.button(
  text: 'Kitabı gətir',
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

Düyməyə kliklədikdə müştəri serverə `POST` sorğusu göndərir. Server sorğunu doğrulayır, müvafiq kitabı tapır və nəticəsini JSON formatında qaytarır.

```json
{
  "title": "Çalıkuşu",
  "author": "Reşat Nuri Güntekin"
}
```

Bu əməliyyat zamanı səhifənin yenidən yüklənməsinə ehtiyac yoxdur.

Sorğu uğursuz olduqda və ya server uğurlu olmayan HTTP status kodu qaytardıqda `Client.send()` xətanı qeydə alır və `null` qaytarır.

### Server.read hansı yoxlamaları yerinə yetirir?

`Server.read()` gələn məlumatı oxumazdan əvvəl müxtəlif doğrulamalar aparır.

| Yoxlama | Susmaya görə davranış |
|---|---|
| HTTP metodu | Yalnız `POST` qəbul edilir. |
| Məzmun növü | `application/json` olmalıdır. |
| Tutisella! sorğu başlığı | `X-Tutisella-Request: 1` axtarılır. |
| Sorğu mənbəyi | Mənbə və eyni mənşə yoxlamaları aparılır. |
| Maksimum məlumat ölçüsü | 1 MiB |
| Vaxt aşımı | 10 saniyə |
| Məlumat strukturu | JSON obyekti olmalıdır. |

Bəzi parametrləri ehtiyacına uyğun olaraq dəyişə bilərsən.

```dart
final body = await Server.read(
  request,
  maxBytes: 524288,
  timeout: const Duration(seconds: 5),
);
```

Doğrulama uğursuz olduqda `Server.read()` dəyəri `null` olur. Tutisella! müvafiq HTTP xəta cavabını avtomatik olaraq hazırlayır.

Bu səbəbdən oxuma əməliyyatından sonra aşağıdakı yoxlamanı etməlisən.

```dart
if (body == null) return null;
```

Bu yoxlamalar istifadəçi kimlik doğrulaması və ya səlahiyyətləndirmə əməliyyatlarını əvəz etmir.

[Mənbə koduna bax | Server.read və Server.reply](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/server.dart)

[Mənbə koduna bax | Client.send](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/client_web.dart)

## 10. Handle arxa planda necə işləyir?

Tutisella! serverinin ümumi sorğu emalı sırasını sadələşdirərək aşağıdakı şəkildə göstərə bilərik.

```text
HTTP Sorğusu
    │
    ├── Sağlamlıq yoxlaması
    │
    ├── Sorğu növbəsi
    │
    ├── Sessiya idarəetməsi
    │
    ├── Tutisella! daxili xidmətləri
    │
    ├── Server.dispatch()
    │       │
    │       └── handle(request)
    │               │
    │               ├── Response → Cavabı göndər
    │               │
    │               └── null → Susmaya görə işləmə
    │
    ├── Yayım konfiqurasiya faylları
    │
    ├── /assets/
    │
    ├── /main.js
    │
    └── Səhifə uyğunlaşdırılması və HTML yaradılması
```

Tutisella!-nın fayl yükləmə, müştəri jurnalları və inkişaf versiyası yoxlaması kimi daxili xidmətləri `handle` funksiyasından əvvəl qiymətləndirilə bilər.

Tətbiq səviyyəsindəki sorğuların emalını isə `Server.dispatch()` metodu idarə edir.

Bu metod Dart-ın [Zone](https://api.dart.dev/dart-async/Zone-class.html) mexanizmindən istifadə edərək hər sorğuya məxsus icra konteksti yaradır.

Beləliklə, `Server.getPage()` və `Server.read()` kimi statik metodlar hazırda emal olunan sorğuya aid məlumatlara çıxış əldə edə bilir.

Bundan əlavə, `handle` daxilində tutulmayan bir xəta baş verdikdə `Server.dispatch()` xətanı qeydə alır və uyğun HTTP xəta cavabı yaratmağa çalışır.

[Mənbə koduna bax | Server.dispatch alqoritmi](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/network/server.dart#L124-L156)

## 11. Server kodlarını təşkil etmək

Tətbiqin böyüdükcə bütün əməliyyatları birbaşa `init()` daxilində təyin etmək kodun oxunaqlılığını çətinləşdirə bilər.

`handle` funksiyasını ayrı bir fayla köçürə bilərsən.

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

Beləliklə, server əməliyyatlarını və istifadəçi interfeysini fərqli fayllarda idarə edə bilərsən.

## 12. Təhlükəsizlik baxımından diqqət edilməli məqamlar

`handle` funksiyası server tərəfində işləyir. Bu səbəbdən verilənlər bazası bağlantıları, xüsusi API açarları, kimlik doğrulama və səlahiyyətləndirmə əməliyyatları burada və ya yalnız server tərəfindən istifadə edilən fayllarda həyata keçirilə bilər.

Lakin müştəriyə göndərdiyin bütün məlumatların istifadəçi tərəfindən araşdırıla biləcəyini unutmamalısan.

Məsələn, aşağıdakı istifadə təhlükəsiz deyil.

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': 'JeaFriday',
    'password': 'gizli-sifre',
    'apiKey': 'gizli-api-acari',
  },
);
```

Tutisella! səhifəyə ötürülən məlumatları JSON formatına çevirir, Base64 ilə kodlayır və yaradılan HTML sənədinə əlavə edir.

Base64 şifrələmə üsulu deyil. İnterfeys daxilində göstərmədiyin bir məlumat belə istifadəçi tərəfindən oxuna bilər.

Yalnız müştərinin ehtiyac duyduğu məlumatları göndərməlisən.

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': 'JeaFriday',
  },
);
```

Bundan əlavə, aşağıdakı qaydalara diqqət etməlisən.

- Müştəridən gələn bütün məlumatları server tərəfində doğrula.
- İstifadəçinin müvafiq əməliyyatı yerinə yetirmək səlahiyyətini yoxla.
- Həssas məlumatları `Server.reply()` və ya `Server.getPage()` üzərindən göndərmə.
- Serverə məxsus faylları `app.dart` daxilindən idxal etmə.
- İstifadəçiyə birbaşa verilənlər bazası xətalarını və ya daxili xəta detallarını göstərmə.

Tutisella! tərtib zamanı server və müştəri asılılıqlarını yoxlayan mexanizmə də malikdir.

[Mənbə koduna bax | Asılılıq yoxlaması](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/dependency_check.dart)

## Xülasə

`handle` Tutisella! tətbiqinin HTTP sorğularını proqramatik olaraq idarə etməyə imkan verir.

| Ehtiyac | İstifadə edilə bilən metod |
|---|---|
| Sorğu ünvanını öyrənmək | `request.url.path` |
| Ünvan hissələrini almaq | `request.url.pathSegments` |
| Query parametrlərini oxumaq | `request.url.queryParameters` |
| HTTP metodunu öyrənmək | `request.method` |
| Mətn cavabı qaytarmaq | `Response.ok()` |
| Səhifə yaratmaq | `Server.getPage()` |
| JSON məlumatı oxumaq | `Server.read()` |
| JSON cavabı qaytarmaq | `Server.reply()` |
| Başqa ünvana yönləndirmək | `Response.found()` |
| Susmaya görə işləməni davam etdirmək | `return null` |

Bu strukturla eyni Tutisella! tətbiqi daxilində dinamik veb səhifələr yarada, verilənlər bazası əməliyyatları həyata keçirə və öz HTTP API xidmətlərini inkişaf etdirə bilərsən.