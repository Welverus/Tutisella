# JSON 요청 및 오류 처리

모든 상호작용마다 페이지를 새로고침하거나 완전히 새로운 `Page`를 반환할 필요는 없습니다. 백그라운드에서 폼을 제출하거나, 좋아요를 추가하거나, 검색 결과를 가져오거나, 로그인을 하기 위해 클라이언트에서 서버로 직접 JSON 데이터를 보내고 응답을 받을 수 있습니다.

Tutisella!는 이를 위해 브라우저에서는 `Client.send`를, 서버에서는 `Server.read`와 `Server.reply` 구조를 제공합니다.

## 1. 클라이언트에서 요청 보내기 (`Client.send`)

`Client.send`는 브라우저에서 자신의 서버로 안전하게 JSON `POST` 요청을 보내고 서버가 반환한 JSON 객체를 파싱합니다.

```dart
.button(
  text: '저장',
  onClick: (details) async {
    final res = await Client.send('/api/profile', {
      'name': 'Ada',
      'role': '개발자',
    });
    if (res != null && res['ok'] == true) {
      showSuccessToast('프로필이 업데이트되었습니다.');
    } else {
      showErrorToast('작업을 완료할 수 없습니다.');
    }
  },
)
```

### 매개변수

| 매개변수 | 타입 | 기본값 | 설명 |
|---|---|---|---|
| `path` | `String` | 필수 | `/`로 시작하는 동일 출처(same-origin) 서버 경로입니다. |
| `data` | `Map<String, dynamic>` | 필수 | JSON으로 전송할 데이터 맵입니다. |
| `timeout` | `Duration` | `20초` | 지정된 시간 내에 요청이 끝나지 않으면 취소됩니다 (`408`). |
| `maxBytes` | `int` | `1048576` (1 MB) | 전송되는 JSON 본문의 최대 바이트 크기입니다. |

> `Client.send`는 외부 주소(`https://...` 또는 `//...`)로 요청을 보내는 것을 허용하지 않으며, 전송하는 요청에 자동으로 `X-Tutisella-Request: 1` 헤더를 추가합니다.

## 2. 서버에서 요청 읽고 응답하기

서버의 `handle` 내부에서 들어오는 JSON 본문을 읽으려면 `Server.read(request)`를 사용하고, JSON 응답을 반환하려면 `Server.reply(...)`를 사용합니다.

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
        return Server.reply({'error': '이름은 비어 있을 수 없습니다.'}, statusCode: 400);
      }
      return Server.reply({'ok': true, 'savedName': name});
    }
    return null;
  },
);
```

### `Server.read`는 무엇을 자동으로 검사하나요?

`Server.read`가 호출되면 본문을 읽을 뿐만 아니라 기본적인 보안 및 형식 검사도 직접 수행합니다.

- 요청 메서드가 `POST`인지 확인합니다 (아니면 `405`).
- `X-Tutisella-Request: 1` 헤더와 `same-origin` 출처를 검증합니다 (일치하지 않으면 `403`).
- `Content-Type` 헤더가 `application/json`인지 확인합니다 (아니면 `415`).
- 본문 크기가 `maxBytes` 제한을 넘거나 읽기 시간이 `timeout` 제한을 초과하지 않도록 합니다 (`413` 및 `408`).
- JSON 본문이 `Map<String, dynamic>` 객체여야 합니다 (그렇지 않으면 `400`).

이러한 규칙 중 하나라도 위반되면 `Server.read`는 `null`을 반환하고, `handle`이 종료될 때 Tutisella!가 해당 HTTP 상태 코드와 함께 `{"error": "..."}` JSON 응답을 자동으로 전송합니다.

### `Server.read` 및 `Server.reply` 매개변수

| 메서드 | 매개변수 | 기본값 | 설명 |
|---|---|---|---|
| `Server.read` | `maxBytes` | `1048576` (1 MB) | 허용되는 최대 JSON 본문 크기입니다. |
| `Server.read` | `timeout` | `10초` | 스트림 읽기 제한 시간입니다. |
| `Server.read` | `allowedOrigin` | `null` | 필요 시 사용자 지정 출처 주소 검증입니다. |
| `Server.reply` | `data` | 필수 | 응답 본문에 작성할 JSON 맵입니다. |
| `Server.reply` | `statusCode` | `200` | HTTP 상태 코드입니다. |

## 3. 반환값으로 오류 관리하기

서비스 함수는 실패 시 `null`을 반환할 수 있습니다. 호출하는 함수는 결과를 확인하여 오류 메시지와 HTTP 상태 코드를 `Server.reply`로 반환하며, `return`을 통해 작업이 계속 진행되는 것을 막습니다.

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
    return Server.reply({'error': '사용자 ID가 필요합니다.'}, statusCode: 400);
  }
  return Server.reply(user);
}
```

이 예제에서 `handleUser`는 `init()` 호출 시 `handle: handleUser`로 전달됩니다. `/api/user` 요청에서 `id`가 비어 있으면 `400` 상태 코드와 함께 오류 메시지를 반환합니다. 다른 경로에 대해서는 `null`을 반환하여 일반 라우팅을 계속 진행합니다. 이를 통해 예외를 던지지 않고도 애플리케이션 오류를 명확하게 처리할 수 있습니다.

## 4. `Client.send`가 오류를 반환하면 어떻게 되나요?

서버가 `2xx` 이외의 HTTP 코드를 반환하거나 네트워크 연결이 끊어지면 `Client.send`는 예외를 던지지 않고 클라이언트 콘솔에 `[STATUS] message` 형식으로 오류 로그를 출력한 뒤 `null`을 반환합니다. 따라서 `if (res == null)` 검사를 통해 사용자에게 안전하게 알림을 표시할 수 있습니다.

## 5. 서버와 클라이언트

`Client.send`는 브라우저에서만 의미가 있으며, 서버에서 호출하면 경고를 출력하고 `null`을 반환합니다. 반대로 `Server.read`와 `Server.reply`는 `handle` 내부의 서버 측에서만 사용할 수 있습니다.

만약 `X-Tutisella-Request: 1` 요청이 어떤 `handle` 분기에서도 처리되지 않고 `null`을 반환하면, 서버는 자동으로 `404` 상태 코드와 함께 `{"error": "작업을 찾을 수 없습니다."}` JSON 응답을 반환합니다.

## 요약

| 필요한 작업 | 사용할 코드 |
|---|---|
| 브라우저에서 서버로 JSON 보내기 | `await Client.send('/api/yol', {...})` |
| 서버에서 JSON 본문 읽기 | `await Server.read(request)` |
| 서버에서 JSON 응답 반환하기 | `Server.reply({...}, statusCode: 200)` |
| 처리 중 HTTP 오류로 종료하기 | `return Server.reply({'error': '사용자 ID가 필요합니다.'}, statusCode: 400);` |
