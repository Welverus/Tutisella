# 서버와 클라이언트 통신

Tutisella!로 애플리케이션을 개발할 때 서버와 클라이언트 측 코드를 모두 Dart 프로그래밍 언어로 작성합니다. 하지만 이 코드들은 서로 다른 실행 환경에서 서로 다른 권한으로 실행됩니다.

서버는 데이터베이스에 연결하고, 파일 시스템에 접근하며, 비공개 API 키를 사용할 수 있습니다. 반면 클라이언트는 사용자의 브라우저에서 실행되며 사용자 인터페이스 관리를 담당합니다.

이 두 실행 환경의 경계를 정확히 이해하는 것은 안전하고 유지보수 가능한 Tutisella! 애플리케이션을 개발하는 데 매우 중요합니다.

이 장에서는 클라이언트 코드가 어떻게 컴파일되는지, 서버와 클라이언트가 어떻게 통신하는지, 그리고 민감한 정보를 어떻게 보호해야 하는지 살펴보겠습니다.

## 1. 서버와 클라이언트란 무엇인가요?

웹 애플리케이션에서 널리 사용되는 아키텍처 중 하나는 **Client-Server Architecture**, 즉 **클라이언트-서버 아키텍처**입니다.

이 아키텍처에서는 클라이언트가 서비스를 요청하고, 서버는 이 요청을 평가하여 적절한 응답을 생성합니다.

```text
┌─────────────────────┐
│      클라이언트      │
│                     │
│   사용자 인터페이스   │
│   브라우저 이벤트    │
│      DOM 관리       │
└──────────┬──────────┘
           │
           │ HTTP 요청
           ▼
┌─────────────────────┐
│        서버         │
│                     │
│     데이터베이스     │
│      권한 부여       │
│     비즈니스 로직    │
└──────────┬──────────┘
           │
           │ HTTP 응답
           ▼
       클라이언트
```

Tutisella! 내부에서 이 두 환경의 역할은 다음과 같이 분류할 수 있습니다.

| 작업 | 서버 | 클라이언트 |
|---|---|---|
| 초기 HTML 문서 생성 | 예 | 아니오 |
| 사용자 인터페이스 재평가 | 예 | 예 |
| 버튼 클릭 이벤트 수신 | 아니오 | 예 |
| 서버 데이터베이스에 직접 연결 | 예 | 아니오 |
| 비공개 API 키 저장 | 예 | 아니오 |
| 브라우저 기록 관리 | 아니오 | 예 |
| 서버 파일 시스템 접근 | 예 | 아니오 |
| 사용자 권한 검증 | 예 | 신뢰할 수 없음 |
| 브라우저의 IndexedDB 데이터 접근 | 아니오 | 예 |

**클라이언트 측에서 실행되는 코드는 사용자가 언제든 검사하고, 수정하고, 모방할 수 있다는 점을 항상 염두에 두어야 합니다.**

## 2. Tutisella!의 동작 아키텍처

Tutisella! 프로젝트를 생성할 때 다음과 같은 파일 구조를 보았습니다.

```text
my_app/
├── bin/
│   ├── my_app.dart
│   └── app.dart
├── assets/
└── pubspec.yaml
```

여기서 두 개의 서로 다른 Dart 파일이 핵심적인 역할을 수행합니다.

### my_app.dart

애플리케이션의 서버 측 진입점입니다.

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

void main() {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
  );
}
```

이 파일은 Dart VM 위에서 실행됩니다.

데이터베이스 연결, 서버 서비스, 비공개 설정 및 HTTP 요청 처리를 이 파일을 통해 구성할 수 있습니다.

### app.dart

애플리케이션의 페이지와 사용자 인터페이스를 정의하는 파일입니다.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      Block.h1('안녕하세요!'),
      Block.button(
        text: '클릭',
        onClick: (details) {
          print('버튼이 클릭되었습니다.');
        },
      ),
    ],
  ),
];
```

여기에는 매우 중요한 세부 사항이 있습니다.

**`app.dart`는 서버와 클라이언트 모두에서 사용됩니다.**

서버는 이 파일의 페이지 정의를 사용하여 HTML 문서를 생성합니다. 클라이언트는 동일한 페이지 정의가 JavaScript로 컴파일된 버전을 사용하여 인터페이스 상호작용을 관리합니다.

```text
                  app.dart
                     │
          ┌──────────┴──────────┐
          ▼                     ▼
      Dart VM              JavaScript
          │                     │
          ▼                     ▼
     HTML 생성              DOM 관리
    페이지 생성            이벤트 관리
     서버 작업           인터페이스 업데이트
```

따라서 `app.dart`와 클라이언트 컴파일에 포함되는 의존성들은 브라우저 환경에서 실행하기에 적합해야 합니다.

## 3. 클라이언트 코드는 어떻게 컴파일되나요?

다음 명령어로 Tutisella! 애플리케이션을 실행한다고 가정해 봅시다.

```bash
dart run bin/my_app.dart
```

