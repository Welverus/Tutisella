# 세션과 저장소

변수에 저장된 데이터는 페이지가 완전히 새로고침되면 사라집니다. 사용자 로그인 상태를 유지하거나 장바구니를 보관하거나 테마 설정을 기억하려면 영구 저장소가 필요합니다.

Tutisella!는 이를 위해 두 가지 별도의 시스템을 제공합니다.

| 시스템 | 실행 위치 | 용도 |
|---|---|---|
| `Session` | 서버 | 로그인 정보, 세션 키 및 사용자별 보안 데이터. |
| `TutisellaDB` | 클라이언트 (브라우저) | 환경설정, 캐시, 임시 저장 데이터 및 브라우저에 남아 있어야 하는 데이터. |

## 1. 서버 측 Session

`Session`은 HTTP 쿠키(`Cookie`)를 통해 동작합니다. 데이터는 `HttpOnly` 및 `SameSite=Lax` 보호 설정으로 저장되므로 브라우저의 JavaScript 코드가 이 값에 접근할 수 없습니다.

### 기본 작업

```dart
Session.setSession('user', 'ali', duration: Duration(days: 7));
final user = Session.getSession('user');
Session.removeSession('user');
```

| 메서드 | 반환값 | 설명 |
|---|---|---|
| `Session.isAvailable` | `bool` | 현재 유효한 서버 요청 내부인지 확인합니다. |
| `Session.getSession(key)` | `String?` | 세션 값을 읽습니다. 없으면 `null`을 반환합니다. |
| `Session.setSession(key, value, {duration})` | `bool` | 세션 값을 씁니다. 성공하면 `true`를 반환합니다. |
| `Session.removeSession(key)` | `bool` | 세션 값을 삭제합니다. 성공하면 `true`를 반환합니다. |

`duration`을 지정하지 않으면 세션은 사용자가 브라우저를 닫을 때까지 유지됩니다. 지정하는 경우 최소 1초 이상이어야 합니다.

### 중요 보안 규칙

`Session`은 잘못된 사용을 방지하기 위해 엄격한 규칙을 적용합니다.

- **쓰기와 삭제는 `POST`, `PUT`, `PATCH`, `DELETE` 요청에서만 동작합니다.** 페이지 열기와 같은 `GET` 요청에서 `setSession` 또는 `removeSession`을 호출하면 작업이 거부되고 `false`를 반환합니다.
- **읽기(`getSession`)는 모든 요청에서 동작합니다.** 페이지 요청 중에 `handle` 내부에서 `getSession`을 호출하고 그 결과를 `Server.getPage(..., data: ...)`를 통해 페이지로 전달할 수 있습니다.
- **동일 출처 검사가 수행됩니다.** 다른 사이트에서 온 요청이 세션을 변경하는 것은 허용되지 않습니다.
- **키 규칙:** 키는 영문자, 숫자, `_` 및 `-`만 포함할 수 있으며 길이는 1자에서 100자 사이여야 합니다.
- **크기 제한:** 생성되는 쿠키는 최대 4096바이트까지 가능합니다. 큰 데이터는 쿠키가 아닌 서버 데이터베이스에 보관하고, 쿠키에는 세션 키만 저장하세요.
- **운영 환경:** `isDebugMode: false`일 때 쿠키는 `Secure` 및 `__Host-tutisella-` 접두사와 함께 전송됩니다 (HTTPS 연결에서 유효). 개발 모드(`isDebugMode: true`)에서는 로컬 `http://localhost`에서 동작할 수 있도록 `Secure` 요구 사항이 해제됩니다.

### 예제: 로그인 흐름

서버의 `handle` 내부에서 세션을 생성, 읽기 및 종료하는 예제입니다:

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

`setSession`과 `removeSession`의 결과를 확인합니다. 작업이 거부되면 `403`과 `ok: false`를 반환하며, 성공 응답은 작업이 `true`를 반환했을 때만 전송됩니다.

클라이언트에서는 로그인 버튼에서 `Client.send`를 사용하여 서버로 `POST` 요청을 보냅니다.

```dart
.button(
  text: 'Giriş Yap',
  onClick: (details) async {
    final result = await Client.send('/api/login', {
      'user': 'ali',
      'pass': '1234',
    });
    if (result != null && result['ok'] == true) {
      await Navigator.goPage('/profile');
    } else {
      showErrorToast('Giriş başarısız.');
    }
  },
)
```

> `Session`이 사용된 응답의 캐시 헤더는 자동으로 `private, no-store`로 설정됩니다. 이를 통해 한 사용자의 비공개 페이지가 캐시에서 다른 사용자에게 제공되는 것을 방지합니다.

> 보안 검증은 항상 서버에서 수행하세요. 쿠키 값은 인증 메커니즘과 함께 사용할 때만 의미를 갖도록 유지하세요.

## 2. 브라우저 측 TutisellaDB

`TutisellaDB`는 브라우저의 내장 `IndexedDB` 데이터베이스 위에서 동작하는 영구 저장 도구입니다. 페이지를 새로고침하거나 브라우저를 닫았다가 다시 열어도 데이터는 사용자의 기기에 유지됩니다.

