# 디버깅

브라우저에서 실행 중인 코드가 무엇을 생성하는지 확인하고, 오류가 발생했을 때 즉시 파악하며, 코드를 수정할 때마다 페이지를 수동으로 새로고침하지 않는 것은 개발 속도에 직접적인 영향을 줍니다.

Tutisella!는 브라우저의 오류와 `print()` 출력을 서버 터미널로 직접 전달하며, 개발 모드에서는 파일을 감시하여 페이지를 자동으로 새로고침합니다.

| 도구 | 역할 |
|---|---|
| `isDebugMode: true` | 파일을 감시하고 자동으로 다시 컴파일하며 브라우저를 새로고침합니다. |
| `onClientLOG` | 브라우저에서 전송된 `print()` 로그를 서버에서 수신합니다. |
| `onClientError` | 브라우저에서 처리되지 않은 오류를 서버에서 수신합니다. |
| `systemLanguage` | 프레임워크 로그의 언어(`trTR` 또는 `enEN`)를 지정합니다. |

## 1. 개발 모드 (isDebugMode)

로컬에서 개발할 때는 `Tutisella().init()`에 `isDebugMode: true`를 전달할 수 있습니다.

```dart
import 'package:tutisella/tutisella.dart';
import 'app.dart';

void main(List<String> arguments) {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
  );
}
```

`isDebugMode: true`가 활성화되면 다음 기능이 동작합니다.

- **파일 감시:** Tutisella!는 500밀리초마다 프로젝트의 `.dart` 파일을 확인합니다. 변경 사항이 감지되면 클라이언트 코드를 다시 컴파일합니다.
- **라이브 새로고침:** 컴파일이 성공하면 버전 번호가 증가합니다. 열려 있는 브라우저 탭은 `/_tutisella/version`을 통해 이를 감지하고 페이지를 자동으로 새로고침합니다.
- **오류 보호:** 일반 컴파일 오류가 발생하면 터미널에 빨간색 오류가 표시되지만 이전에 정상 동작하던 `main.js`는 유지됩니다. 의존성 검사에 실패하면 보안을 위해 JavaScript 제공이 중단됩니다(`503`).
- **검색 엔진 차단:** 페이지에 `noindex`가 추가되고 `robots.txt`가 모든 크롤링을 차단합니다.

> 배포할 때는 `isDebugMode: false`로 설정하는 것을 잊지 마세요. 또한 `TUTISELLA_CONTAINER=1` 환경 변수가 설정되어 있으면 `isDebugMode`는 자동으로 `false`가 됩니다.

## 2. 클라이언트 로그 및 print()

브라우저 측(이벤트 함수, `pageStarted` 등)에서 작성한 모든 `print(...)` 호출과 프레임워크 내부 경고는 브라우저의 `navigator.sendBeacon('/_tutisella/log', ...)`를 통해 자동으로 서버에 전송됩니다.

```dart
.button(
  text: 'Test Et',
  onClick: (details) {
    print('Butona tıklandı.');
  },
)
```

이 코드가 실행되면 브라우저 개발자 콘솔과 서버 터미널 양쪽 모두에 `[CLIENT]` 태그와 함께 표시됩니다.

### 로그 접두사

클라이언트에서 전송된 로그는 접두사에 따라 터미널에서 다른 색상으로 표시됩니다.

| 접두사 | 서버 터미널 표시 방식 |
|---|---|
| `[ERROR] ` | 빨간색 오류 (`[CLIENT]`) |
| `[WARNING] ` | 노란색 경고 (`[CLIENT]`) |
| `[INFO] ` | 파란색/청록색 정보 (`[CLIENT]`) |
| `[SUCCESS] ` | 초록색 성공 (`[CLIENT]`) |
| 접두사 없는 일반 텍스트 | 파란색 클라이언트 로그 (`[CLIENT]`) |

### 로그 제한

서버는 로그 엔드포인트의 과부하를 방지하기 위해 세 가지 제한을 적용합니다.

- 단일 로그는 최대 `8192`바이트까지 허용됩니다. 초과하면 `413`을 반환합니다.
- 초당 최대 `100`개의 로그만 허용됩니다. 제한을 초과하면 `429`를 반환합니다.
- 동일 출처(`same-origin`)에서 오는 `POST` 요청만 허용됩니다.

### 정적 페이지에서의 동작

페이지가 `exportStatic: true`로 정적 생성된 경우에는 뒤에 Tutisella! 서버가 없습니다. 따라서 브라우저는 `sendBeacon` 요청을 보내지 않으며, `[ERROR] `로 시작하는 오류만 브라우저 자체 오류 콘솔(`console.error`)에 출력합니다.

## 3. onClientLOG 및 onClientError