`main()` 함수가 실행되고 `Tutisella().init()` 메서드가 호출됩니다.

이 과정에서 Tutisella!는 클라이언트 측에서 사용할 JavaScript 파일을 생성하기 위해 자체 컴파일 프로세스를 시작합니다.

Tutisella!의 클라이언트 컴파일 작업은 `compileClient()` 함수에 의해 수행됩니다.

### 1단계 | app.dart 파일 찾기

Tutisella!는 먼저 애플리케이션 진입 파일이 위치한 디렉터리를 확인합니다.

소스 코드에서는 이 작업이 다음과 같이 수행됩니다.

```dart
final directory = File.fromUri(Platform.script).parent;
final app = File("${directory.path}/app.dart");
```

그런 다음 `app.dart` 파일이 존재하는지 확인합니다.

이 파일을 찾을 수 없으면 컴파일 프로세스가 중단됩니다.

`app.dart` 파일이 진입 파일과 같은 디렉터리에 위치해야 하는 이유가 바로 이것입니다.

### 2단계 | 임시 진입 파일 생성

Dart 코드를 JavaScript로 컴파일하려면 클라이언트용 진입점이 필요합니다.

Tutisella!는 이 진입점을 자동으로 생성합니다.

생성된 임시 파일의 간소화된 내용은 다음과 같습니다.

```dart
import 'package:tutisella/client.dart';

import '../app.dart';

void main() {
  initClient(
    pages,
    buildId: '...',
  );
}
```

여기에는 애플리케이션의 서버 진입 파일인 `my_app.dart`가 임포트되지 않습니다.

클라이언트 컴파일은 `app.dart`와 그에 필요한 의존성을 기반으로 수행됩니다.

### 3단계 | 의존성 검사

Tutisella!는 컴파일 전에 서버와 클라이언트 측의 파일 의존성을 분석합니다.

클라이언트 환경에 적합하지 않은 라이브러리와 허용되지 않는 공용 파일을 탐지하려고 시도합니다.

이 과정은 이후 섹션에서 자세히 살펴보겠습니다.

### 4단계 | JavaScript 출력 생성

의존성 검사가 성공적으로 완료되면 Dart SDK의 JavaScript 컴파일러가 실행됩니다.

Tutisella!가 수행하는 작업의 간소화된 명령어는 다음과 같습니다.

```bash
dart compile js main.dart -o main.js
```

컴파일이 완료된 후 컴파일 중에 소스 파일이 변경되지 않았는지 검증하고, 승인된 출력물을 다음 위치로 이동합니다.

```text
build/
└── main.js
```

이 작업들을 수동으로 수행할 필요가 없습니다. Tutisella!가 전체 과정을 자동으로 관리합니다.

[소스 코드 보기 | compileClient](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile.dart)