### 초기화 및 박스 구조

데이터는 `box`(박스)와 `tag`(태그)의 두 계층으로 구성됩니다.

```dart
final db = TutisellaDB('my_app');
```

데이터베이스 이름을 지정하지 않으면 기본값으로 `'default'`가 사용됩니다. 모든 작업은 비동기이므로 `await`로 기다려야 합니다.

### 데이터 쓰기 및 읽기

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

`value`로는 JSON으로 변환할 수 있는 모든 기본 타입(`String`, `int`, `double`, `bool`, `List`, `Map`)을 저장할 수 있습니다. 동일한 `box`와 `tag`로 다시 `add`를 호출하면 기존 값을 덮어씁니다.

### 전체 메서드

| 메서드 | 반환값 | 설명 |
|---|---|---|
| `add(box:, tag:, value:)` | `Future<void>` | 레코드를 추가하거나 업데이트합니다. |
| `get(box:, tag:)` | `Future<dynamic>` | 단일 레코드를 읽습니다. 없으면 `null`을 반환합니다. |
| `getBox(box:)` | `Future<Map<String, dynamic>>` | 박스에 있는 모든 태그와 값을 반환합니다. |
| `contains(box:, tag:)` | `Future<bool>` | 특정 태그가 박스에 있는지 확인합니다. |
| `existsBox(box:)` | `Future<bool>` | 박스에 레코드가 하나 이상 있는지 확인합니다. |
| `remove(box:, tag:)` | `Future<void>` | 박스에서 단일 레코드를 삭제합니다. |
| `removeBox(box:)` | `Future<void>` | 박스 전체를 삭제합니다. |
| `clear()` | `Future<void>` | 데이터베이스의 모든 데이터를 지웁니다. |

### 예제: 테마 설정 기억하기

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
        .p('Etkin görünüm: $activeMode'),
        .button(
          text: 'Görünümü Değiştir',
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

## 3. 서버와 클라이언트 구분

두 시스템은 서로 반대되는 환경에서 동작합니다.

| 호출 | 서버에서 | 클라이언트에서 |
|---|---|---|
| `Session` 읽기 | 쿠키에서 읽습니다. | `null`을 반환합니다. |
| `Session` 쓰기 또는 삭제 | `POST/PUT/PATCH/DELETE` 요청에서 씁니다. | 경고 로그를 남기고 `false`를 반환합니다. |
| `TutisellaDB` 메서드 | 경고 로그를 남기고 빈 값을 반환합니다. | 브라우저 `IndexedDB`에서 동작합니다. |

따라서 `Session` 호출은 `handle`(또는 서버 전용 코드) 내부에서 사용하고, `TutisellaDB` 호출은 이벤트 함수나 `pageStarted` 내부에서 사용하세요.

## 4. 자주 하는 실수

**`handle` 내부에서 `Session.setSession`을 호출했지만 브라우저에 저장되지 않았습니다.**
페이지 탐색과 같은 `GET` 요청 내부에서 쓰려고 했을 수 있습니다. 쓰기와 삭제는 `POST`, `PUT`, `PATCH` 또는 `DELETE` 요청에서만 허용됩니다. 브라우저에서 `Client.send(...)`로 `POST` 요청을 보내 서버에서 저장하세요.

**브라우저에서 `Session.getSession`이 항상 `null`을 반환합니다.**
`Session` 쿠키는 `HttpOnly`로 표시되어 브라우저 코드에서 접근할 수 없습니다. 서버에서 값을 읽어 페이지 데이터(`data`) 또는 `Server.reply`를 통해 클라이언트로 전달하세요.

**`TutisellaDB`로 값을 저장했는데 페이지가 열릴 때 보이지 않습니다.**
`builder`가 처음 서버에서 실행될 때는 브라우저 데이터베이스에 접근할 수 없습니다. 저장된 데이터는 `pageStarted` 내부에서 읽은 뒤 `setState()`로 UI를 업데이트하세요.

**`TutisellaDB`에 사용자 정의 Dart 클래스를 전달했더니 오류가 발생했습니다.**
값은 JSON으로 저장됩니다. 사용자 정의 클래스를 저장하기 전에 `Map<String, dynamic>` 형식으로 변환하세요.

**`duration: Duration.zero`를 전달했는데 세션이 삭제되지 않았습니다.**
`setSession`에서 기간은 최소 1초 이상이어야 합니다. 세션을 삭제하려면 `Session.removeSession('anahtar')`를 사용하세요.

## 요약

| 필요한 작업 | 사용할 API |
|---|---|
| 서버에서 세션 읽기 | `Session.getSession(key)` |
| 서버에서 `POST` 요청으로 세션 쓰기 | `Session.setSession(key, value, duration: ...)` |
| 서버에서 세션 종료하기 | `Session.removeSession(key)` |
| 브라우저에 영구 데이터 저장하기 | `TutisellaDB`의 `add` 및 `get` |
| 박스의 모든 데이터 가져오기 또는 삭제하기 | `getBox`, `removeBox`, `clear` |