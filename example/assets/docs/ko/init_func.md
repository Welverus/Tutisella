# 초기화 함수

Dart 애플리케이션이 실행을 시작하는 지점은 `main()` 함수입니다. Tutisella! 애플리케이션에서는 이 함수 안에서 `Tutisella` 객체를 생성하고 `init()` 메서드를 호출합니다.

`init()` 메서드는 애플리케이션 설정부터 클라이언트 코드 컴파일, HTTP 서버 시작, 들어오는 요청 처리에 이르기까지 다양한 작업을 담당합니다.

이 섹션에서는 `init()` 메서드의 매개변수와 애플리케이션 초기화 과정에서 수행되는 작업을 살펴봅니다.

## 1. 애플리케이션 시작하기

Tutisella! 애플리케이션을 시작하는 가장 기본적인 방법은 다음과 같습니다.

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

void main() {
  Tutisella().init(pages);
}
```

이 방식에서는 Tutisella!가 모든 설정 옵션에 대해 기본값을 사용합니다.

개발 과정에서는 일반적으로 다음 설정을 사용하는 것을 권장합니다.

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

`init()`은 비동기로 동작하며 `Future<void>`를 반환하는 메서드입니다. 초기화 작업이 완료될 때까지 기다리려면 `await`를 사용할 수 있습니다.

```dart
Future<void> main() async {
  await Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
  );
}
```

[소스 코드 보기 | Tutisella 클래스 및 init 메서드](https://github.com/Welverus/Tutisella/blob/main/lib/src/services/initialize.dart)

## 2. Init 매개변수

`init()` 메서드의 소스 코드 정의는 다음과 같습니다.

```dart
Future<void> init(
  List<Page> Function() pages, {
  PrintLang systemLanguage = PrintLang.enEN,
  List<String> languages = const [],
  String? defaultLanguage,
  bool iWorkJustDesign = false,
  bool isDebugMode = false,
  List<String> sharedFiles = const [],
  Seo seo = const Seo(),
  Map<String, dynamic> manifestData = const {},
  bool generateDocker = true,
  String? dockerImage,
  FileUpload? fileUpload,
  int maxConcurrentRequests = 100,
  int maxQueuedRequests = 1000,
  Duration requestQueueTimeout = const Duration(seconds: 5),
  bool gzipEnabled = true,
  int gzipLevel = 6,
  int gzipMinSize = 1024,
  FutureOr<Response?> Function(Request request)? handle,
  Function(String e)? onClientError,
  Function(String log)? onClientLOG,
})
```

이 매개변수 중 첫 번째만 필수이며, 나머지 매개변수는 애플리케이션의 필요에 따라 설정할 수 있습니다.

| 매개변수 | 기본값 | 역할 |
|---|---|---|
| `pages` | 필수 | 애플리케이션의 페이지를 제공하는 함수입니다. |
| `systemLanguage` | `.enEN` | 시스템 메시지의 언어를 지정합니다. |
| `languages` | `[]` | 지원되는 애플리케이션 언어입니다. 빈 목록은 다국어 라우팅을 비활성화합니다. |
| `defaultLanguage` | `null` | 기본 애플리케이션 언어입니다. 지정되지 않거나 지원되지 않으면 목록의 첫 번째 언어가 사용됩니다. |
| `iWorkJustDesign` | `false` | 이전 빌드를 사용하기 위한 레거시 설정 옵션입니다. |
| `isDebugMode` | `false` | 개발 모드를 제어합니다. |
| `sharedFiles` | `[]` | 서버와 클라이언트 간 공유가 허용된 파일을 지정합니다. |
| `seo` | `Seo()` | 애플리케이션의 전역 SEO 설정을 지정합니다. |
| `manifestData` | `{}` | 웹 애플리케이션 매니페스트를 사용자 정의합니다. |
| `generateDocker` | `true` | Docker 설정 파일 생성을 제어합니다. |
| `dockerImage` | `null` | Docker 기본 이미지를 지정합니다. |
| `fileUpload` | `null` | 파일 업로드 시스템을 설정합니다. |
| `maxConcurrentRequests` | `100` | 동시에 처리할 수 있는 요청 수를 지정합니다. |
| `maxQueuedRequests` | `1000` | 대기열에서 대기할 수 있는 요청 수를 지정합니다. |
| `requestQueueTimeout` | `5초` | 요청이 대기열에서 대기할 수 있는 시간을 지정합니다. |
| `gzipEnabled` | `true` | Gzip 압축을 제어합니다. |
| `gzipLevel` | `6` | 압축 수준을 지정합니다. |
| `gzipMinSize` | `1024` | 압축을 위한 최소 응답 크기를 바이트 단위로 지정합니다. |
| `handle` | `null` | 들어오는 HTTP 요청을 처리하는 데 사용됩니다. |
| `onClientError` | `null` | 클라이언트에서 보고된 오류를 수집합니다. |
| `onClientLOG` | `null` | 클라이언트에서 전달된 기타 로그 기록을 수집합니다. |

## 3. Pages 함수

`init()` 메서드의 첫 번째 매개변수는 다음 타입을 가집니다.

```dart
List<Page> Function() pages
```

이 표현식은 매개변수를 받지 않고 `List<Page>`를 반환하는 함수를 나타냅니다.

`app.dart` 파일 내에서 다음과 같이 정의할 수 있습니다.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      .h1('홈'),
    ],
  ),
  Page(
    path: '/about',
    builder: (data) => [
      .h1('소개'),
    ],
  ),
];
```

