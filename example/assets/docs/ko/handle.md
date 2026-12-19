# Handle로 요청 가로채기

웹사이트를 방문하면 브라우저는 해당 서버로 HTTP 요청을 보냅니다. 서버는 이 요청을 평가하고 HTTP 응답을 반환합니다.

이 응답은 HTML 문서, JSON 데이터, 이미지, 파일 또는 일반 텍스트일 수 있습니다.

Tutisella!에서 `Page`를 정의하면 들어오는 요청을 평가하고 해당 HTML 문서를 생성하는 작업이 자동으로 수행됩니다.

하지만 경우에 따라 페이지가 생성되기 전에 데이터베이스에서 정보를 가져오거나, 사용자의 권한을 확인하거나, 직접 API 응답을 반환하고 싶을 수 있습니다.

이러한 작업은 `handle` 함수로 수행할 수 있습니다.

## 1. Handle이란?

`handle`은 Tutisella! 서버로 들어오는 HTTP 요청을 애플리케이션 수준에서 처리할 수 있게 해주는 함수입니다.

애플리케이션을 시작할 때 `Tutisella().init()` 메서드에 매개변수로 전달됩니다.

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

이 예제에서는 `handle` 함수에 도달하는 모든 요청의 경로를 서버 콘솔에 출력합니다.

브라우저에서 `http://localhost:8884/about` 주소를 방문하면 콘솔에서 다음과 비슷한 출력을 볼 수 있습니다.

```text
about
main.js
```

웹페이지를 방문할 때 브라우저가 여러 HTTP 요청을 보낼 수 있다는 점을 기억하세요. JavaScript 파일, 이미지 및 기타 리소스는 별도의 HTTP 요청으로 가져올 수 있습니다.

### Handle 함수의 정의

Tutisella! 소스 코드에서 `handle`은 다음과 같이 정의되어 있습니다.

```dart
FutureOr<Response?> Function(Request request)? handle
```

이 정의로부터 네 가지 중요한 사실을 알 수 있습니다.

- `handle` 사용은 선택 사항입니다.
- 매개변수로 `Request` 객체를 받습니다.
- 동기 또는 비동기로 동작할 수 있습니다.
- `Response` 객체 또는 `null`을 반환할 수 있습니다.