[Dart | JavaScript 컴파일 작업](https://dart.dev/tools/dart-compile)

## 4. 어떤 코드가 브라우저로 전송되나요?

다음과 같은 프로젝트 구조를 가지고 있다고 가정해 봅시다.

```text
bin/
├── my_app.dart
├── app.dart
├── server/
│   ├── database.dart
│   ├── authentication.dart
│   └── configuration.dart
└── app/
    ├── home_page.dart
    ├── profile_page.dart
    └── components/
        └── profile_card.dart
```

서버 진입 파일이 다음과 같은 의존성을 가지고 있다고 가정합시다.

```dart
// my_app.dart

import 'package:tutisella/tutisella.dart';

import 'app.dart';
import 'server/database.dart';
import 'server/authentication.dart';
import 'server/configuration.dart';
```

`app.dart` 파일은 다음과 같은 의존성을 사용한다고 가정합시다.

```dart
// app.dart

import 'package:tutisella/tutisella.dart';

import 'app/home_page.dart';
import 'app/profile_page.dart';
```

이 경우 전체적인 의존성 관계는 다음과 같습니다.

```text
my_app.dart
├── server/database.dart
├── server/authentication.dart
├── server/configuration.dart
└── app.dart
    ├── app/home_page.dart
    └── app/profile_page.dart
        └── app/components/profile_card.dart
```

클라이언트 컴파일러는 `app.dart`를 통해 접근 가능하고 클라이언트용으로 선택된 의존성을 평가합니다.

| 파일 | 클라이언트 컴파일 범위에 포함되는가? |
|---|---|
| `my_app.dart` | 아니오 |
| `server/database.dart` | 아니오 |
| `server/authentication.dart` | 아니오 |
| `server/configuration.dart` | 아니오 |
| `app.dart` | 예 |
| `app/home_page.dart` | 예 |
| `app/profile_page.dart` | 예 |
| `app/components/profile_card.dart` | 예 |

이 표는 위에서 구성한 의존성 구조에 해당합니다.

파일이 `server`라는 이름의 디렉터리에 있다고 해서 그 자체로 보안이 보장되는 것은 아닙니다. 어떤 코드가 해당 파일을 임포트하는지가 결정적인 요소입니다.

예를 들어 다음과 같은 사용은 잘못된 것입니다.

```dart
// app.dart

import 'server/database.dart';
```

마찬가지로 간접적인 의존성도 문제를 일으킬 수 있습니다.

```text
app.dart
└── profile_page.dart
    └── profile_card.dart
        └── database.dart
```

`app.dart`가 `database.dart` 파일을 직접 임포트하지 않더라도 의존성 체인을 통해 이 파일에 도달하게 됩니다.

## 5. DependencyCheck와 보안 검사

Tutisella!는 서버 전용 코드가 실수로 클라이언트 컴파일에 포함될 위험을 줄이기 위해 `DependencyCheck`라는 의존성 검사 메커니즘을 사용합니다.

이 메커니즘은 AST를 통해 Dart 소스 코드를 분석합니다.

### AST란 무엇인가요?

AST는 **Abstract Syntax Tree**의 약자로, 한국어로 추상 구문 트리라고 합니다.

프로그래밍 언어로 작성된 소스 코드를 구조적으로 표현할 수 있게 해줍니다.

예를 들어 다음 Dart 코드를 살펴봅시다.

```dart
import 'database.dart';

void main() {
  connectDatabase();
}
```

이 코드의 매우 간소화된 AST 표현은 다음과 같이 생각할 수 있습니다.

```text
CompilationUnit
├── ImportDirective
│   └── database.dart
└── FunctionDeclaration
    ├── main
    └── MethodInvocation
        └── connectDatabase
```

Tutisella!는 의존성 검사 중 특히 다음 Dart 지시문을 분석합니다.

- `import`
- `export`
- `part`
- 조건부 임포트 및 익스포트

이 분석이 끝나면 서버와 클라이언트에 속한 의존성 목록이 생성됩니다.

```text
서버 의존성
         │
         ├── database.dart
         ├── authentication.dart
         └── book.dart
                   │
                   └── 공용 의존성
                   │
클라이언트 의존성
         │
         ├── book.dart
         ├── home_page.dart
         └── profile_page.dart
```

Tutisella!는 자체 공용 프레임워크 의존성과 허용된 파일을 고려하여 두 의존성 목록을 비교합니다.

허용되지 않은 충돌이 감지되면 컴파일 프로세스가 취소됩니다.

또한 클라이언트에서 사용할 수 없는 SDK 라이브러리도 검사합니다.

예를 들어 다음 라이브러리는 서버 파일 시스템과 운영체제 리소스에 접근할 수 있으므로 클라이언트 코드에서 사용할 수 없습니다.

```dart
import 'dart:io';
```

> 의존성 검사는 보안을 위한 보조 메커니즘입니다. 변수에 비밀번호나 API 키가 포함되어 있는지 자동으로 판단할 수는 없습니다. 민감한 데이터를 올바른 환경에 저장할 책임은 개발자에게 있습니다.

[소스 코드 보기 | DependencyCheck](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/dependency_check.dart)

## 6. SharedFiles로 공용 코드 사용하기

경우에 따라 서버와 클라이언트 양쪽에서 동일한 데이터 모델이나 유틸리티 함수가 필요할 수 있습니다.

예를 들어 도서를 나타내는 다음 Dart 클래스를 살펴봅시다.

```dart
class Book {
  final String id;
  final String title;
  final String author;

  const Book({
    required this.id,
    required this.title,
    required this.author,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'author': author,
  };

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: json['id'] as String,
      title: json['title'] as String,
      author: json['author'] as String,
    );
  }
}
```

이 클래스를 다음 위치에 저장했다고 가정해 봅시다.

```text
bin/
├── my_app.dart
├── app.dart
└── shared/
    └── book.dart
```

서버와 클라이언트 양쪽에서 사용할 이 파일은 `sharedFiles`를 통해 허용할 수 있습니다.

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'shared/book.dart',
  ],
);
```

파일 경로는 서버 진입 파일이 위치한 디렉터리를 기준으로 평가됩니다.

### 어떤 파일을 공유할 수 있나요?

| 파일 내용 | 공유가 적절한가? |
|---|---|
| 데이터 모델 | 예 |
| 수학적 계산 | 예 |
| 날짜 형식 지정 함수 | 예 |
| 일반 유효성 검사 함수 | 예 |
| 공개 상수 값 | 예 |
| 데이터베이스 연결 정보 | 아니오 |
| 비공개 API 키 | 아니오 |
| 암호화에 사용되는 비밀 키 | 아니오 |
| 서버 전용 인증 서비스 | 아니오 |

`sharedFiles` 매개변수는 파일의 공동 사용을 허용할 뿐입니다. 파일 내부의 정보를 숨기거나 암호화하지는 않습니다.

의존성 오류가 발생했을 때 해당 파일을 바로 `sharedFiles` 목록에 추가하기 전에 내용과 의존성을 먼저 검토해야 합니다.

## 7. 동일한 패키지가 두 개의 다른 환경에서 어떻게 동작하나요?

서버와 클라이언트 양쪽에서 다음 패키지를 사용하고 있다는 것을 눈치챘을 것입니다.

```dart
import 'package:tutisella/tutisella.dart';
```

그렇다면 동일한 패키지가 서로 다른 두 실행 환경의 기능을 어떻게 관리할까요?

Tutisella!는 이를 위해 Dart의 **Conditional Exports**, 즉 조건부 익스포트 기능을 활용합니다.

예를 들어 소스 코드에서 `Client` 클래스는 다음과 같이 익스포트됩니다.

```dart
export 'src/utils/network/client_server.dart'
    if (dart.library.js_interop)
        'src/utils/network/client_web.dart';