브라우저에서 온 로그와 오류를 터미널에 출력하는 데 그치지 않고 파일에 저장하거나, 알림을 보내거나, 데이터베이스에 기록하고 싶을 수 있습니다. 이때 `onClientLOG`와 `onClientError` 콜백을 사용하세요.

```dart
import 'dart:io';
import 'package:tutisella/tutisella.dart';
import 'app.dart';

void main(List<String> arguments) {
  Tutisella().init(
    pages,
    isDebugMode: true,
    onClientLOG: (log) {
      File('client.log').writeAsStringSync(
        '${DateTime.now()} $log\n',
        mode: FileMode.append,
      );
    },
    onClientError: (error) {
      File('client_errors.log').writeAsStringSync(
        '${DateTime.now()} HATA: $error\n',
        mode: FileMode.append,
      );
    },
  );
}
```

### 처리되지 않은 오류

클라이언트 측은 `runZonedGuarded` 내부에서 실행됩니다. 즉, 버튼 클릭이나 비동기 작업에서 처리되지 않은 오류가 발생하면 앱이 조용히 멈추지 않고 `[ERROR] ...` 접두사와 함께 서버로 전달되어 `onClientError`가 호출됩니다.

`onClientError`로 전달되는 텍스트에서는 앞부분의 `[ERROR] `가 자동으로 제거됩니다.

## 4. 프레임워크 출력 언어 (PrintLang)

Tutisella!의 터미널 출력과 오류 메시지는 터키어 또는 영어로 표시할 수 있습니다. 기본 언어는 `PrintLang.enEN`입니다. 터키어 출력을 사용하려면 `systemLanguage: .trTR`을 지정하세요.

```dart
Tutisella().init(
  pages,
  systemLanguage: .trTR,
);
```

## 5. 단계별 오류 찾기

1. **브라우저 페이지가 비어 있거나 이전 화면으로 보임:** 서버 터미널에 빨간색 컴파일 오류가 있는지 확인하세요. 컴파일에 실패하면 `DebugCompiler`는 새 결과물을 생성하지 않습니다.
2. **페이지 변경 사항이 반영되지 않음:** `isDebugMode: true`가 켜져 있는지 확인하세요. 또한 수정한 파일이 실제로 `app.dart`에서 사용되고 있는지 확인하세요.
3. **버전 불일치 오류:** 브라우저 콘솔에 버전 불일치 메시지가 보이면 페이지를 강력 새로고침(`Ctrl + Shift + R`)하세요. HTML과 캐시된 `main.js`가 서로 다른 빌드일 수 있습니다.
4. **버튼을 눌러도 아무 반응이 없음:** 터미널에 `[CLIENT]` 빨간색 오류 줄이 출력되는지 확인하고, 브라우저 개발자 도구의 네트워크(`Network`) 탭을 점검하세요.

## 6. 자주 하는 실수

**`onClientLOG`는 실행되었지만 `onClientError`가 호출되지 않습니다.**
`print('Hata: ...')`를 작성하는 것은 오류로 간주되지 않으며 `onClientLOG`로 전달됩니다. `onClientError`는 실제로 예외가 발생했거나 `[ERROR] ` 접두사가 붙은 로그가 전달될 때만 호출됩니다.

**`print` 출력이 터미널에서는 보이지만 브라우저에서는 보이지 않습니다.**
`print`는 두 곳에서 실행됩니다. `builder`가 서버에서 처음 실행될 때는 서버 터미널에만 표시됩니다. 이벤트 함수 내부에서 실행되는 `print`는 브라우저 콘솔과 서버 터미널 모두에 표시됩니다.

**파일을 수정했지만 `DebugCompiler`가 감지하지 못했습니다.**
`DebugCompiler`는 `.dart` 확장자 파일만 감시합니다(`build`, `assets`, `.`으로 시작하는 폴더는 제외). HTML, JSON 또는 에셋(`assets`) 파일이 변경된 경우에는 서버를 재시작해야 할 수 있습니다.

**`onClientLOG`와 `onClientError` 안에 서버 전용 코드를 작성했는데 문제가 되나요?**
이 두 콜백은 `Tutisella().init()` 내부에 있으므로 서버에서만 실행됩니다. 파일 쓰기나 데이터베이스 작업을 여기에서 안전하게 수행할 수 있습니다.

## 요약

| 필요한 작업 | 사용 방법 |
|---|---|
| 자동 컴파일 및 라이브 새로고침 | `isDebugMode: true` |
| 프레임워크 메시지를 터키어로 설정 | `systemLanguage: .trTR` |
| 클라이언트 로그 처리 | `onClientLOG: (log) { ... }` |
| 클라이언트 오류 수신 | `onClientError: (error) { ... }` |
| 브라우저에서 서버로 로그 전송 | 클라이언트 이벤트에서 `print(...)` |