[소스 코드 보기 | Tutisella! 서버 구성](https://github.com/Welverus/Tutisella/blob/main/lib/src/services/initialize.dart)

## 2. Request와 Response

Tutisella!는 HTTP 요청과 응답을 관리하기 위해 Dart 생태계의 [Shelf](https://pub.dev/packages/shelf) 패키지를 활용합니다.

따라서 `Request`와 `Response` 클래스를 Tutisella!를 통해 직접 사용할 수 있습니다.

### Request

`Request`는 클라이언트에서 서버로 전송된 HTTP 요청을 나타냅니다.

다음 주소에 접속했다고 가정해 봅시다.

```text
http://localhost:8884/books/42?lang=tr&view=detail
```

이 요청에 대한 다양한 정보는 다음과 같이 접근할 수 있습니다.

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

| 속성 | 예시 값 |
|---|---|
| `request.method` | `GET` |
| `request.url.path` | `books/42` |
| `request.url.pathSegments` | `[books, 42]` |
| `request.url.queryParameters` | `{lang: tr, view: detail}` |
| `request.requestedUri` | `http://localhost:8884/books/42?lang=tr&view=detail` |
| `request.headers` | HTTP 요청 헤더 |

여기서 특별히 주의해야 할 세부 사항이 하나 있습니다.

`request.url.path` 값은 `/` 문자로 시작하지 않습니다. 반면 `Page` 클래스에서 사용하는 `path` 값은 `/` 문자로 시작합니다.

```dart
// Request
request.url.path == 'books/42'

// Page
Page(path: '/books/42')
```

홈페이지로 들어오는 요청에서 `request.url.path`는 빈 `String`이 됩니다.

[Dart Shelf | Request 문서](https://pub.dev/documentation/shelf/latest/shelf/Request-class.html)

### Response

`Response`는 서버가 클라이언트로 보낼 HTTP 응답을 나타냅니다.

간단한 예제를 만들어 봅시다.

```dart
handle: (request) async {
  if (request.url.path == 'hello') {
    return Response.ok('Merhaba Dünya!');
  }

  return null;
},
```

이제 `http://localhost:8884/hello` 주소를 방문하면 다음과 같은 텍스트를 보게 됩니다.

```text
Merhaba Dünya!
```

이 작업을 위해 별도의 `Page`를 정의할 필요가 없었습니다.

`Response` 클래스는 다양한 HTTP 상태 코드에 해당하는 여러 생성자 메서드를 제공합니다.

| 사용법 | HTTP 코드 | 설명 |
|---|---|---|
| `Response.ok()` | `200` | 요청이 성공적으로 처리되었습니다. |
| `Response.movedPermanently()` | `301` | 리소스가 영구적으로 이동되었습니다. |
| `Response.found()` | `302` | 클라이언트를 다른 주소로 리디렉션합니다. |
| `Response.badRequest()` | `400` | 잘못된 요청입니다. |
| `Response.forbidden()` | `403` | 접근 권한이 없습니다. |
| `Response.notFound()` | `404` | 리소스를 찾을 수 없습니다. |
| `Response.internalServerError()` | `500` | 서버 내부에서 오류가 발생했습니다. |

사용자 지정 HTTP 응답도 생성할 수 있습니다.

```dart
return Response(
  201,
  body: 'Kayıt başarıyla oluşturuldu.',
  headers: {
    'Content-Type': 'text/plain; charset=utf-8',
  },
);
```

[Dart Shelf | Response 문서](https://pub.dev/documentation/shelf/latest/shelf/Response-class.html)

## 3. Return null은 무엇을 의미하나요?

`handle` 함수의 동작 원리를 이해하려면 `return null` 구문의 역할을 파악해야 합니다.

```dart
handle: (request) async {
  if (request.url.path == 'hello') {
    return Response.ok('Merhaba!');
  }

  return null;
},
```

이 예제에서는 `/hello` 주소로 전송된 요청을 직접 응답합니다. 다른 요청의 처리는 Tutisella!에 맡깁니다.

| 반환 값 | 동작 |
|---|---|
| `Response` | 준비된 HTTP 응답이 클라이언트로 전송됩니다. |
| `Server.getPage()` | 해당 페이지가 생성되어 HTTP 응답으로 반환됩니다. |
| `Server.reply()` | JSON 형식의 HTTP 응답이 반환됩니다. |
| `null` | 일반 HTTP 요청에 대해 Tutisella!의 기본 처리가 계속 진행됩니다. |

예를 들어 다음과 같은 사용법은 애플리케이션의 작동을 방해할 수 있습니다.

```dart
handle: (request) async {
  if (request.url.path == 'hello') {
    return Response.ok('Merhaba!');
  }

  return Response.notFound('Bulunamadı.');
},
```

`/hello`를 제외한 모든 주소에 `404` 응답을 보냈기 때문입니다. 여기에는 등록된 페이지, `/main.js` 파일 및 `/assets/`를 통해 제공되는 리소스도 포함됩니다.

특별히 처리하지 않는 요청에는 일반적으로 `return null`을 사용해야 합니다.

> `Client.send()`를 통해 전송되었지만 일치하는 대상이 없는 사용자 지정 Tutisella! 요청의 경우, 서버는 자동으로 `404` 상태 코드와 함께 JSON 오류 응답을 생성합니다.

## 4. HTTP 메서드 확인하기

HTTP 요청을 평가할 때 주소뿐만 아니라 요청이 어떤 메서드로 전송되었는지도 확인할 수 있습니다.

| HTTP 메서드 | 일반적인 사용 목적 |
|---|---|
| `GET` | 리소스 읽기 |
| `POST` | 데이터 전송 또는 새 리소스 생성 |
| `PUT` | 리소스 전체 업데이트 |
| `PATCH` | 리소스 부분 업데이트 |
| `DELETE` | 리소스 삭제 |
| `HEAD` | 리소스의 응답 헤더 가져오기 |

동일한 주소를 통해 서로 다른 작업을 수행할 수 있습니다.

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

이 예제에서 `/api/books` 주소는 `GET` 및 `POST` 메서드만 허용합니다.

지원되지 않는 메서드가 사용되면 `405 Method Not Allowed` 응답이 전송됩니다.

## 5. Server.getPage로 페이지 반환하기

책 상세 페이지를 만들고 싶다고 가정해 봅시다.

사용자가 `/books/42` 주소를 방문할 때 서버가 해당 책을 찾고 책 정보를 사용하여 페이지를 생성하도록 하려고 합니다.

먼저 `app.dart`에서 페이지를 정의합시다.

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

이제 애플리케이션을 시작하는 파일에 예제 데이터 소스를 만들어 봅시다.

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

이제 `/books/42` 주소를 방문하면 다음과 같은 내용이 생성됩니다.

```text
Çalıkuşu
Reşat Nuri Güntekin
Kitap numarası: 42
```

### 내부에서는 어떤 일이 일어났나요?

1. 브라우저가 `/books/42` 주소로 HTTP 요청을 보냈습니다.
2. `handle` 함수가 요청 주소를 평가했습니다.
3. `pathSegments`를 통해 `42` 값을 얻었습니다.
4. 데이터 소스에서 해당 책을 찾았습니다.
5. `Server.getPage()` 메서드에 책 정보를 전달했습니다.
6. Tutisella!가 `/books/:id` 페이지를 찾았습니다.
7. 페이지의 `builder` 함수가 실행되었습니다.
8. 생성된 HTML 문서가 브라우저로 전송되었습니다.

이러한 과정의 결과로 `builder` 함수가 받는 `data` 객체는 다음과 같은 구조를 갖습니다.

```json
{
  "title": "Çalıkuşu",
  "author": "Reşat Nuri Güntekin",
  "routeParams": {
    "id": "42"
  }
}
```

`title`과 `author` 값은 우리가 전달했습니다. `routeParams` 필드는 Tutisella!가 동적 페이지 주소에서 자동으로 생성한 것입니다.

실제 애플리케이션에서는 예제의 `books` 변수 대신 데이터베이스, 파일 시스템 또는 외부 서비스를 사용할 수 있습니다.

[소스 코드 보기 | Server.getPage](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/server.dart)

[소스 코드 보기 | 페이지 생성](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart)

## 6. 페이지 반환과 리디렉션

`Server.getPage()`를 사용할 때 주의해야 할 중요한 규칙이 있습니다.

Tutisella!는 들어오는 요청의 주소와 생성하려는 페이지의 주소가 일치하도록 강제합니다.

예를 들어 `/books/42` 주소로 들어온 요청에는 다음 사용법이 올바릅니다.

```dart
return Server.getPage(
  '/books/42',
  data: book,
);
```

하지만 다음과 같은 사용법은 주소 불일치를 일으킵니다.

```dart
return Server.getPage('/books/:id');
```

```dart
return Server.getPage('/404');
```

이 경우 Tutisella!는 `400` 상태 코드로 응답을 반환합니다.

동적 주소를 다룰 때는 현재 요청 경로를 사용할 수 있습니다.

```dart
return Server.getPage(
  '/${request.url.path}',
  data: book,
);
```

사용자를 실제로 다른 주소로 이동시키고 싶다면 HTTP 리디렉션을 활용할 수 있습니다.

```dart
handle: (request) async {
  if (request.url.path == 'old-profile') {
    return Response.found('/profile');
  }

  return null;
},
```

브라우저는 `302` 응답을 받은 후 `/profile` 주소로 새 요청을 보냅니다.

[소스 코드 보기 | 페이지 주소 검증](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/services/initialize.dart#L164-L183)

## 7. Query 매개변수 읽기

Query 매개변수는 URL 내에서 `?` 문자 뒤에 전송되는 추가 정보입니다.

```text
/search?q=dart&page=2&limit=10
```

이 매개변수들은 `request.url.queryParameters`를 통해 접근할 수 있습니다.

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

그런 다음 해당 페이지에서 이 데이터를 사용할 수 있습니다.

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

Query 매개변수는 `String`으로 전달됩니다. 숫자 값을 다룰 때는 형 변환을 수행하고 허용 가능한 값의 범위를 별도로 검증해야 합니다.

## 8. Server.reply로 JSON 응답 생성하기

Tutisella! 내부에서 자체 API 서비스를 구축할 수 있습니다.

`Server.reply()` 메서드는 전달받은 `Map<String, dynamic>` 객체를 JSON 형식으로 변환하여 적절한 HTTP 헤더와 함께 클라이언트로 전송합니다.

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

`/api/status` 주소를 방문하면 다음과 같은 JSON 응답을 받습니다.

```json
{
  "success": true,
  "message": "Sunucu çalışıyor.",
  "version": "1.0.0"
}
```

HTTP 상태 코드를 직접 지정할 수도 있습니다.

```dart
return Server.reply(
  {
    'success': false,
    'error': 'Kitap bulunamadı.',
  },
  statusCode: 404,
);
```

`Server.reply()`는 기본적으로 `200` 상태 코드를 사용하며 다음 HTTP 헤더를 생성합니다.

```http
Content-Type: application/json; charset=utf-8
Cache-Control: no-store
X-Content-Type-Options: nosniff
```

## 9. Server.read로 클라이언트에서 데이터 받기

Tutisella!는 클라이언트와 서버 간에 JSON 기반 데이터 교환을 수행할 수 있도록 서로 호환되는 세 가지 메서드를 제공합니다.

| 메서드 | 실행 환경 | 역할 |
|---|---|---|
| `Client.send()` | 클라이언트 | 서버로 데이터를 전송합니다. |
| `Server.read()` | 서버 | 들어오는 요청을 검증하고 JSON 데이터를 읽습니다. |
| `Server.reply()` | 서버 | 클라이언트로 JSON 응답을 전송합니다. |

이전 책 예제에서 만든 `books` 데이터 소스를 사용하여 책 조회 서비스를 준비해 봅시다.

### 서버 측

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

### 클라이언트 측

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

버튼을 클릭하면 클라이언트는 서버로 `POST` 요청을 보냅니다. 서버는 요청을 검증하고 해당 책을 찾아 결과를 JSON 형식으로 반환합니다.

```json
{
  "title": "Çalıkuşu",
  "author": "Reşat Nuri Güntekin"
}
```

이 과정에서는 페이지를 새로고침할 필요가 없습니다.

요청이 실패하거나 서버가 성공이 아닌 HTTP 상태 코드를 반환하면 `Client.send()`는 오류를 기록하고 `null`을 반환합니다.

### Server.read는 어떤 검증을 수행하나요?

`Server.read()`는 들어오는 데이터를 읽기 전에 여러 가지 검증을 수행합니다.

| 검증 항목 | 기본 동작 |
|---|---|
| HTTP 메서드 | `POST`만 허용됩니다. |
| 콘텐츠 유형 | `application/json`이어야 합니다. |
| Tutisella! 요청 헤더 | `X-Tutisella-Request: 1`을 확인합니다. |
| 요청 출처 | 출처 및 동일 출처(same-origin) 검사를 수행합니다. |
| 최대 데이터 크기 | 1 MiB |
| 시간 초과 | 10초 |
| 데이터 구조 | JSON 객체여야 합니다. |

필요에 따라 일부 매개변수를 변경할 수 있습니다.

```dart
final body = await Server.read(
  request,
  maxBytes: 524288,
  timeout: const Duration(seconds: 5),
);
```

검증에 실패하면 `Server.read()`의 값은 `null`이 됩니다. Tutisella!는 해당 HTTP 오류 응답을 자동으로 준비합니다.

따라서 읽기 작업 후에는 다음과 같은 확인을 해야 합니다.

```dart
if (body == null) return null;
```

이러한 검증은 사용자 인증이나 권한 부여 작업을 대체하지 않습니다.

[소스 코드 보기 | Server.read 및 Server.reply](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/server.dart)

[소스 코드 보기 | Client.send](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/client_web.dart)

## 10. Handle은 내부적으로 어떻게 동작하나요?

Tutisella! 서버의 전체 요청 처리 순서를 단순화하여 다음과 같이 나타낼 수 있습니다.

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

파일 업로드, 클라이언트 로그, 개발 버전 확인과 같은 Tutisella!의 내부 서비스는 `handle` 함수보다 먼저 평가될 수 있습니다.

애플리케이션 수준의 요청 처리는 `Server.dispatch()` 메서드가 관리합니다.

이 메서드는 Dart의 [Zone](https://api.dart.dev/dart-async/Zone-class.html) 메커니즘을 활용하여 각 요청에 고유한 실행 컨텍스트를 생성합니다.

이를 통해 `Server.getPage()` 및 `Server.read()`와 같은 정적 메서드가 현재 처리 중인 요청의 정보에 접근할 수 있습니다.

또한 `handle` 내부에서 처리되지 않은 오류가 발생하면 `Server.dispatch()`가 오류를 기록하고 적절한 HTTP 오류 응답을 생성하려고 시도합니다.

[소스 코드 보기 | Server.dispatch 알고리즘](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/network/server.dart#L124-L156)

## 11. 서버 코드 구성하기

애플리케이션이 커질수록 모든 작업을 `init()` 내부에 직접 정의하면 코드 가독성이 떨어질 수 있습니다.

`handle` 함수를 별도의 파일로 분리할 수 있습니다.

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

이렇게 하면 서버 로직과 사용자 인터페이스를 서로 다른 파일에서 관리할 수 있습니다.

## 12. 보안 측면에서 주의해야 할 사항

`handle` 함수는 서버 측에서 실행됩니다. 따라서 데이터베이스 연결, 비공개 API 키, 인증 및 권한 부여 작업은 여기에서 또는 서버에서만 사용되는 파일에서 수행할 수 있습니다.

하지만 클라이언트로 전송하는 모든 데이터는 사용자가 확인할 수 있다는 점을 잊지 말아야 합니다.

예를 들어 다음과 같은 사용법은 안전하지 않습니다.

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

Tutisella!는 페이지에 전달된 데이터를 JSON 형식으로 변환하고, Base64로 인코딩한 뒤 생성된 HTML 문서에 포함합니다.

Base64는 암호화 방식이 아닙니다. 인터페이스에 표시하지 않은 데이터라도 사용자가 읽을 수 있습니다.

클라이언트에 꼭 필요한 정보만 전송해야 합니다.

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': 'JeaFriday',
  },
);
```

또한 다음 규칙에 주의해야 합니다.

- 클라이언트에서 들어오는 모든 데이터를 서버 측에서 검증하세요.
- 사용자가 해당 작업을 수행할 권한이 있는지 확인하세요.
- 민감한 정보를 `Server.reply()` 또는 `Server.getPage()`를 통해 전송하지 마세요.
- 서버 전용 파일을 `app.dart`에서 가져오지(import) 마세요.
- 사용자에게 데이터베이스 오류나 내부 오류 세부 정보를 직접 노출하지 마세요.

Tutisella!에는 빌드 시 서버와 클라이언트 종속성을 검사하는 메커니즘도 포함되어 있습니다.

[소스 코드 보기 | 종속성 검사](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/dependency_check.dart)

## 요약

`handle`을 사용하면 Tutisella! 애플리케이션의 HTTP 요청을 프로그래밍 방식으로 관리할 수 있습니다.

| 필요한 작업 | 사용할 수 있는 방법 |
|---|---|
| 요청 주소 확인 | `request.url.path` |
| 주소 세그먼트 가져오기 | `request.url.pathSegments` |
| Query 매개변수 읽기 | `request.url.queryParameters` |
| HTTP 메서드 확인 | `request.method` |
| 텍스트 응답 반환 | `Response.ok()` |
| 페이지 생성 | `Server.getPage()` |
| JSON 데이터 읽기 | `Server.read()` |
| JSON 응답 반환 | `Server.reply()` |
| 다른 주소로 리디렉션 | `Response.found()` |
| 기본 동작 유지 | `return null` |

이 구조를 통해 동일한 Tutisella! 애플리케이션 내에서 동적 웹페이지를 생성하고, 데이터베이스 작업을 수행하며, 자체 HTTP API 서비스를 개발할 수 있습니다.
