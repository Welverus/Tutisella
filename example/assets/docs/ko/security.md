# 보안 및 격리

동일한 프로젝트 내에서 Dart로 서버와 클라이언트 코드를 모두 작성할 때 가장 큰 위험은 서버의 비밀 키, 데이터베이스 드라이버 또는 관리자 로직이 클라이언트 JavaScript 파일에 섞여 들어가는 것입니다.

Tutisella!는 이러한 유출을 우연에 맡기지 않습니다. 애플리케이션이 시작되기 전에 전체 종속성 트리를 정적으로 분석하고 위험한 교차점이 발견되면 컴파일을 취소합니다.

## 1. 종속성 검사는 어떻게 작동하나요?

`Tutisella().init(...)`이 실행되면 컴파일러는 두 개의 별도 종속성 트리를 생성합니다:

1. **서버 트리:** 메인 진입 파일(`main`)에서 시작하여 `app.dart` 외부의 모든 서버 가져오기를 스캔합니다.
2. **클라이언트 트리:** 브라우저용으로 컴파일될 `app.dart` 파일과 그 모든 가져오기에서 접근 가능한 파일을 스캔합니다.

이 두 트리 간에 파일이 교차하거나 클라이언트 측에서 금지된 Dart 라이브러리가 사용되면 콘솔에 `[SECURITY]` 오류가 표시되고 서버가 시작되지 않습니다.

### 클라이언트에서 금지되는 주요 라이브러리

브라우저 환경에서 실행할 수 없거나 보안 경계를 넘는 SDK 라이브러리는 차단됩니다:

- `dart:io` (파일 시스템, 소켓, 환경 변수)
- `dart:isolate` 및 `dart:ffi`
- `shelf`, `shelf_static` 및 서버 전용으로 작성된 데이터베이스 드라이버

```text
SERVER: bin/my_app.dart -> bin/server/db.dart
CLIENT: bin/app.dart -> bin/server/db.dart
[SECURITY] Çakışan dosya: .../bin/server/db.dart
[SECURITY] Güvenlik denetimi başarısız. Derleme iptal edildi.
```

## 2. 충돌 파일과 `sharedFiles`

경우에 따라 서버와 클라이언트 모두 동일한 순수 데이터 파일(예: 지원되는 언어 코드 목록 또는 상수 `enum` 파일)을 사용해야 할 수 있습니다.

이러한 파일을 양쪽에서 모두 가져오면 보안 검사는 기본적으로 이를 거부합니다. 파일이 실제로 안전한 공용 리소스임을 알리려면 `sharedFiles` 매개변수를 사용할 수 있습니다.

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'constants/langs.dart',
  ],
);
```

`sharedFiles`에 작성된 파일 경로는 진입 파일을 기준으로 해석됩니다.

> `sharedFiles` 목록에는 순수 상수, 모델 또는 유틸리티 클래스만 추가하세요. `dart:io`가 포함되거나 기밀 정보를 담은 파일은 절대 이 목록에 넣지 마세요.

또한 컴파일 중에 분석된 파일이 디스크에서 수정되지 않았는지 `verifyUnchanged` 단계를 통해 다시 검증됩니다. 컴파일 시점에 파일 경로나 내용이 변경되면 작업이 취소됩니다.

## 3. 파일 시스템 및 경로 보안

### `Assets.readFile` 보호

`Assets.readFile`과 `Assets.readJson`은 프로젝트 루트의 `assets/` 폴더 내 파일만 읽을 수 있습니다.

- `..`, `.`, `\` 또는 `:` 문자가 포함된 경로는 즉시 거부됩니다.
- 서버에서 심볼릭 링크가 해석된 후 실제 파일 경로가 `assets/` 디렉터리 내에 유지되는지 다시 검증됩니다.

### `FileUpload` 보호

사용자로부터 파일을 허용할 때 위험한 실행 파일은 기본적으로 차단됩니다(`apk`, `exe`, `sh`, `bat`, `dll`, `jar` 및 유사 확장자).

또한 업로드 폴더가 `assets/`, `bin/` 또는 `build/`와 같은 공개되거나 민감한 디렉터리와 겹치는 것은 허용되지 않으며, 겹칠 경우 서버가 시작되지 않습니다.

## 4. 네트워크, 세션 및 인젝션 보호

Tutisella!는 일반적인 웹 공격에 대한 기본 보호 기능을 제공합니다:

| 계층 | 적용된 보호 |
|---|---|
| `Session` | `HttpOnly`, `SameSite=Lax`, 프로덕션 환경에서 `Secure` 및 `__Host-tutisella-` 접두사. |
| `Client.send` 및 `Server.read` | `same-origin` 필수, `X-Tutisella-Request: 1` 검증, 크기 및 시간 제한. |
| HTML 및 `Import` | 특수 HTML 이스케이프(`HtmlEscape`) 및 CSS 텍스트 안전 인코딩. |
| 로그 속도 제한 | `/_tutisella/log` 엔드포인트는 브라우저당 초당 로그 수를 제한합니다. |

## 5. 자주 발생하는 오류

**`[SECURITY] 클라이언트에서 금지된 라이브러리: dart:io` 오류가 발생합니다.**
`app.dart` 또는 해당 파일이 가져오는 페이지/스키마 파일이 직간접적으로 `dart:io`를 사용하고 있습니다. 콘솔에 출력된 가져오기 체인을 추적하여 서버 코드를 `server/` 폴더로 이동하세요.

**`[SECURITY] 충돌 파일` 오류가 발생했지만 파일 안에 서버 코드가 없습니다.**
양쪽 모두에서 사용하는 상수 파일이 있다면 `Tutisella().init(..., sharedFiles: ['dosya_yolu.dart'])` 목록에 추가하세요.

**비밀 API 키를 `app.dart` 안의 `if (!Page.info.isBrowser)` 내부에 작성하면 숨겨지나요?**
아니요. `app.dart` 내의 모든 코드는 `main.js`로 컴파일되며 브라우저를 여는 누구나 읽을 수 있습니다. 비밀 키는 `my_app.dart`와 `server/` 폴더 내부에만 보관하세요.

**업로드 폴더로 `assets/uploads`를 지정했는데 서버가 열리지 않습니다.**
`assets/`는 외부에 직접 공개되는 정적 폴더입니다. 업로드된 사용자 파일을 보호하려면 프로젝트 루트에 `uploads`와 같은 별도 폴더를 지정하세요.

## 요약

| 요구 사항 | 해결 방법 |
|---|---|
| 서버와 클라이언트 코드 분리 | 서버 코드는 `server/`, UI는 `app/` 내부에 유지 |
| 안전한 공용 상수 공유 | `Tutisella().init(..., sharedFiles: ['...'])` |
| 비밀 키 보호 | `handle` 또는 서버 서비스에서만 사용 |
| 업로드 보안 확보 | `FileUpload`로 별도 업로드 디렉터리 및 확장자 규칙 지정 |
| JSON 엔드포인트 보호 | `Client.send` 및 `Server.read` 사용 |
