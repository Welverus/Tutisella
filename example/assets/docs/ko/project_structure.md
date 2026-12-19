# 대규모 프로젝트 구조

단일 페이지로 구성된 작은 테스트에서는 모든 코드를 `app.dart` 안에 두는 것이 쉽습니다. 하지만 프로젝트가 커져 수십 개의 페이지, 반복되는 상단 메뉴, 하단 정보 영역, 서버 라우트가 추가되면 단일 파일은 빠르게 복잡해집니다.

Tutisella!는 서버와 클라이언트 간의 경계를 무너뜨리지 않으면서 프로젝트를 깔끔한 폴더로 나눌 수 있게 해줍니다.

## 1. 권장 폴더 구조

성장하는 Tutisella! 프로젝트에서는 서버 측, UI 페이지, 공통 스키마, 상수를 서로 분리해야 합니다.

```text
my_app/
├── assets/
│   ├── docs/
│   ├── images/
│   └── lang/
└── bin/
    ├── my_app.dart
    ├── app.dart
    ├── constants/
    │   ├── langs.dart
    │   └── route_names.dart
    ├── server/
    │   └── handles/
    │       └── docs.dart
    └── app/
        ├── pages/
        │   ├── home_page.dart
        │   └── docs_page.dart
        └── schemas/
            ├── top_bar.dart
            └── bottom_bar.dart
```

## 2. 진입 및 등록 파일

### `my_app.dart`

서버 설정, 언어 목록, `handle` 라우팅 및 `Tutisella().init(...)` 호출만 유지합니다. 페이지나 블록 렌더링 코드는 여기에 위치하지 않습니다.

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';
import 'constants/langs.dart';
import 'server/handles/docs.dart';

void main() {
  Tutisella().init(
    pages,
    isDebugMode: true,
    defaultLanguage: 'tr',
    languages: langs,
    handle: (request) async {
      final parts = request.url.pathSegments;
      if (parts.firstOrNull == 'docs' && parts.length == 2) {
        return handleDocs(request);
      }
      return null;
    },
  );
}
```

### `app.dart`

테마 정의와 페이지 목록을 내보냅니다. 모든 페이지가 하나의 `pages()` 함수에 모이는 중앙 파일입니다.

```dart
import 'package:tutisella/tutisella.dart';

import 'app/pages/docs_page.dart';
import 'app/pages/home_page.dart';

final theme = TutisellaTheme(
  background: Color(0x0A0A0A),
  primary: Colors.turquoise,
);

List<Page> pages() => [
  homePage(),
  docsPage(),
];
```

## 3. 스키마(schemas)를 통한 재사용 가능한 컴포넌트

여러 페이지에 표시되는 상단 메뉴, 하단 정보, 카드 또는 모달 창을 `app/schemas/` 아래에 작은 함수로 작성할 수 있습니다.

```dart
import 'package:tutisella/tutisella.dart';

Block topBar({required int activePage}) {
  return .row(
    mainAlignment: .spaceBetween,
    decoration: Decoration(
      width: .percent(100),
      padding: .symmetric(vertical: 14, horizontal: 24),
    ),
    contents: [
      .h2('Tutisella!'),
      .row(
        gap: .px(16),
        contents: [
          .link('/', text: Lang.get('nav_home')),
          .link('/docs', text: Lang.get('nav_docs')),
        ],
      ),
    ],
  );
}
```

페이지 내부에서 사용할 때는 함수를 호출하기만 하면 됩니다. 여러 블록을 반환하는 스키마는 `...bottomBar()` 형태로 전개 연산자를 사용하여 추가할 수 있습니다.

## 4. 페이지(pages)와 핸들러(handles)

각 페이지는 자체 파일에 `Page`를 반환하는 함수로 작성됩니다.

- `app/pages/` 내부의 파일은 브라우저용으로도 컴파일됩니다. 따라서 여기에는 `dart:io`, 데이터베이스 드라이버 또는 비밀 API 키가 절대 포함되어서는 안 됩니다.
- `server/handles/` 내부의 파일은 `my_app.dart`에서만 가져옵니다. 데이터베이스 쿼리, `Assets.readFile(...)` 읽기 또는 `Session` 검사는 여기에서 수행되며 결과는 `Server.getPage(path, data: ...)`를 통해 페이지로 전달됩니다.

## 5. 상수 및 공유 파일

서버와 클라이언트 모두가 필요로 하는 순수 상수 목록(`langs.dart` 등)은 별도의 `constants/` 폴더에 보관할 수 있습니다.

하지만 동일한 파일을 `my_app.dart`(또는 `server/`)와 `app.dart`(또는 `app/`) 양쪽 모두에서 가져오는 경우 보안 검사가 이를 충돌 파일로 간주하여 중단시킵니다. 실제로 양쪽 모두에서 읽어야 하는 안전한 상수 파일이 있다면 `sharedFiles`로 명시적으로 선언해야 합니다.

```dart
Tutisella().init(
  pages,
  sharedFiles: ['constants/langs.dart'],
);
```

## 6. 자주 발생하는 오류

**`server/` 아래의 파일을 실수로 페이지 파일에서 가져왔습니다.**
컴파일러는 클라이언트로의 유출을 방지하기 위해 컴파일을 중단합니다. 서버 핸들러와 페이지 간의 데이터 흐름은 `import`가 아닌 `Server.getPage(..., data: ...)` 또는 `Client.send(...)`로 구성하세요.

**스키마에서 `Page.info`를 사용했는데 화면이 커져도 업데이트되지 않습니다.**
스키마를 함수로 정의하고 `Page.info` 값을 페이지의 `builder` 호출 시점에 새로 읽도록 하세요.

**`app.dart` 파일을 다른 폴더로 옮겼더니 프로젝트가 열리지 않습니다.**
Tutisella!는 컴파일 시 진입점 옆에서 `app.dart` 파일을 찾습니다. 하위 페이지는 원하는 만큼 폴더로 나눌 수 있지만 `app.dart` 파일은 메인 진입 파일 옆에 그대로 두어야 합니다.

## 요약

| 폴더 / 파일 | 역할 | 실행 위치 |
|---|---|---|
| `bin/my_app.dart` | 서버 시작 및 라우트 캡처 | 서버 전용 |
| `bin/server/handles/` | 비즈니스 로직, 데이터 준비, 권한 부여 | 서버 전용 |
| `bin/app.dart` | 테마 및 `pages()` 등록 지점 | 서버 및 클라이언트 |
| `bin/app/pages/` | 페이지 정의 | 서버 및 클라이언트 |
| `bin/app/schemas/` | 공통 UI 조각 | 서버 및 클라이언트 |
| `bin/constants/` | 상수 값 (`sharedFiles` 필요할 수 있음) | 필요에 따라 다름 |