```

컴파일 환경에 따라 서로 다른 파일이 선택됩니다.

```text
                 Client
                    │
        ┌───────────┴───────────┐
        ▼                       ▼
      서버                   브라우저
        │                       │
client_server.dart       client_web.dart
```

브라우저 측에서는 `Client.send()`가 실제 HTTP 요청을 수행합니다.

서버 측 구현체는 이 메서드가 브라우저에서만 사용 가능하다는 점을 알리고 `null`을 반환합니다.

유사한 방식이 다음 구조에서도 사용됩니다.

- `Navigator`
- `State`
- `Session`
- `Assets`
- `TutisellaDB`
- Picker 시스템
- 애니메이션 시스템

이 메커니즘 덕분에 동일한 Dart 인터페이스를 통해 각 실행 환경에 적합한 구현체를 선택할 수 있습니다.

[소스 코드 보기 | Tutisella! 조건부 익스포트](https://github.com/Welverus/Tutisella/blob/main/lib/tutisella.dart)

[Dart | 조건부 임포트 및 익스포트](https://dart.dev/tools/pub/create-packages#conditionally-importing-and-exporting-library-files)

## 8. 첫 페이지 요청 시 어떤 일이 일어나나요?

사용자가 웹사이트를 처음 방문한다고 가정해 봅시다.

```text
http://localhost:8884/profile
```

브라우저는 해당 주소로 HTTP 요청을 보냅니다.

서버는 요청을 평가하고, 일치하는 페이지를 찾아 `builder` 함수를 실행하여 HTML 문서를 생성합니다.

이 방식을 **Server-Side Rendering (SSR)**이라고 합니다.

```text
브라우저
    │
    │ GET /profile
    ▼
Tutisella! 서버
    │
    ├── handle()
    ├── 페이지 매칭
    ├── builder(data)
    ├── Block.toHTML()
    └── HTML 문서
            │
            ▼
         브라우저
```

브라우저는 HTML 문서를 받은 후 내부에 포함된 JavaScript 파일을 로드합니다.

```html
<script defer src="/main.js"></script>
```

실제 애플리케이션에서는 파일 주소에 빌드 ID가 추가될 수도 있습니다.

JavaScript가 실행되면 Tutisella!는 클라이언트 측 초기화 작업을 수행합니다.

1. HTML 문서와 JavaScript 출력물의 빌드 ID를 확인합니다.
2. 서버가 전송한 페이지 데이터를 읽습니다.
3. 현재 페이지의 Block 구조를 다시 평가합니다.
4. 이벤트 리스너를 해당 HTML 요소에 연결합니다.
5. 내비게이션 시스템을 초기화합니다.
6. `pageStarted` 함수가 있는 경우 이를 실행합니다.

서버에서 생성된 HTML 문서를 클라이언트 측에서 상호작용 가능하게 만드는 과정을 일반적으로 **hydration**이라고 합니다.

### builder 함수가 여러 번 실행되는 이유는 무엇인가요?

다음 예제를 살펴봅시다.

```dart
Page(
  path: '/',
  builder: (data) {
    print('페이지를 생성하는 중입니다.');

    return [
      Block.h1('홈페이지'),
    ];
  },
)
```

이 함수는 서버가 HTML 문서를 생성할 때와 클라이언트가 인터페이스를 준비할 때 모두 실행될 수 있습니다.

또한 `setState()` 호출이나 앱 내 페이지 전환 중에도 다시 평가될 수 있습니다.

따라서 `builder` 내부에서는 다음과 같은 부수 효과가 있는 작업을 수행하지 않아야 합니다.

- 데이터베이스에 새 레코드 추가하기.
- 결제 프로세스 시작하기.
- 이메일 발송하기.
- 계속해서 새로운 타이머 생성하기.
- 매 평가마다 HTTP 요청 보내기.

`builder` 함수의 핵심 책임은 주어진 데이터를 바탕으로 사용자 인터페이스를 구성하는 것입니다.

[소스 코드 보기 | 서버 측 HTML 생성](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart)

[소스 코드 보기 | 클라이언트 초기화 메커니즘](https://github.com/Welverus/Tutisella/blob/main/lib/client.dart)

[소스 코드 보기 | 반응형 클라이언트](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart)

## 9. 서버에서 클라이언트로 데이터 전달하기

서버에서 얻은 데이터를 페이지로 전달하려면 `Server.getPage()` 메서드를 사용할 수 있습니다.

```dart
handle: (request) async {
  if (request.url.path == 'profile') {
    return Server.getPage(
      '/profile',
      data: {
        'username': 'JeaFriday',
        'level': 15,
      },
    );
  }

  return null;
},
```

이후 `app.dart` 내부에서 이 데이터를 사용할 수 있습니다.

```dart
Page(
  path: '/profile',
  builder: (data) => [
    Block.h1(data['username']),
    Block.p('레벨: ${data['level']}'),
  ],
)
```

그렇다면 이 데이터는 서버와 클라이언트 사이에서 어떻게 전달될까요?

Tutisella!는 페이지에 전달된 `data` 객체를 먼저 JSON 형식으로 변환합니다.

```dart
final json = jsonEncode(data);
```

그런 다음 UTF-8 및 Base64 인코딩을 적용합니다.

```dart
final encodedData = base64Encode(
  utf8.encode(json),
);
```

얻어진 값은 HTML 문서의 `head` 섹션에 추가됩니다.

```html
<meta
  name="tutisella-page-data"
  content="..."
