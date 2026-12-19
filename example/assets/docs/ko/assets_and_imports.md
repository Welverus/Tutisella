# 애셋 및 가져오기

웹사이트에는 Dart 코드만 있는 것이 아니라 이미지, JSON 문서, Markdown 파일, 글꼴, 외부 CSS/JS 파일도 애플리케이션의 일부입니다.

Tutisella!는 프로젝트 파일을 읽고 게시하기 위한 `Assets` 클래스와 외부 또는 로컬 리소스를 페이지의 `head` 섹션에 추가하기 위한 `Import` 클래스를 제공합니다.

## 1. 정적 파일 게시하기 (Assets.get)

프로젝트 루트의 `assets/` 폴더는 서버가 시작될 때 `/assets/...` 주소를 통해 자동으로 외부에 공개됩니다.

```dart
Block.image(
  '/assets/images/logo.png',
  alt: 'Logo',
)
```

파일 이름에 공백이나 특수 문자가 있는 경우 주소를 안전하게 인코딩하기 위해 `Assets.get` 도우미를 사용할 수 있습니다.

```dart
final url = Assets.get('images/kapak görseli.png');
```

이 호출은 `/assets/images/kapak%20g%C3%B6rseli.png` 주소를 생성합니다.

## 2. 파일 및 JSON 읽기 (`readFile` 및 `readJson`)

`Assets`는 `assets/` 폴더 내의 텍스트 및 JSON 파일을 읽기 위한 두 가지 비동기 메서드를 제공합니다.

```dart
final markdown = await Assets.readFile('docs/quick_started.md');
final items = await Assets.readJson('docs.json') as List;
```

| 메서드 | 반환 타입 | 설명 |
|---|---|---|
| `Assets.get(path)` | `String` | 지정된 파일 경로에 대해 안전한 `/assets/...` 주소를 생성합니다. |
| `Assets.readFile(path)` | `Future<String>` | 파일을 텍스트로 읽습니다. |
| `Assets.readJson(path)` | `Future<dynamic>` | 파일을 읽고 `jsonDecode`로 파싱합니다. |