여기서 주의해야 할 중요한 세부 사항이 있습니다.

```dart
Tutisella().init(pages);
```

위 사용법은 올바릅니다.

```dart
Tutisella().init(pages());
```

이 사용법은 타입 불일치를 유발합니다.

| 표현식 | 타입 |
|---|---|
| `pages` | `List<Page> Function()` |
| `pages()` | `List<Page>` |

`pages` 표현식은 함수 자체를 나타내며, `pages()` 표현식은 함수를 실행한 결과로 얻은 목록을 나타냅니다.

Tutisella!는 필요할 때 페이지 목록을 다시 생성할 수 있도록 함수 자체를 전달받습니다.

따라서 `pages()` 내부에서는 데이터베이스 연결 설정이나 파일 생성처럼 한 번만 실행되어야 하는 작업을 피해야 합니다.

또한 Tutisella!는 클라이언트 코드를 컴파일할 때 진입 파일이 위치한 디렉터리의 `app.dart` 파일을 가져와 그 안의 `pages` 함수를 사용합니다. 따라서 이 파일의 이름, 위치, 그리고 함수의 이름이 중요합니다.

[Dart | 함수 및 함수 타입](https://dart.dev/language/functions)

[소스 코드 보기 | 클라이언트 컴파일러](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile.dart)

## 4. 개발 모드와 배포 모드

Tutisella!에는 두 가지 기본 실행 모드가 있습니다. 어떤 모드를 사용할지는 `isDebugMode` 매개변수가 결정합니다.

### 개발 모드

```dart
Tutisella().init(
  pages,
  isDebugMode: true,
);
```

개발 모드가 활성화되면 Tutisella!는 프로젝트 내 Dart 파일의 변경 사항을 추적합니다.

변경이 감지되면 클라이언트 코드가 다시 컴파일됩니다. 컴파일에 성공하면 브라우저가 새 버전을 감지하고 페이지를 새로고침합니다.

이 메커니즘을 **Live Reload**라고 합니다.

Tutisella!는 500밀리초 간격으로 파일 변경 사항을 확인합니다.

서버 측에서 실행되는 `handle`, `init()` 설정 또는 기타 서버 코드에 가한 변경 사항을 적용하려면 애플리케이션을 다시 시작해야 합니다.

### 배포 모드

```dart
Tutisella().init(
  pages,
  isDebugMode: false,
);
```

배포 모드는 기본 실행 모드입니다. 클라이언트 코드가 컴파일되고, 배포 파일이 준비되며, 활성화된 경우 정적 페이지 출력이 생성됩니다.

| 기능 | 개발 모드 | 배포 모드 |
|---|---|---|
| `isDebugMode` | `true` | `false` |
| 서버 주소 | `127.0.0.1` | `0.0.0.0` |
| 포트 | `8884` | `8884` |
| JavaScript 컴파일 | 있음 | 있음 |
| 자동 재컴파일 | 있음 | 없음 |
| Live Reload | 있음 | 없음 |
| 정적 페이지 생성 | 없음 | 선택 사항 |
| Docker 파일 생성 | 없음 | 선택 사항 |
| 강제 `noindex` | 있음 | 없음 |

`0.0.0.0` 주소는 서버가 사용 가능한 모든 IPv4 네트워크 인터페이스에서 수신 대기하도록 합니다. 따라서 배포 모드에서 네트워크를 통한 애플리케이션 접근 가능 여부는 방화벽 및 네트워크 설정에 따라 달라집니다.

### iWorkJustDesign

```dart
iWorkJustDesign: true,
```

이 매개변수는 현재 소스 코드에 계속 남아 있습니다. 그러나 최신 구현에서는 보안상의 이유로 이전 JavaScript 빌드를 재사용하는 것이 허용되지 않습니다.

매개변수가 활성화되어 있더라도 배포 모드에서는 새로운 빌드가 수행됩니다.

[소스 코드 보기 | DebugCompiler](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile_debug.dart)

## 5. 시스템 언어

`systemLanguage`는 Tutisella!가 생성하는 시스템 메시지를 어떤 언어로 표시할지 지정합니다.

```dart
Tutisella().init(
  pages,
  systemLanguage: PrintLang.trTR,
);
```

사용 가능한 언어 옵션은 다음과 같습니다.

| 값 | 언어 |
|---|---|
| `PrintLang.trTR` | 튀르키예어 |
| `PrintLang.enEN` | 영어 |

Dart의 컨텍스트 기반 축약 표기법을 활용하여 다음과 같이 사용할 수도 있습니다.

```dart
systemLanguage: .trTR,
```

이 매개변수는 빌드 메시지, 경고, 오류 알림 및 지원되는 기타 시스템 로그에 영향을 줍니다.

웹 사이트의 콘텐츠 언어는 `Seo` 클래스의 `language` 매개변수로 지정할 수 있습니다.

## 6. SEO 및 Manifest 설정

Tutisella!를 사용하면 `init()`을 통해 애플리케이션의 모든 페이지에 적용되는 공통 SEO 정보를 정의할 수 있습니다.

```dart
Tutisella().init(
  pages,
  seo: const Seo(
    siteUrl: 'https://example.com',
    siteName: '내 서재',
    title: '내 서재',
    description: '개인 도서 컬렉션.',
    language: 'tr',
    locale: 'tr_TR',
    author: 'JeaFriday',
    favicon: '/assets/images/favicon.png',
    faviconType: 'image/png',
  ),
);
```

여기에 정의된 정보는 애플리케이션의 전역 SEO 설정을 구성합니다.

특정 페이지에 고유한 SEO 정보가 있는 경우 Tutisella!는 전역 설정과 페이지별 설정을 병합합니다. 페이지 수준에서 정의된 값이 우선순위를 가집니다.

### Manifest

웹 애플리케이션 매니페스트는 브라우저에 애플리케이션의 이름, 아이콘, 시작 URL, 표시 방식 등의 정보를 제공하는 JSON 문서입니다.

```dart
Tutisella().init(
  pages,
  manifestData: {
    'name': '내 서재',
    'short_name': '서재',
    'start_url': '/',
    'display': 'standalone',
    'background_color': '#FFFFFF',
    'theme_color': '#171717',
  },
);
```

Tutisella!는 매니페스트에 필요한 기본 값을 SEO 설정에서 생성합니다. `manifestData`에 전달한 값은 해당하는 기본 필드를 덮어씁니다.

초기화 과정에서는 다음 파일들이 자동으로 생성됩니다.

```text
build/
├── main.js
├── manifest.json
├── robots.txt
└── sitemap.xml
```

| 파일 | 역할 |
|---|---|
| `main.js` | 브라우저에서 실행될 컴파일된 Dart 코드를 포함합니다. |
| `manifest.json` | 웹 애플리케이션의 매니페스트 정보를 포함합니다. |
| `robots.txt` | 검색 엔진 크롤러를 위한 규칙을 포함합니다. |
| `sitemap.xml` | 검색 엔진에 제공되는 페이지 주소를 포함합니다. |

[소스 코드 보기 | SEO 설정](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/seo.dart)

[소스 코드 보기 | 배포 파일 생성](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/deployment_files.dart)

## 7. SharedFiles 및 종속성 검사

Tutisella! 애플리케이션에서 Dart 코드는 두 가지 서로 다른 실행 환경에서 사용될 수 있습니다.

- 서버에서 실행되는 Dart 코드.
- JavaScript로 컴파일되어 브라우저에서 실행되는 Dart 코드.

이 두 환경이 접근할 수 있는 리소스는 서로 다릅니다. 예를 들어 서버에서 사용하는 데이터베이스 연결이나 비공개 API 키가 클라이언트 코드에 포함되면 심각한 보안 문제가 발생할 수 있습니다.

Tutisella!는 컴파일 중에 서버와 클라이언트의 종속성을 검사하여 허용되지 않은 파일 공유를 감지합니다.

하지만 일부 파일은 두 환경 모두에서 사용하고 싶을 수 있습니다.

```text
bin/
├── my_app.dart
├── app.dart
├── server/
│   └── database.dart
└── shared/
    └── book.dart
```

예를 들어 `book.dart` 안에 서버와 클라이언트 모두에서 사용할 데이터 모델이 있다고 가정해 보겠습니다.

```dart
class Book {
  final String title;
  final String author;

  const Book({
    required this.title,
    required this.author,
  });
}
```

이 파일을 두 환경 간에 공유하도록 명시적으로 허용할 수 있습니다.

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'shared/book.dart',
  ],
);
```

파일 경로는 애플리케이션 진입 파일이 위치한 디렉터리를 기준으로 확인됩니다.

`sharedFiles`에 추가하는 파일이 브라우저 환경에서 실행되기에 적합하며 민감한 정보를 포함하지 않는지 확인해야 합니다.

[소스 코드 보기 | DependencyCheck](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/dependency_check.dart)

## 8. 요청 대기열 및 동시성

웹 서버에는 동시에 많은 수의 HTTP 요청이 전송될 수 있습니다. 서버의 리소스 소비를 제어하기 위해 Tutisella! 내부에는 요청 대기열 메커니즘이 포함되어 있습니다.

```dart
Tutisella().init(
  pages,
  maxConcurrentRequests: 100,
  maxQueuedRequests: 1000,
  requestQueueTimeout: const Duration(seconds: 5),
);
```

이 설정에서는 서버가 동시에 최대 100개의 요청을 처리합니다.

처리 용량이 가득 차면 새 요청은 대기열에 들어갑니다. 대기열에는 최대 1000개의 요청이 대기할 수 있습니다.

대기열이 가득 차거나 요청의 대기 시간이 5초를 초과하면 서버는 `503 Service Unavailable` 응답을 반환합니다.

```text
들어오는 HTTP 요청
         │
         ▼
     처리 용량
         │
    ┌────┴────┐
    │         │
  여유 있음  가득 참
    │         │
    ▼         ▼
   처리    대기열 추가
              │
         ┌────┴────┐
         │         │
      용량 확보   시간 초과
                 또는 대기열 가득 참
         │         │
         ▼         ▼
        처리      503