>
```

클라이언트가 초기화될 때 이 데이터를 읽고 디코딩하여 다시 Dart `Map` 객체로 변환합니다.

```dart
final data = jsonDecode(
  utf8.decode(
    base64Decode(encodedData),
  ),
);
```

이를 통해 서버와 클라이언트가 동일한 페이지 데이터를 기반으로 인터페이스를 구성할 수 있습니다.

### Base64는 안전한가요?

**Base64는 인코딩 방식일 뿐입니다. 암호학적 기밀성을 제공하지 않습니다.**

브라우저로 전송된 Base64 데이터는 쉽게 디코딩할 수 있습니다.

다음과 같은 사용은 심각한 보안 문제를 일으킵니다.

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': 'JeaFriday',
    'password': '비밀번호',
    'privateApiKey': '비밀-키',
  },
);
```

`builder` 내부에서 `username` 값만 화면에 표시하더라도 나머지 필드들 역시 HTML 문서에 포함됩니다.

따라서 클라이언트에 꼭 필요한 필드만 전송해야 합니다.

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': user.username,
    'profileImage': user.profileImage,
  },
);
```

또한 전송되는 데이터는 JSON 형식으로 변환 가능해야 합니다.

## 10. Client.send로 서버에 요청 보내기

사용자가 페이지를 방문한 후 서버와 다시 통신해야 하는 경우가 있습니다.

예를 들어 다음과 같은 작업이 있습니다.

- 상품의 재고 상태 조회하기.
- 사용자 정보 업데이트하기.
- 도서를 즐겨찾기에 추가하기.
- 사용자 로그인 처리하기.
- 검색 결과 가져오기.

Tutisella!는 이러한 작업을 위해 세 가지 핵심 메서드를 제공합니다.

| 메서드 | 실행 환경 | 역할 |
|---|---|---|
| `Client.send()` | 클라이언트 | 서버로 JSON 데이터를 전송합니다. |
| `Server.read()` | 서버 | HTTP 요청을 검증하고 데이터를 읽습니다. |
| `Server.reply()` | 서버 | JSON 형식의 응답을 생성합니다. |

통신 과정은 다음과 같이 진행됩니다.

```text
클라이언트                           서버
   │                                  │
   │ Client.send()                    │
   │─────────────────────────────────►│
   │          HTTP POST               │
   │                                  │
   │                          Server.read()
   │                                  │
   │                            작업 처리
   │                                  │
   │                         Server.reply()
   │◄─────────────────────────────────│
   │           JSON 응답              │
   │                                  │
   ▼                                  ▼
인터페이스 업데이트
```

### Client.send()

```dart
final result = await Client.send(
  '/api/books/find',
  {
    'id': '42',
  },
);
```

이 작업은 동일 출처(same-origin)로 HTTP `POST` 요청을 보냅니다.

요청 본문은 JSON 형식입니다.

```json
{
  "id": "42"
}
```

Tutisella!는 필요한 HTTP 헤더를 자동으로 생성합니다.

```http
Content-Type: application/json; charset=utf-8
Accept: application/json
X-Tutisella-Request: 1
```

### Server.read()

서버에 도달한 요청은 `handle` 내부에서 읽을 수 있습니다.

```dart
final data = await Server.read(request);

if (data == null) return null;

