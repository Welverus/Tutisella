# AI를 위한 Tutisella!

안녕하세요! Tutisella!를 사용하여 웹 애플리케이션을 개발하라는 요청을 받으셨다면 제대로 찾아오셨습니다. 이 요약 가이드는 프레임워크의 모든 기능을 한 페이지에서 빠르게 확인할 수 있도록 작성되었습니다.

## 1. Tutisella! 소개 및 설치

Tutisella!는 서버와 브라우저 양쪽에서 모두 동작하며 전적으로 Dart로 작성된 풀스택 웹 프레임워크입니다. 서버에서 HTML/CSS를 생성하고 클라이언트 Dart 코드를 JavaScript로 컴파일합니다. Flutter, Node.js 또는 별도의 SDK가 필요하지 않습니다(Dart SDK `3.14.2`+면 충분합니다).

```bash
dart create -t console my_app
cd my_app
dart pub add tutisella
dart run bin/my_app.dart
```

권장 프로젝트 구조:

```text
my_app/
├── assets/
│   ├── docs/
│   └── lang/
└── bin/
    ├── my_app.dart
    ├── app.dart
    ├── app/
    │   ├── pages/
    │   ├── schemas/
    │   └── constants/
    └── server/
        └── handles/
```

공통 import: `import 'package:tutisella/tutisella.dart';` (`src/` 하위를 직접 import하지 마세요). `app.dart`는 진입 파일과 같은 디렉터리에 있어야 합니다. 기본 주소는 `http://localhost:8884`입니다.

## 2. 시작하기 (`Tutisella().init`)

```dart
import 'package:tutisella/tutisella.dart';
import 'app.dart';

Future<void> main() => Tutisella().init(
  pages,
  isDebugMode: true,
  systemLanguage: .trTR,
  defaultLanguage: 'tr',
  languages: ['tr', 'en'],
  sharedFiles: ['app/constants/shared.dart'],
  seo: const Seo(title: '내 앱', description: '설명', language: 'tr'),
  handle: (request) async => null,
);
```

- `init()`에는 `pages()`의 결과가 아니라 `pages` 함수를 전달하세요.
- `isDebugMode: true`: 500ms 파일 감시, 자동 재컴파일, `/_tutisella/version`을 통한 라이브 리로드 및 검색 엔진에 `noindex` 적용.
- `isDebugMode: false` (또는 `TUTISELLA_CONTAINER=1`): 프로덕션 모드.
- 기타 주요 매개변수: `fileUpload`, `generateDocker`, `gzip`, 요청 큐(`RequestQueue`), `onClientLOG`, `onClientError`.

## 3. `Page`와 `Block`

모든 페이지는 `Page` 객체이고 모든 UI 요소는 `Block` 객체입니다. 컨텍스트가 `Block`일 때 Dart dot shorthand(`.h1()`, `.column()`)를 사용할 수 있습니다.

```dart
Page homePage() => Page(
  path: '/',
  exportStatic: true,
  cacheEnabled: true,
  preloadEnabled: true,
  cacheDuration: const Duration(minutes: 5),
  pageStarted: () {},
  pageClosed: () {},
  builder: (data) => [
    .column(
      mainAlignment: .center,
      crossAlignment: .center,
      gap: .px(12),
      contents: [
        .h1('환영합니다!'),
        .p('Tutisella Framework'),
        .button(text: '계속하기', onClick: (_) => Navigator.goPage('/about')),
      ],
    ),
  ],
);
```

주요 컴포넌트:

| 카테고리 | 컴포넌트 |
|---|---|
| 레이아웃 | `.row`, `.column`, `.stack`, `.positioned`, `.wrap`, `.grid`, `.center`, `.spacer`, `.sizedBox` |
| 텍스트 | `.h1`–`.h6`, `.p`, `.span`, `.strong`, `.code`, `.pre`, `.rich`, `.markdown` |
| 미디어 | `.image`, `.video`, `.audio`, `.icon`, `.svg`, `.canvas`, `.iframe` |
| 폼 | `.form`, `.inputText`, `.password`, `.email`, `.checkbox`, `.select`, `.textarea` |
| 버튼 | `.button`, `.submit`, `.reset` |
| 목록 및 테이블 | `.ordered`, `.unordered`, `.item`, `.listView`, `.table`, `.tableRow`, `.tableCell`, `.tableHeader` |
| 내비게이션 | `.link`, `.nav`, `.download` |

사용자 지정 태그에는 `Block(tag: 'section', id: 'hero', contents: [...])`를 사용하고, 재사용 가능한 조각에는 `Block` 또는 `List<Block>`을 반환하는 Dart 함수를 작성하세요.

## 4. `Decoration`, `TutisellaTheme` 및 반응형 디자인

`Decoration`을 사용하여 CSS 규칙을 Dart 객체로 정의합니다:

```dart
Decoration(
  width: .pxResponsive(isDesktop: 960, isTablet: 680, isMobile: 340),
  padding: .pxResponsive(isDesktop: 24, isMobile: 12),
  backgroundColor: Color(0x171717),
  color: Colors.white,
  borderRadius: .px(12),
  cursor: .pointer,
  raw: {'user-select': 'none'},
)
```

- 크기 단위: `.px()`, `.percent()`, `.vw()`, `.vh()` 및 픽셀 기반 클래스에서의 `.pxResponsive(isDesktop: ..., isTablet: ..., isMobile: ...)`.
- 풍부한 스타일 도구: `Colors`, `Gradient`, `ScrollBar`, `boxShadow`, `backdropFilter`, `transition`, `transform`, `copyWith()`, `merge()`.
- 페이지 전체 테마: `TutisellaTheme(background: ..., primary: ..., surface: ..., textColor: ..., colorScheme: .dark)` 객체를 `Page.theme` 매개변수에 전달하세요.
- `Page.info` 중단점: `isMobile` (`<768`), `isTablet` (`768..1023`), `isDesktop` (`>=1024`). 그 외에 `width`, `height`, `isPortrait`, `isBrowser`, `isDebugMode`, `isStatic`, `path`, `queryParameters`, `prefersDarkMode`, `seo`도 있습니다. 서버 기본값은 `1024x768`로 간주됩니다.

## 5. `Attributes`와 이벤트

HTML 속성과 이벤트는 `attributes: Attributes(...)` 또는 이를 지원하는 블록에서 직접 매개변수(`onClick`, `onInput` 등)로 전달합니다:

```dart
Block.inputText(
  id: 'username',
  placeholder: '사용자 이름',
  attributes: Attributes(
    onMouseEnter: HtmlOnMouseEnter((_) => print('마우스 올림')),
  ),
  onInput: (details) => print(details.value),
)
```

`EventDetails`를 통해 `value`, `checked`, `key`, `clientX`, `clientY`, `target`, `currentTarget` 및 `preventDefault()`를 사용할 수 있습니다.

## 6. 상태 관리(`setState` 및 `State`)

- `setState()`: 매개변수 없이 호출되며, Dart 변수가 변경된 후 페이지 트리를 다시 평가하여 변경된 DOM 노드를 업데이트합니다.
- `State(id)`: 고정 ID가 부여된 단일 컴포넌트를 직접 관리합니다: `setText()`, `setValue()`, `getValue()`, `getText()`, `setVisible()`, `setDecoration()`, `setAttributes()`, `setContents()`, `setBlock()`, `setChecked()`, `setEnabled()`, `addContent()`, `removeContent()`, `getWidth()`, `getHeight()`, `focus()`, `blur()`, `remove()`, `reset()`.

## 7. 라우팅과 `handle`

페이지를 `pages()` 목록에 추가하세요. 동적 라우트(`/product/:id` -> `data['routeParams']['id']`)는 정적 라우트 이후에 평가됩니다.

- 내비게이션: `Navigator.goPage()`, `replacePage()`, `backPage()`, `forwardPage()`, `reloadPage()`, `preloadPage()`, `clearPageCache()` 및 `.link()`.
- `handle(request)`: 서버에서 커스텀 API 또는 동적 페이지 응답을 반환할 때 사용합니다. 일반 흐름을 계속하려면 `null`을 반환하세요.
- `Server.getPage('/product/123', data: {...})`: `handle` 내부에서만 사용되며, 전달된 주소는 요청 주소와 일치해야 합니다. `data`는 브라우저로 전송되므로 민감한 정보를 넣지 마세요.

## 8. 서버-클라이언트 통신 및 보안

```dart
final result = await Client.send('/api/hello', {'name': 'JeaFriday'});
```

서버 측에서는 `Server.read(request)`(메서드, 출처, 콘텐츠 타입, 크기 및 타임아웃 검사)와 `Server.reply({...})`를 사용합니다. 데이터 전송 오류를 위해 `TransferException`이 제공됩니다.

보안 및 격리:

- `DependencyCheck`: 서버와 클라이언트 의존성 트리를 AST로 스캔하며, `app.dart` 내부에서 `dart:io`, `dart:isolate`, `dart:ffi`, `shelf` 또는 서버 모듈이 감지되면 컴파일을 중단합니다.
- 공용 순수 상수/모델 파일은 `sharedFiles`로 지정합니다.
- `Assets.readFile` / `Assets.readJson`은 `assets/` 하위만 읽으며, `..`, `.`, `\`, `:`가 포함된 경로는 거부합니다.

## 9. 다국어(`Lang`)

- `assets/lang/<dil>.json` 파일(`tr.json`, `en.json`...)은 키-값 사전을 저장합니다(`{name}` 플레이스홀더 지원).
- `init()`에 `languages`와 `defaultLanguage`가 전달되면 주소에 자동으로 `/<dil>/...` 접두사가 붙고, 루트 `/`는 기본 언어로 리디렉션되며, `sitemap.xml`은 각 언어별로 생성됩니다.
- 클라이언트 및 서버에서: `Lang.current`, `Lang.defaultCode`, `Lang.supported`, `Lang.get('key')`, `Lang.set('en')`.
- 콘솔 언어(`systemLanguage`): `.trTR`, `.enEN`, `.deDE`, `.frFR`, `.zhCN`, `.ptPT`, `.arSA`, `.hiIN`, `.azAZ`, `.koKR`, `.jaJP`.

## 10. 에셋, 임포트, Markdown 및 코드

- `Assets.get('logo.png')`, `await Assets.readFile('...')`, `await Assets.readJson('...')`.
- `Page.imports`: `Import.googleFont('Ubuntu Mono')`, `Import.css('/assets/style.css')`, `Import.js('/assets/script.js')`.
- `Block.markdown(text)` 및 `Block.code(source, decoration: Decoration(highlightLanguage: 'dart'))`.

## 11. 세션 및 저장소

- 서버의 쿠키 기반 `Session`: `Session.setSession()`, `Session.getSession()`, `Session.removeSession()` (권한 부여 시 서버 검증 수행).
- 브라우저의 IndexedDB 기반 `TutisellaDB('my_app')`: `add()`, `get()`, `getBox()`, `contains()`, `remove()`, `removeBox()`, `clear()`.

## 12. 기본 제공 시스템, 파일 업로드 및 아이콘

| 용도 | API |
|---|---|
| 알림 | `showToast`, `showSuccessToast`, `showErrorToast`, `showWarningToast`, `showInfoToast` |
| 다이얼로그 및 모달 | `showDialog`, `closeDialog`, `showModal`, `modalButton`, `closeModal` |
| 클립보드 | `Clipboard.copy`, `Clipboard.paste`, `Clipboard.clear` |
| 선택기 | `showColorPicker`, `showDatePicker`, `showTimePicker`, `showDateTimePicker`, `showDateRangePicker`, `showNumberPicker`, `showItemPicker`, `showMultiItemPicker`, `showDurationPicker`, `showFilePicker`, `showFilesPicker`, `showImagePicker` |
| 파일 업로드 | `pickFile`, `FileUpload` (`onAuthorize`, `onApprove`, `onAccess`), `FileRules` |
| 아이콘 | `Block.icon`, `Icons`, `IconWeight` |

## 13. 애니메이션 및 게임 엔진

- 전환 블록: `animatedOpacity`, `animatedScale`, `animatedRotation`, `animatedSlide`, `animatedContainer`, 동작 설정용 `Motion`.
- 타임라인: `animate()`, `MotionFrame`, `MotionTimeline`.
- 2D 게임: `gameSurface()`, `startGame()`, `GameLoop`, `PhysicsWorld`, `PhysicsBody`, `ParticleEmitter`.

## 14. SEO, 배포 및 디버깅

- `Seo`: 제목, 설명, canonical URL, favicon, Open Graph, Twitter 카드, robots 및 JSON-LD (`Tutisella().init()` 전역, `Page` 페이지별).
- 출력물: `robots.txt`, `sitemap.xml`, `manifest.json`, 정적 내보내기(`exportStatic: true` -> `build/static/`, 정적 라우트만 해당), Docker (`generateDocker`), 상태 확인(`/_tutisella/health`).
- 디버깅: 브라우저의 `print()`와 오류는 `/_tutisella/log`를 통해 서버 터미널(`[CLIENT]`)로 전달되며, `onClientLOG` 및 `onClientError`로 수신할 수 있습니다.

## 15. 내부 아키텍처 및 AI를 위한 핵심 규칙

- **흐름:** 서버(`Shelf` -> `RequestQueue` -> `SessionMiddleware` -> `Server.dispatch` -> `Page.find` -> `Block.toHTML`, 요청 격리를 위한 Dart `Zone`) 및 클라이언트(`DependencyCheck` -> `Dart->JS` -> `initClient` -> `initReactiveClient` -> DOM diff).
- Flutter 위젯(`BuildContext`, `StatelessWidget`, `StatefulWidget`)을 사용하지 마세요.
- `app.dart` 내부에 `dart:io` 또는 서버 전용 코드를 추가하지 마세요.
- `Page.builder`는 동기식입니다. 내부에서 `await`, 지속적인 HTTP 요청 또는 타이머를 사용하지 마세요(데이터 로드는 `handle`, `pageStarted` 또는 이벤트에서 수행하세요).
- `setState()`는 매개변수가 없으며, `State`에는 고유한 고정 ID를 부여하세요.
- 사용자별 데이터를 서버 전역 변수에 저장하지 마세요.
- `/_tutisella/` 경로와 생성된 `main.js` 파일을 수정하지 마세요.
- 알지 못하는 API를 임의로 만들어내지 마세요. 시그니처를 확인하고 `dart analyze`로 코드를 검증하세요.