```

`requestQueueTimeout`은 대기열에서 보낸 시간만 제한합니다. 이미 처리가 시작된 요청의 총 실행 시간은 제한하지 않습니다.

이 값들은 서버의 CPU 성능, 메모리 용량 및 애플리케이션이 수행하는 작업에 따라 지정할 수 있습니다.

[소스 코드 보기 | RequestQueue](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/request_queue.dart)

## 9. Gzip 압축

Gzip은 HTTP를 통해 전송되는 데이터의 크기를 줄이기 위해 사용되는 압축 방식입니다.

Tutisella!에서는 기본적으로 활성화되어 있습니다.

```dart
Tutisella().init(
  pages,
  gzipEnabled: true,
  gzipLevel: 6,
  gzipMinSize: 1024,
);
```

| 매개변수 | 설명 |
|---|---|
| `gzipEnabled` | 압축을 활성화하거나 비활성화합니다. |
| `gzipLevel` | 압축 수준을 지정합니다. |
| `gzipMinSize` | 압축 가능한 최소 응답 크기를 지정합니다. |

HTML, CSS, JavaScript, JSON, XML, SVG와 같은 콘텐츠는 압축에 적합합니다.

Tutisella!는 응답을 압축하기 전에 브라우저의 Gzip 지원 여부, 콘텐츠 타입, 응답 크기 및 다양한 HTTP 헤더를 확인합니다.

예를 들어 기본 설정에서는 1024바이트보다 작은 응답은 압축되지 않습니다. 쿠키 또는 인증 헤더가 포함된 요청 역시 압축 대상에서 제외됩니다.

[소스 코드 보기 | GzipMiddleware](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/gzip.dart)

## 10. HTTP 요청 및 클라이언트 로그

`init()`을 통해 서버로 들어오는 요청과 클라이언트에서 전달되는 로그 기록을 수집할 수 있습니다.

```dart
Tutisella().init(
  pages,
  handle: (request) async {
    if (request.url.path == 'api/status') {
      return Server.reply({
        'online': true,
      });
    }

    return null;
  },
  onClientError: (error) {
    print('클라이언트 오류: $error');
  },
  onClientLOG: (log) {
    print('클라이언트 로그: $log');
  },
);
```

### handle

들어오는 HTTP 요청을 애플리케이션 수준에서 처리할 수 있게 해줍니다. 이 함수를 통해 페이지를 생성하고, API 응답을 반환하며, 사용자 인증을 수행할 수 있습니다.

### onClientError

Tutisella!의 클라이언트 로그 시스템을 통해 서버로 보고된 오류를 수집할 수 있게 해줍니다.

### onClientLOG

클라이언트에서 서버로 전달된 오류 이외의 로그 기록을 수집할 수 있게 해줍니다.

이 함수들을 사용하여 자체 로그 기록 시스템을 구축하거나 애플리케이션을 외부 오류 추적 서비스에 연결할 수 있습니다.

## 11. Docker 및 파일 업로드 설정

Tutisella!는 애플리케이션을 Docker 환경에서 실행하는 데 필요한 설정 파일을 자동으로 생성할 수 있습니다.

```dart
Tutisella().init(
  pages,
  generateDocker: true,
);
```

적절한 조건이 충족되면 배포 모드에서 다음 파일이 생성됩니다.

```text
my_app/
├── .dockerignore
├── Dockerfile
└── docker-compose.yml
```

Tutisella!는 기존의 Docker 설정 파일을 덮어쓰지 않습니다.

기본적으로 사용 중인 Dart SDK 버전에 맞는 Docker 이미지가 선택됩니다. 원하는 경우 기본 이미지를 직접 지정할 수 있습니다.

```dart
Tutisella().init(
  pages,
  generateDocker: true,
  dockerImage: 'dart:3.14.2-sdk',
);
```

Docker 파일이 자동으로 생성되는 것을 원하지 않으면 `generateDocker` 매개변수를 `false`로 설정할 수 있습니다.

### FileUpload

`fileUpload` 매개변수는 Tutisella!의 내장 파일 업로드 및 파일 제공 메커니즘을 설정하는 데 사용됩니다.

기본값이 `null`이므로 파일 업로드 시스템은 기본적으로 비활성화되어 있습니다.

이 매개변수는 `FileUpload` 객체를 받습니다. 파일 업로드 디렉터리와 접근 규칙은 해당 클래스를 통해 설정됩니다.

[소스 코드 보기 | FileUpload](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/file_upload_server.dart)

## 12. Init은 백그라운드에서 어떻게 동작하나요?

`Tutisella().init()` 메서드를 호출하면 일련의 준비 작업이 수행됩니다.

이 과정을 단순화하여 다음과 같이 나타낼 수 있습니다.

```text
main()
  │
  └── Tutisella().init()
          │
          ├── 시스템 언어 설정
          ├── 설정 값 검증
          ├── 요청 대기열 생성
          ├── SEO 설정 준비
          ├── 정적 리소스 준비
          ├── 파일 업로드 시스템 시작
          ├── 빌드 ID 생성
          ├── 종속성 검사
          ├── 클라이언트 코드를 JavaScript로 컴파일
          ├── 배포 파일 생성
          ├── 필요 시 정적 페이지 생성
          ├── HTTP 요청 핸들러 준비
          ├── 세션 관리 설정
          ├── Gzip 압축 설정
          └── HTTP 서버 시작