final id = data['id'];
```

`Server.read()`는 검증에 실패하면 `null`을 반환합니다. Tutisella!는 해당 오류 응답을 자동으로 준비합니다.

### Server.reply()

서버에서 수행한 작업의 결과를 클라이언트로 전송할 때 사용합니다.

```dart
return Server.reply({
  'success': true,
  'title': 'Çalıkuşu',
});
```

클라이언트 측에서는 성공적인 응답을 `Map<String, dynamic>` 형태로 받습니다.

```dart
if (result != null) {
  print(result['title']);
}
```

실패한 HTTP 응답, 연결 오류 또는 유효하지 않은 JSON 응답의 경우 `Client.send()`는 오류를 기록하고 `null`을 반환합니다.

[소스 코드 보기 | Client.send](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/client_web.dart)

[소스 코드 보기 | Server.read 및 Server.reply](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/server.dart)

## 11. 실전 예제: 도서 재고 조회

도서 판매 애플리케이션을 개발하고 있다고 가정해 봅시다.

서버에는 도서의 제목, 번호, 그리고 창고에 남아 있는 총 수량이 저장되어 있습니다.

사용자가 도서의 재고 유무를 확인할 수 있도록 하고 싶습니다. 하지만 창고에 몇 권이 남아 있는지는 비즈니스상 비공개 정보입니다.

이 예제를 통해 서버와 클라이언트 간의 데이터 분리를 살펴봅시다.

### 서버 | my_app.dart

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

const book = (
  id: '42',
  title: 'Çalıkuşu',
  stock: 7,
);

Future<void> main() async {
  await Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
    handle: handleRequest,
  );
}

Future<Response?> handleRequest(Request request) async {
  if (request.url.path.isEmpty) {
    if (request.method != 'GET' &&
        request.method != 'HEAD') {
      return Response(
        405,
        headers: {'Allow': 'GET, HEAD'},
      );
    }

    return Server.getPage(
      '/',
      data: {
        'id': book.id,
        'title': book.title,
      },
    );
  }

  if (request.url.path != 'api/stock') {
    return null;
  }

  final body = await Server.read(request);

  if (body == null) return null;

  final id = body['id'];

  if (id is! String || id.isEmpty) {
    return Server.reply(
      {'error': '유효하지 않은 도서 번호입니다.'},
      statusCode: 400,
    );
  }

  if (id != book.id) {
    return Server.reply(
      {'error': '도서를 찾을 수 없습니다.'},
      statusCode: 404,
    );
  }

  return Server.reply({
    'available': book.stock > 0,
  });
}
```

### 클라이언트 | app.dart

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      Block.h1(data['title'] as String),

      Block.button(
        text: '재고 상태 확인',
        onClick: (details) async {
          final result = await Client.send(
            '/api/stock',
            {
              'id': data['id'],
            },
          );

          if (result == null) {
            State('status').setText(
              '재고 정보를 가져오지 못했습니다.',
            );

            return;
          }

          State('status').setText(
            result['available'] == true
                ? '재고가 있습니다.'
                : '재고가 없습니다.',
          );
        },
      ),

      Block.p(
        '',
        id: 'status',
      ),
    ],
  ),
];
```

### 데이터 흐름 살펴보기

사용자가 메인 페이지를 방문하면 서버는 다음 페이지 데이터를 전송합니다.

```json
{
  "id": "42",
  "title": "Çalıkuşu"
}
```

사용자가 재고 조회 버튼을 클릭하면 클라이언트는 다음 데이터를 전송합니다.

```json
{
  "id": "42"
}
```

서버는 내부적으로 보유한 재고 수량을 평가합니다.

```dart
book.stock > 0
```

그런 다음 연산 결과만 클라이언트로 전송합니다.

```json
{
  "available": true
}
```

이 예제에서는 서버가 보유한 정보와 클라이언트가 접근할 수 있는 정보 사이에 의도적인 경계를 두었습니다.

| 정보 | 서버 | 클라이언트 |
|---|---|---|
| 도서 번호 | `42` | `42` |
| 도서 제목 | Çalıkuşu | Çalıkuşu |
| 재고 수량 | `7` | 전송되지 않음 |
| 재고 상태 | `true` | `true` |

실제 애플리케이션에서는 `book` 변수 대신 데이터베이스에서 조회한 레코드를 사용할 수 있습니다. 통신의 기본 원칙은 동일합니다.

## 12. 민감한 정보는 어떻게 보관해야 하나요?

애플리케이션을 개발할 때 다음과 같은 민감한 정보가 필요할 수 있습니다.

- 데이터베이스 사용자 이름 및 비밀번호
- 비공개 API 키
- 이메일 서비스 접근 정보
- 결제 시스템 키
- 서명 및 암호화 키

이러한 정보는 클라이언트 컴파일에 포함되어서는 안 됩니다.

### 잘못된 사용 예시

```dart
// app.dart

const apiKey = 'PRIVATE_API_KEY';
```

이 값이 클라이언트 측 작업에서 사용되면 JavaScript 출력물에 포함될 수 있습니다.

변수를 private으로 선언해도 이 문제는 해결되지 않습니다.

```dart
const _apiKey = 'PRIVATE_API_KEY';
```

Dart의 `_` 문자는 라이브러리 수준에서 접근을 제한할 뿐입니다. 컴파일된 애플리케이션 내부 값의 기밀성을 보장하지는 않습니다.

### 서버 환경 변수 사용하기

민감한 정보는 서버의 실행 환경에서 가져올 수 있습니다.

```dart
// server/configuration.dart

import 'dart:io';