> 보안상의 이유로 `..`, `.`, `\` 또는 `:`가 포함된 경로는 허용되지 않으며, 잘못된 경로가 제공되면 `ArgumentError`가 발생합니다.

### 서버와 클라이언트에서의 `Assets` 차이점

`Assets.readFile`과 `Assets.readJson`은 두 환경 모두에서 작동하지만 내부적으로 다른 방식을 사용합니다:

- **서버에서:** `assets/` 폴더에서 파일 시스템을 직접 읽어 응답합니다. 페이지가 렌더링되기 전에 `handle` 내부에서 데이터를 읽고 `Server.getPage(..., data: ...)`로 전달하는 것이 더 빠르며 검색 엔진을 위해 초기 HTML에 준비된 콘텐츠를 제공합니다.
- **클라이언트(브라우저)에서:** `/assets/...` 주소로 `GET` 요청(`fetch`)을 보내 파일을 다운로드합니다.

클라이언트 측에서 페이지가 다시 그려질 때마다 `fetch`를 반복하지 않으려면 `initState` 내부에서 읽기 작업을 수행하고 `setState()`를 호출하거나 서버의 `handle`을 통해 `data`로 데이터를 직접 전달해야 합니다.

## 3. 내장 패키지 애셋 (`getTutisellaAsset`)

Tutisella! 패키지 자체에 포함된 로고 또는 내장 애셋에 서버에서 접근하려면 `getTutisellaAsset`을 사용합니다.

```dart
final path = await getTutisellaAsset('images/logo/tutisella-logo-4096x4096.svg');
```

브라우저 측에서는 이러한 내장 파일이 `/_tutisella/assets/...` 접두사로 제공됩니다. 예를 들어 기본 로고 주소는 `/_tutisella/assets/images/logo/tutisella-logo-4096x4096.svg`를 통해 접근할 수 있습니다.

## 4. 페이지에 리소스 추가하기 (`Import`)

페이지에 사용자 지정 Google Font, 로컬 글꼴, 외부 CSS, JavaScript 또는 아이콘을 추가하려면 `Page` 내부의 `imports` 목록을 사용할 수 있습니다.

```dart
Page(
  path: '/',
  imports: [
    Import.googleFont('Ubuntu Mono', weights: [400, 700]),
    Import.localFont('OzelFont', 'fonts/ozel.woff2', weight: 600),
    Import.css('/assets/styles/custom.css'),
    Import.js('/assets/scripts/analytics.js'),
    Import.favicon('/assets/favicon.ico'),
  ],
  builder: (_) => [
    .h1('Özel Kaynaklar'),
  ],
)
```

| 생성자 | 설명 |
|---|---|
| `Import.googleFont(name, {weights})` | Google Fonts를 통해 `display=swap`으로 글꼴을 로드합니다. |
| `Import.localFont(name, path, {weight, italic})` | `assets/` 내의 로컬 글꼴 파일에 대해 `@font-face`를 생성합니다. |
| `Import.css(url)` | 페이지에 외부 또는 로컬 CSS 스타일 파일을 연결합니다. |
| `Import.js(url, {defer = true})` | JavaScript 파일을 연결합니다. 기본적으로 `defer`를 추가합니다. |
| `Import.favicon(url)` | 페이지에 사용자 지정 탭 아이콘을 추가합니다. |

`Import.localFont`는 두 번째 매개변수로 `assets/` 폴더 기준의 파일 경로(`fonts/ozel.woff2` 등)를 받으며 `Assets.get`을 통해 주소를 자동으로 생성합니다.

## 5. 자주 발생하는 오류

**`Assets.readFile('/assets/docs/a.md')`라고 작성했는데 찾을 수 없다고 나옵니다.**
`Assets.readFile`과 `Assets.readJson`은 이미 `assets/` 폴더 내부에서 시작합니다. 앞에 `/assets/`를 붙이지 않고 `'docs/a.md'` 또는 `'docs.json'` 형태로 작성해야 합니다.

**`Assets.readJson` 호출이 브라우저에서 클릭할 때마다 다시 실행됩니다.**
읽기 작업을 `builder` 본문에 직접 작성하면 `setState()`가 실행될 때마다 네트워크 요청이 다시 발생합니다. 서버의 `handle` 내부에서 읽고 `data`로 전달하거나 `initState` 내부에서 한 번만 로드하세요.

**`Import.localFont`를 추가했는데 글꼴이 표시되지 않습니다.**
`Import.localFont`는 파일을 페이지에 등록만 합니다. 텍스트가 이 글꼴을 사용하도록 하려면 `TutisellaTheme` 또는 `Decoration` 내부에 `fontFamily: .named('OzelFont')` 정의도 추가해야 합니다.

**`assets/` 폴더에 새 이미지를 넣었는데 서버가 404를 반환합니다.**
서버가 시작될 때 `assets/` 폴더가 존재해야 합니다. 새로 추가한 폴더가 인식되는지 확인하고 `assets/` 이후의 경로를 대소문자를 구분하여 정확하게 작성하세요.

## 요약

| 요구 사항 | 사용 |
|---|---|
| 이미지 또는 미디어 주소 생성 | `Assets.get('images/a.png')` |
| 텍스트 또는 Markdown 파일 읽기 | `await Assets.readFile('docs/giris.md')` |
| JSON 데이터 읽기 | `await Assets.readJson('data.json')` |
| 패키지 내장 애셋 경로 찾기 | `await getTutisellaAsset('...')` |
| Google Fonts 로드 | `Import.googleFont('...')` |
| 로컬 글꼴 로드 | `Import.localFont('Ad', 'fonts/a.woff2')` |
| 사용자 지정 CSS 또는 JS 추가 | `Import.css(...)` / `Import.js(...)` |