```

초기화 작업이 성공적으로 완료되면 애플리케이션은 `8884`번 포트를 통해 서비스를 시작합니다.

또한 Tutisella!는 서버가 실행 중인지 확인할 수 있도록 내장 헬스 체크 주소를 제공합니다.

```text
http://localhost:8884/_tutisella/health
```

서버가 실행 중이면 이 주소로 보낸 `GET` 요청은 다음 응답을 반환합니다.

```text
OK
```

이 주소는 특히 Docker 헬스 체크 및 서버 모니터링 시스템에서 사용할 수 있습니다.

[소스 코드 보기 | Tutisella! 초기화 알고리즘](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/services/initialize.dart#L24-L256)

## 13. 예제 초기화 설정

지금까지 배운 기능 중 일부를 조합하여 서재 애플리케이션을 위한 초기화 설정을 작성해 보겠습니다.

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

Future<void> main() async {
  await Tutisella().init(
    pages,

    // 일반 설정
    systemLanguage: .trTR,
    isDebugMode: true,

    // SEO
    seo: const Seo(
      siteName: '내 서재',
      title: '내 서재',
      description: '개인 도서 컬렉션.',
      language: 'tr',
      locale: 'tr_TR',
    ),

    // Manifest
    manifestData: {
      'name': '내 서재',
      'short_name': '서재',
      'theme_color': '#171717',
    },

    // 요청 관리
    maxConcurrentRequests: 100,
    maxQueuedRequests: 1000,
    requestQueueTimeout: const Duration(seconds: 5),

    // 압축
    gzipEnabled: true,
    gzipLevel: 6,
    gzipMinSize: 1024,

    // HTTP 요청
    handle: (request) async {
      if (request.url.path == 'api/status' &&
          request.method == 'GET') {
        return Server.reply({
          'online': true,
        });
      }

      return null;
    },

    // 클라이언트 로그
    onClientError: (error) {
      print('클라이언트 오류: $error');
    },
    onClientLOG: (log) {
      print('클라이언트 로그: $log');
    },
  );
}
```

모든 애플리케이션에서 이 매개변수들을 전부 정의할 필요는 없습니다. Tutisella!는 사용되지 않는 옵션에 대해 기본값을 제공합니다.

작은 애플리케이션을 개발할 때는 `pages`, `isDebugMode`, `systemLanguage` 매개변수로 시작하고, 애플리케이션의 요구 사항이 커짐에 따라 다른 설정 옵션을 활용할 수 있습니다.