class ServerConfig {
  static String? get apiKey {
    return Platform.environment['PRIVATE_API_KEY'];
  }
}
```

이 파일은 서버 측에서만 사용해야 합니다.

```dart
// my_app.dart

import 'server/configuration.dart';
```

서비스 호출을 수행하기 전에 필요한 설정을 확인할 수 있습니다.

```dart
final apiKey = ServerConfig.apiKey;

if (apiKey == null || apiKey.isEmpty) {
  return Server.reply(
    {'error': '서비스를 사용할 수 없습니다.'},
    statusCode: 503,
  );
}
```

클라이언트는 수행하려는 작업을 자신의 서버에 알립니다. 서버는 필요한 비공개 키를 사용하여 외부 서비스와 통신한 뒤, 클라이언트에게는 공유 가능한 결과만 전송합니다.

```text
브라우저
    │
    │ 작업 요청
    ▼
Tutisella! 서버
    │
    │ 비공개 API 키
    ▼
외부 서비스
    │
    │ 서비스 응답
    ▼
Tutisella! 서버
    │
    │ 공유 가능한 결과
    ▼
브라우저
```

[Dart | Platform.environment](https://api.dart.dev/dart-io/Platform/environment.html)

### Assets 디렉터리 주의사항

Tutisella! 프로젝트의 `assets` 디렉터리는 브라우저에 공개될 리소스를 보관하는 곳입니다.

```text
assets/
├── images/
├── fonts/
├── docs/
└── config.json
```

예를 들어 `config.json` 파일은 다음 주소를 통해 접근할 수 있습니다.

```text
http://localhost:8884/assets/config.json
```

따라서 비공개 설정 파일, 데이터베이스 백업, `.env` 파일 및 비밀 키를 `assets` 디렉터리에 저장해서는 안 됩니다.

서버에서 `Assets.readFile()` 또는 `Assets.readJson()`으로만 파일을 읽는다고 해서 그 파일이 비공개가 되는 것은 아닙니다.

## 13. 클라이언트에서 오는 데이터 신뢰하기

서버와 클라이언트 통신에서 중요한 보안 원칙 중 하나는 클라이언트로부터 오는 모든 데이터를 검증하는 것입니다.

쇼핑몰 애플리케이션에서 다음과 같은 요청이 전송된다고 가정해 봅시다.

```dart
await Client.send(
  '/api/purchase',
  {
    'productId': '42',
    'price': 500,
    'quantity': 1,
  },
);
```

사용자는 브라우저에서 전송되는 이 요청을 변조할 수 있습니다.

클라이언트가 보낸 가격 값만을 믿고 처리하는 서버는 잘못된 가격으로 결제를 진행할 수 있습니다.

더 적절한 방식은 클라이언트가 구매하고자 하는 상품과 수량만 알리는 것입니다.

```dart
await Client.send(
  '/api/purchase',
  {
    'productId': '42',
    'quantity': 1,
  },
);
```

그러면 서버가 다음 작업을 직접 수행합니다.

1. 사용자의 신원을 인증합니다.
2. 데이터베이스에서 해당 상품을 찾습니다.
3. 요청된 수량의 유효성을 검사합니다.
4. 신뢰할 수 있는 데이터 소스에서 최신 가격을 조회합니다.
5. 재고 상태를 확인합니다.
6. 총 금액을 계산합니다.
7. 사용자의 작업 권한을 검증합니다.
8. 필요한 조건이 충족되면 작업을 실행합니다.

사용자 역할과 접근 권한에도 동일한 원칙이 적용됩니다.

```dart
if (isAdmin) {
  // 관리자 패널 표시
}
```

클라이언트 측에서 관리자 버튼을 숨긴다고 해서 해당 서버 작업이 권한 없는 사용자에게 차단되는 것은 아닙니다.

**권한 부여 결정은 항상 서버에서 내려야 합니다.**

## 14. Tutisella!의 통신 제어

Tutisella! 내부의 `Client.send()`와 `Server.read()`는 정해진 통신 규칙에 따라 동작합니다.

| 제어 항목 | 기본 동작 |
|---|---|
| HTTP 메서드 | `POST` |
| 콘텐츠 유형 | `application/json` |
| 요청 본문 | JSON 객체 |
| 클라이언트 요청 크기 제한 | 1 MiB |
| 서버 읽기 크기 제한 | 1 MiB |
| 클라이언트 타임아웃 | 20초 |
| 서버 읽기 타임아웃 | 10초 |
| 클라이언트 요청 출처 | 동일 출처 |
| HTTP 리디렉션 | `Client.send()`에 의해 거부됩니다. |

서버 측의 일부 검증 오류는 다음 HTTP 상태 코드로 표현됩니다.

| HTTP 코드 | 설명 |
|---|---|
| `400` | 유효하지 않은 JSON 또는 데이터 구조 |
| `403` | 허용되지 않은 요청 출처 또는 요청 헤더 누락 |
| `404` | 해당 작업을 찾을 수 없음 |
| `405` | 지원되지 않는 HTTP 메서드 |
| `408` | 요청 읽기 시간 초과 |
| `413` | 요청 크기가 제한을 초과함 |
| `415` | 지원되지 않는 콘텐츠 유형 |
| `500` | 예기치 않은 서버 오류 |

이러한 제어 기능은 데이터 전송을 규격화하고 특정 유효하지 않은 요청을 거부합니다.

하지만 `X-Tutisella-Request` 헤더가 존재하거나 요청이 예상된 JSON 구조를 갖추고 있다고 해서 사용자의 신원이 증명되는 것은 아닙니다.

인증, 세션 관리, 접근 권한 및 애플리케이션별 데이터 검증 작업은 별도로 구현해야 합니다.

## 15. 권장 프로젝트 아키텍처

Tutisella! 애플리케이션이 커질수록 서버, 클라이언트, 공용 코드를 서로 다른 디렉터리에 구성하면 개발 과정이 훨씬 수월해집니다.

```text
my_app/
│
├── bin/
│   ├── my_app.dart
│   ├── app.dart
│   │
│   ├── server/
│   │   ├── configuration.dart
│   │   ├── database.dart
│   │   ├── handle.dart
│   │   ├── authentication.dart
│   │   └── services/
│   │       ├── book_service.dart
│   │       └── user_service.dart
│   │
│   ├── app/
│   │   ├── pages/
│   │   │   ├── home_page.dart
│   │   │   └── profile_page.dart
│   │   ├── components/
│   │   │   └── book_card.dart
│   │   └── services/
│   │       └── book_client.dart
│   │
│   └── shared/
│       └── models/
│           ├── book.dart
│           └── public_user.dart
│
├── assets/
│   ├── images/
│   ├── fonts/
│   └── docs/
│
├── build/
└── pubspec.yaml
```

이 디렉터리 구조는 아키텍처 권장 사항입니다. Tutisella!가 애플리케이션의 모든 하위 디렉터리를 이 방식으로 구성하도록 강제하지는 않습니다.

중요한 것은 파일 간의 의존성을 올바르게 관리하는 것입니다.

```text
          서버             클라이언트
            │                  │
            │                  │
            └───────┬──────────┘
                    ▼
                공용 코드
```

공용 코드는 서버와 클라이언트 모두에서 사용할 수 있습니다. 클라이언트 측 코드는 서버 전용 의존성을 임포트해서는 안 됩니다.

## 요약

Tutisella!는 동일한 프로그래밍 언어로 서버와 클라이언트 애플리케이션을 모두 개발할 수 있게 해줍니다. 하지만 두 실행 환경 사이에는 명확한 보안 경계가 존재합니다.

Tutisella! 애플리케이션을 개발할 때는 다음 원칙을 지켜야 합니다.

1. `app.dart` 파일이 서버와 클라이언트 모두에서 사용된다는 점을 잊지 마세요.
2. 서버 전용 작업은 진입 파일이나 서버 모듈에서 수행하세요.
3. 클라이언트 의존성에 비밀 정보를 포함하지 마세요.
4. `sharedFiles` 매개변수는 의도적으로 공유할 파일에만 사용하세요.
5. `Server.getPage()`와 `Server.reply()`를 통해 전송되는 모든 데이터는 사용자가 읽을 수 있다고 가정하세요.
6. 클라이언트에서 오는 데이터는 서버 측에서 검증하세요.
7. 인증 및 권한 부여 결정은 서버에서 수행하세요.
8. `assets` 디렉터리에는 공개 가능한 파일만 보관하세요.
9. 오류 메시지나 로그 기록에 민감한 정보를 포함하지 마세요.
10. 운영 환경에서는 클라이언트와 서버 간의 통신을 HTTPS로 수행하세요.

## 소스 코드

Tutisella!의 서버와 클라이언트 아키텍처를 더 자세히 살펴보려면 다음 소스 파일을 참고하세요.

| 소스 | 역할 |
|---|---|
| [initialize.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/services/initialize.dart) | 서버 초기화 및 HTTP 요청 관리 |
| [compile.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile.dart) | Dart 코드를 JavaScript로 컴파일 |
| [compile_debug.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile_debug.dart) | 개발 모드에서 재컴파일 |
| [dependency_check.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/dependency_check.dart) | AST 기반 의존성 검사 |
| [page_renderer.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart) | HTML 생성 및 페이지 데이터 전달 |
| [client.dart](https://github.com/Welverus/Tutisella/blob/main/lib/client.dart) | 클라이언트 초기화 및 로그 시스템 |
| [reactive_web.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart) | 클라이언트 인터페이스 및 DOM 관리 |
| [server.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/server.dart) | HTTP 요청 읽기 및 응답 |
| [client_web.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/client_web.dart) | 브라우저에서 서버로 데이터 전송 |
| [tutisella.dart](https://github.com/Welverus/Tutisella/blob/main/lib/tutisella.dart) | 플랫폼별 조건부 익스포트 |
