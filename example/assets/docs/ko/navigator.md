# Navigator로 탐색하기!

웹 애플리케이션에서는 사용자가 서로 다른 페이지 사이를 이동할 수 있어야 합니다. 상품의 상세 정보를 보거나, 로그인 후 사용자 대시보드로 이동하거나, 이전에 방문했던 페이지로 돌아가는 것이 이러한 동작의 예입니다.

Tutisella!에서는 `Navigator` 클래스를 통해 페이지 간의 전환을 관리할 수 있습니다.

`Navigator`는 페이지 전환뿐만 아니라 브라우저 기록 관리, 페이지 사전 로드, 캐싱, 스크롤 위치 유지와 같은 작업도 담당합니다.

## 1. Navigator란 무엇인가요?

`Navigator`는 Tutisella!의 클라이언트 측에서 동작하는 탐색 클래스입니다.

모든 메서드가 정적으로 정의되어 있으므로 `Navigator` 인스턴스를 생성할 필요가 없습니다.

```dart
Navigator.goPage('/about');
```

이 코드는 사용자가 `/about` 주소로 이동하도록 합니다.

예를 들어 버튼을 클릭했을 때 프로필 페이지를 열 수 있습니다.

```dart
Block.button(
  text: '내 프로필 보기',
  onClick: (details) {
    Navigator.goPage('/profile');
  },
)
```

Tutisella!는 적절한 조건에서 현재 HTML 문서를 완전히 다시 로드하지 않고도 대상 페이지를 구성할 수 있습니다. 이를 통해 독립적인 주소를 가진 페이지들 사이에서 SPA(Single Page Application)와 유사한 탐색 경험을 제공합니다.

> `Navigator`는 브라우저 환경에서 동작합니다. 서버 측에서 수행해야 하는 HTTP 리디렉션에는 `handle`과 `Response` 클래스를 사용해야 합니다.

[소스 코드 살펴보기 | Navigator 클래스](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigator_web.dart)

## 2. Navigator 메서드 및 속성

`Navigator` 클래스가 제공하는 모든 공개 메서드와 속성은 아래 표와 같습니다.

| 메서드 또는 속성 | 반환 타입 | 역할 |
|---|---|---|
| `goPage(path)` | `Future<bool>` | 지정한 주소로 이동합니다. |
| `replacePage(path)` | `Future<bool>` | 현재 기록 항목을 교체하여 다른 페이지로 이동합니다. |
| `backPage()` | `void` | 브라우저 기록에서 뒤로 이동합니다. |
| `forwardPage()` | `void` | 브라우저 기록에서 앞으로 이동합니다. |
| `reloadPage()` | `Future<bool>` | 현재 페이지를 최신 콘텐츠로 다시 로드합니다. |
| `preloadPage(path)` | `Future<bool>` | 대상 페이지를 미리 로드하려고 시도합니다. |
| `clearPageCache()` | `void` | 페이지 캐시를 비웁니다. |
| `isNavigating` | `bool` | 진행 중인 앱 내 탐색 요청이 있는지 여부를 알려줍니다. |
| `cacheCount` | `int` | 캐시에 저장된 유효한 페이지 수를 반환합니다. |

## 3. GoPage로 페이지 전환하기

`goPage()` 메서드는 지정한 주소로 전환할 때 사용합니다.

두 개의 서로 다른 페이지로 구성된 간단한 애플리케이션을 만들어 보겠습니다.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      Block.h1('홈'),

      Block.button(
        text: '소개',
        onClick: (details) {
          Navigator.goPage('/about');
        },
      ),
    ],
  ),

  Page(
    path: '/about',
    builder: (data) => [
      Block.h1('소개'),

      Block.button(
        text: '홈으로 돌아가기',
        onClick: (details) {
          Navigator.goPage('/');
        },
      ),
    ],
  ),
];
```

사용자가 소개 버튼을 클릭하면 브라우저의 주소가 `/about`으로 변경되고 해당 페이지의 콘텐츠가 표시됩니다.

### 비동기 사용법

`goPage()` 메서드는 `Future<bool>`을 반환합니다.

```dart
Block.button(
  text: '내 프로필로 이동',
  onClick: (details) async {
    final result = await Navigator.goPage('/profile');

    if (!result) {
      print('페이지 전환을 수행할 수 없습니다.');
    }
  },
)
```

전환 요청이 취소되거나 처리되지 못하면 `false` 값이 반환될 수 있습니다.

`true` 값은 탐색 작업이 수행되었거나 브라우저의 표준 탐색 메커니즘으로 위임되었음을 나타냅니다. 대상 서버가 반드시 성공적인 HTTP 응답을 반환했다는 것을 보장하지는 않습니다.

### 외부 주소로 이동하기

`goPage()`는 다른 웹사이트로 이동할 때도 사용할 수 있습니다.

```dart
Navigator.goPage(
  'https://github.com/Welverus/Tutisella',
);
```

외부 HTTP 및 HTTPS 주소에서는 브라우저의 표준 탐색 메커니즘이 사용됩니다.

## 4. ReplacePage와 브라우저 기록

`goPage()`와 `replacePage()` 메서드의 핵심 차이는 브라우저 기록을 관리하는 방식에 있습니다.

사용자가 순서대로 아래 페이지들을 방문했다고 가정해 보겠습니다.

```text
홈 → 로그인 → 대시보드
```

사용자가 성공적으로 로그인한 후 아래 코드를 실행하면:

```dart
Navigator.goPage('/dashboard');
```

브라우저 기록은 다음과 같이 됩니다.

```text
/
└── /login
    └── /dashboard
```

사용자가 브라우저의 뒤로 가기 버튼을 누르면 `/login` 주소로 돌아갑니다.

하지만 로그인 처리 후에 아래 메서드를 사용할 수도 있습니다.

```dart
Navigator.replacePage('/dashboard');
```

이 경우 현재 `/login` 기록이 `/dashboard`로 교체됩니다.

```text
/
└── /dashboard
```

사용자가 뒤로 가기 버튼을 누르면 홈으로 돌아갑니다.

| 사용법 | 브라우저 기록에서의 동작 |
|---|---|
| `goPage('/profile')` | 다른 주소로 이동하면서 새 기록을 생성합니다. |
| `replacePage('/profile')` | 현재 기록을 교체합니다. |

`replacePage()`는 특히 다음과 같은 상황에서 유용합니다.

- 성공적인 로그인 후 사용자 대시보드로 이동할 때
- 회원가입이 완료된 후 프로필 페이지를 열 때
- 임시 로딩 화면에서 벗어날 때
- 검색 필터가 변경될 때 불필요한 기록이 쌓이는 것을 방지할 때

이러한 작업은 브라우저의 History API 메커니즘을 통해 수행됩니다.

- [MDN | History.pushState](https://developer.mozilla.org/en-US/docs/Web/API/History/pushState)
- [MDN | History.replaceState](https://developer.mozilla.org/en-US/docs/Web/API/History/replaceState)

## 5. 브라우저 기록에서 이동하기

### BackPage

브라우저 기록의 이전 항목으로 돌아갈 때 사용합니다.

```dart
Block.button(
  text: '뒤로 가기',
  onClick: (details) {
    Navigator.backPage();
  },
)
```

### ForwardPage

브라우저 기록의 다음 항목으로 이동할 때 사용합니다.

```dart
Block.button(
  text: '앞으로 가기',
  onClick: (details) {
    Navigator.forwardPage();
  },
)
```

다음과 같은 탐색 기록이 있다고 가정해 보겠습니다.

```text
홈 → 도서 목록 → 도서 상세
```

도서 상세 페이지에 있을 때 `backPage()`를 호출하면 도서 목록 페이지로 돌아갑니다.

```text
홈 → [도서 목록] → 도서 상세
```

그다음 `forwardPage()`를 호출하면 다시 도서 상세 페이지에 도달합니다.

```text
홈 → 도서 목록 → [도서 상세]
```

이 메서드들은 브라우저 자체의 기록을 사용합니다. 따라서 사용자의 기록에는 애플리케이션 외부의 웹사이트가 포함되어 있을 수도 있습니다.

사용자가 반드시 특정 페이지로 이동하도록 하려면 `goPage()` 또는 `replacePage()`를 통해 해당 주소를 명시적으로 지정해야 합니다.

## 6. ReloadPage로 페이지 새로고침하기

현재 페이지의 최신 콘텐츠를 가져오려면 `reloadPage()` 메서드를 사용할 수 있습니다.

```dart
Block.button(
  text: '새로고침',
  onClick: (details) async {
    await Navigator.reloadPage();
  },
)
```

이 메서드는 현재 주소를 다시 로드할 때 Tutisella!의 페이지 캐시에 저장된 복사본을 사용하지 않으며 브라우저 기록에 새 항목을 추가하지 않습니다.

특히 서버 측에서 변경된 데이터를 다시 가져와야 할 때 유용합니다.

### ReloadPage와 setState의 차이점

두 방법 모두 화면에 표시되는 콘텐츠가 변경되도록 할 수 있지만 동작 원리는 다릅니다.

| 특징 | `setState()` | `Navigator.reloadPage()` |
|---|---|---|
| 현재 UI를 다시 평가함 | 예 | 예 |
| 서버에서 최신 페이지 콘텐츠를 요청함 | 아니오 | 예 |
| 현재 주소를 유지함 | 예 | 예 |
| 새 기록 항목을 생성함 | 아니오 | 아니오 |
| 페이지 전환 생명주기를 실행함 | 아니오 | 앱 내 새로고침 시 예 |

예를 들어 카운터 값을 변경할 때는 `setState()`를 사용하고, 서버에서 업데이트된 상품 목록을 다시 가져오고 싶을 때는 `reloadPage()`를 사용할 수 있습니다.

## 7. 동적 페이지 사이 탐색하기

Tutisella!의 동적 페이지 주소는 `Navigator`에서 지원됩니다.

도서 상세 페이지를 정의해 보겠습니다.

```dart
Page(
  path: '/books/:id',
  builder: (data) {
    final id = data['routeParams']['id'] as String;

    return [
      Block.h1('도서 상세'),
      Block.p('도서 번호: $id'),
    ];
  },
)
```

그런 다음 원하는 도서의 페이지로 이동할 수 있습니다.

```dart
Navigator.goPage('/books/42');
```

이 경우 `routeParams`에는 다음과 같은 데이터가 포함됩니다.

```json
{
  "id": "42"
}
```

실제 애플리케이션에서는 변수로부터 주소를 생성할 수 있습니다.

```dart
Block bookButton(String id, String title) {
  return Block.button(
    text: title,
    onClick: (details) {
      Navigator.goPage('/books/${Uri.encodeComponent(id)}');
    },
  );
}
```

작성한 함수를 여러 도서에 사용할 수 있습니다.

```dart
Page(
  path: '/books',
  builder: (data) => [
    bookButton('42', '어린 왕자'),
    bookButton('43', '데미안'),
    bookButton('44', '이방인'),
  ],
)
```

이처럼 하나의 동적 `Page` 정의만으로 여러 도서에 해당하는 페이지들 사이를 전환할 수 있습니다.

### 쿼리 매개변수

탐색 중에 URL을 통해 추가 매개변수를 전달하는 것도 가능합니다.

```dart
Navigator.goPage('/search?q=dart&page=2');
```

사용자로부터 입력받은 값으로 주소를 생성할 때는 Dart의 `Uri` 클래스를 활용할 수 있습니다.

```dart
final url = Uri(
  path: '/search',
  queryParameters: {
    'q': 'Dart 프로그래밍',
    'page': '2',
  },
);

Navigator.goPage(url.toString());
```

`Uri` 클래스는 공백과 특수 문자에 필요한 URL 인코딩 작업을 수행합니다.

서버 측에서는 `handle` 내부에서 `request.url.queryParameters`를 통해 이러한 매개변수에 접근할 수 있습니다.

## 8. 페이지 내 특정 영역으로 이동하기

URL에서 `#` 문자 뒤에 오는 부분을 **fragment**라고 합니다.

fragment를 사용하면 페이지 내부의 특정 HTML 요소로 이동할 수 있습니다.

```dart
Page(
  path: '/article',
  builder: (data) => [
    Block.h1('Dart 프로그래밍'),

    Block.button(
      text: '댓글로 이동',
      onClick: (details) {
        Navigator.goPage('/article#comments');
      },
    ),

    Block.p('글 내용...'),

    Block.h2(
      '댓글',
      id: 'comments',
    ),
  ],
)
```

사용자가 버튼을 클릭하면 Tutisella!는 `comments` ID를 가진 요소를 찾아 보이는 영역으로 스크롤합니다.

현재 주소와 대상 주소의 유일한 차이가 fragment인 경우 Tutisella!는 페이지의 HTML 콘텐츠를 다시 요청하지 않고도 이 작업을 수행할 수 있습니다.

```dart
Navigator.goPage('#comments');
```

이 기능은 특히 긴 문서 페이지, 게시글, 목차 섹션에서 유용합니다.

## 9. Block.link와 Navigator의 관계

페이지로 전환하기 위해 항상 버튼과 `onClick` 함수를 정의할 필요는 없습니다.

Tutisella!는 이를 위한 기본 제공 링크 컴포넌트를 제공합니다.

```dart
Block.link(
  '/about',
  text: '소개',
)
```

이 컴포넌트는 HTML 측에서 `a` 요소를 생성합니다.

```html
<a href="/about" data-tutisella-navigate="1">
  소개
</a>
```

`data-tutisella-navigate` 속성은 적절한 조건에서 해당 링크가 Tutisella!의 탐색 시스템에 의해 관리될 수 있음을 나타냅니다.

사용자가 링크를 클릭하면 Tutisella!가 대상 주소를 평가하고 적합한 앱 내 페이지가 있으면 `Navigator.goPage()`를 통해 전환을 수행합니다.

### 표준 브라우저 동작 사용하기

링크가 브라우저에 의해 직접 처리되도록 하려면 `native` 매개변수를 사용할 수 있습니다.

```dart
Block.link(
  '/about',
  text: '소개',
  native: true,
)
```

### 새 탭에서 열기

```dart
Block.link(
  'https://github.com/Welverus/Tutisella',
  text: 'GitHub에서 보기',
  target: '_blank',
)
```

`target: '_blank'`가 사용되면 Tutisella!는 기본적으로 `rel="noopener noreferrer"` 속성도 함께 추가합니다.

### 탐색 메뉴 만들기

여러 링크를 `Block.nav()` 안에 그룹화할 수 있습니다.

```dart
Block.nav(
  label: '메인 메뉴',
  contents: [
    Block.link('/', text: '홈'),
    Block.link('/books', text: '도서 목록'),
    Block.link('/about', text: '소개'),
    Block.link('/contact', text: '문의'),
  ],
)
```

일반 페이지 링크에 `Block.link()`를 사용하면 링크 복사나 새 탭에서 열기와 같은 브라우저의 기본 기능이 유지됩니다.

어떤 작업의 결과로 프로그래밍 방식의 페이지 전환이 필요할 때는 `Navigator` 메서드를 활용할 수 있습니다.

[소스 코드 살펴보기 | Navigation 및 Block.link](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/navigation.dart)

## 10. 페이지 캐시

사용자가 같은 페이지를 반복해서 방문하는 애플리케이션을 생각해 보겠습니다.

전환할 때마다 동일한 HTML 콘텐츠를 다시 전송하면 네트워크 트래픽이 증가할 수 있습니다. Tutisella!는 적절한 페이지 콘텐츠를 클라이언트 메모리에 저장하여 이러한 비용을 줄일 수 있는 캐시 메커니즘을 제공합니다.

캐시 동작은 페이지마다 개별적으로 구성할 수 있습니다.

```dart
Page(
  path: '/about',
  cacheEnabled: true,
  cacheDuration: const Duration(minutes: 10),
  builder: (data) => [
    Block.h1('소개'),
    Block.p('회사 소개 정보입니다.'),
  ],
)
```

| 매개변수 | 기본값 | 역할 |
|---|---|---|
| `cacheEnabled` | `false` | 페이지를 캐시에 저장할 수 있도록 허용합니다. |
| `cacheDuration` | 5분 | 페이지를 캐시에 유지할 수 있는 기간을 지정합니다. |
| `preloadEnabled` | `false` | 페이지를 미리 로드할 수 있도록 허용합니다. |

### 캐시는 어떻게 동작하나요?

서버에서 생성되고 캐싱이 허용된 페이지의 경우 Tutisella!는 HTTP의 `ETag` 메커니즘을 활용합니다.

서버는 생성한 HTML 콘텐츠의 SHA-256 해시에서 `ETag` 값을 생성합니다.

사용자가 같은 페이지를 다시 방문하면 클라이언트는 캐시에 저장된 콘텐츠의 검증 정보를 서버로 전송합니다.

```http
If-None-Match: "abc123"
```

콘텐츠가 변경되지 않았다면 서버는 다음 상태 코드로 응답할 수 있습니다.

```http
304 Not Modified
```

이 경우 클라이언트는 이전에 저장해 둔 HTML 콘텐츠를 사용합니다.

콘텐츠가 변경되었다면 서버는 최신 HTML 문서를 전송하고 캐시가 갱신됩니다.

```text
페이지 요청
     │
     ▼
캐시에 기록이 있는가?
     │
     ├── 아니오 → HTML 콘텐츠 가져오기
     │
     └── 예 → 서버에서 검증하기
                    │
                    ├── 304 → 캐시된 콘텐츠 사용
                    │
                    └── 200 → 새 콘텐츠 사용
```

따라서 캐시가 활성화되어 있다고 해서 항상 HTTP 요청 자체가 사라지는 것은 아닙니다. 콘텐츠의 최신 여부를 검증하면서 동일한 HTML 문서를 다시 전송하는 것을 방지할 수 있습니다.

### 캐시된 페이지 수 확인하기

```dart
final count = Navigator.cacheCount;

print('캐시에 $count개의 페이지가 있습니다.');
```

### 캐시 비우기

```dart
Navigator.clearPageCache();
```

이 작업은 Tutisella!의 탐색 캐시를 비우고 진행 중인 사전 로드 작업을 취소합니다.

브라우저 기록, IndexedDB 데이터 및 기타 저장소 영역은 이 작업의 영향을 받지 않습니다.

### 캐시 제한

현재 Navigator 구현에서는 메모리 사용량을 제한하기 위해 몇 가지 상한이 설정되어 있습니다.

| 항목 | 상한 |
|---|---|
| 캐시된 페이지 수 | 12 |
| 전체 HTML 길이 | 2,097,152자 |
| 단일 페이지의 HTML 길이 | 524,288자 |
| 캐시 유지 시간 | 30분 |
| 동시 사전 로드 수 | 2 |

세션 정보를 사용하는 서버 응답과 `Cache-Control: no-store` 헤더가 포함된 응답은 탐색 캐시에 저장되지 않습니다.

- [소스 코드 살펴보기 | Navigator 캐시 메커니즘](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigator_web.dart)
- [소스 코드 살펴보기 | NavigationResponse](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigation_response.dart)
- [MDN | ETag](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/ETag)

## 11. PreloadPage로 페이지 미리 로드하기

사전 로드, 즉 영어로는 **preloading**이라고 하는 이 기능은 사용자가 방문할 가능성이 높은 페이지의 콘텐츠를 해당 페이지로 이동하기 전에 미리 준비하는 작업입니다.

도서 목록을 보고 있는 사용자가 도서 상세 페이지로 이동할 가능성이 높다고 가정해 보겠습니다.

먼저 대상 페이지에서 필요한 속성을 활성화합니다.

```dart
Page(
  path: '/books/:id',
  cacheEnabled: true,
  preloadEnabled: true,
  cacheDuration: const Duration(minutes: 5),
  builder: (data) {
    final id = data['routeParams']['id'];

    return [
      Block.h1('도서 상세'),
      Block.p('도서 번호: $id'),
    ];
  },
)
```

이제 해당 페이지를 미리 로드해 볼 수 있습니다.

```dart
final result = await Navigator.preloadPage('/books/42');

if (result) {
  print('도서 페이지가 캐시에 준비되었습니다.');
}
```

이 작업은 사용자가 현재 보고 있는 페이지나 브라우저 기록을 변경하지 않습니다.

### 마우스 움직임을 통한 자동 사전 로드

Tutisella!는 적합한 `Block.link()` 링크에서 자동 사전 로드를 지원합니다.

```dart
Block.link(
  '/books/42',
  text: '어린 왕자',
)
```

사용자가 링크 위에 마우스 커서를 올리면 Tutisella!는 대상 페이지의 사전 로드 설정을 확인합니다.

마우스가 링크 위에 약 100밀리초 동안 머무르면 사전 로드 작업이 시작될 수 있습니다.

이 동작 덕분에 사용자가 링크를 클릭하기 전에 대상 페이지의 콘텐츠 준비가 시작됩니다.

사전 로드가 동작하려면 대상 페이지에서 아래 조건이 충족되어야 합니다.

```dart
cacheEnabled: true,
preloadEnabled: true,
```

또한 캐시 기간이 0보다 커야 하며 서버 응답이 캐싱에 적합해야 합니다.

모든 링크를 미리 로드하면 불필요한 네트워크 트래픽이 발생할 수 있습니다. 이 기능은 방문 가능성이 높은 페이지에 사용하는 것이 더 효율적입니다.

[소스 코드 살펴보기 | 사전 로드 알고리즘](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/navigator/navigator_web.dart#L423-L470)

## 12. IsNavigating으로 전환 상태 확인하기

페이지 전환이 진행 중인 동안 사용자가 새로운 전환을 시작하지 못하도록 막고 싶을 수 있습니다.

이럴 때 `isNavigating` 속성을 사용할 수 있습니다.

```dart
Block.button(
  text: '도서 목록 보기',
  onClick: (details) async {
    if (Navigator.isNavigating) return;

    await Navigator.goPage('/books');
  },
)
```

이 예제에서는 진행 중인 탐색 요청이 있을 경우 새로운 작업이 시작되지 않도록 방지했습니다.

Tutisella!는 내부적으로도 동시 탐색 요청을 관리합니다. 새로운 탐색 작업이 시작되면 진행 중이던 이전 앱 내 전환 요청이 취소될 수 있습니다.

이 메커니즘은 먼저 시작되었지만 늦게 완료된 요청이 사용자가 마지막으로 선택한 페이지를 덮어쓰는 것을 방지하는 데 도움이 됩니다.

## 13. 페이지 생명주기와 탐색

Tutisella!에서는 페이지 전환 시 `Page` 클래스의 두 가지 중요한 생명주기 함수를 활용할 수 있습니다.

- `pageStarted`
- `pageClosed`

```dart
Page(
  path: '/profile',

  pageStarted: () {
    print('프로필 페이지가 시작되었습니다.');
  },

  pageClosed: () {
    print('프로필 페이지에서 나갔습니다.');
  },

  builder: (data) => [
    Block.h1('프로필'),
  ],
)
```

`pageStarted`는 클라이언트 측에서 페이지가 준비된 후 실행됩니다.

`pageClosed`는 Tutisella!가 관리하는 앱 내 페이지 전환으로 현재 페이지를 떠날 때 실행됩니다.

예를 들어 일정한 간격으로 데이터를 가져오는 타이머를 만들 수 있습니다.

```dart
import 'dart:async';

import 'package:tutisella/tutisella.dart';

Timer? timer;

Page dashboardPage() {
  return Page(
    path: '/dashboard',

    pageStarted: () {
      timer?.cancel();

      timer = Timer.periodic(
        const Duration(seconds: 10),
        (_) {
          print('데이터를 확인하는 중입니다.');
        },
      );
    },

    pageClosed: () {
      timer?.cancel();
      timer = null;
    },

    builder: (data) => [
      Block.h1('대시보드'),
    ],
  );
}
```

사용자가 대시보드에 들어가면 타이머가 시작됩니다. 앱 내 전환을 통해 다른 페이지로 이동하면 타이머가 중지됩니다.

브라우저 탭을 닫거나 외부 웹사이트로 이동하는 경우 등에는 `pageClosed` 함수의 실행이 보장되지 않습니다.

## 14. Navigator는 백그라운드에서 어떻게 동작하나요?

Tutisella!에서 한 페이지에서 다른 페이지로 전환이 이루어질 때 클라이언트 측에서는 여러 작업이 수행됩니다.

예를 들어 아래와 같은 메서드를 호출했다고 가정해 보겠습니다.

```dart
await Navigator.goPage('/books/42');
```

Tutisella!는 먼저 대상 주소와 애플리케이션에 등록된 페이지들을 평가합니다.

앱 내 전환에 적합한 페이지가 발견되면 일반적으로 다음과 같은 작업이 수행됩니다.

```text
Navigator.goPage('/books/42')
           │
           ▼
      대상 주소 검증
           │
           ▼
     등록된 페이지 찾기
           │
           ▼
        캐시 평가
           │
           ▼
    페이지 콘텐츠 가져오기
           │
           ▼
      HTML 문서 검증
           │
           ▼
    브라우저 기록 업데이트
           │
           ▼
    이전 페이지 상태 정리
           │
           ▼
       pageClosed()
           │
           ▼
    새 HTML 콘텐츠 삽입
           │
           ▼
  Block 및 이벤트 연결 생성
           │
           ▼
     스크롤 위치 설정
           │
           ▼
       pageStarted()
```

전환 과정에서 이전 페이지에 속한 이벤트 리스너, 임시 State 변경 사항, 열려 있는 모달 창, 알림, 실행 중인 애니메이션이 정리됩니다.

새 페이지의 HTML 콘텐츠가 구성될 때 문서 제목, 메타 태그 및 페이지 데이터도 함께 업데이트됩니다.

### 모든 전환이 앱 내에서 이루어지나요?

Tutisella!는 일부 상황에서 브라우저의 표준 페이지 로드 메커니즘을 사용합니다.

예를 들어 다음과 같은 경우입니다.

- 대상 주소가 등록된 페이지와 일치하지 않는 경우
- 대상 페이지가 다른 애플리케이션 빌드에 속한 경우
- 페이지 간에 호환되지 않는 JavaScript 또는 스타일 파일이 있는 경우
- 서버로부터 예상한 HTML 문서 구조를 받지 못한 경우
- 대상 주소가 외부 웹사이트에 속한 경우

이러한 검사는 현재 애플리케이션과 호환되지 않는 HTML 문서가 실행 중인 UI에 삽입되는 것을 방지하는 데 도움이 됩니다.

### 스크롤 위치 유지

긴 도서 목록의 중간까지 스크롤한 뒤 한 도서의 상세 페이지로 들어갔다고 가정해 보겠습니다.

뒤로 돌아갔을 때 목록의 맨 처음부터 다시 시작된다면 사용자 경험에 부정적인 영향을 줄 수 있습니다.

Tutisella!는 브라우저 기록 항목에 해당하는 가로 및 세로 스크롤 위치를 저장합니다. 기록을 통해 뒤로 또는 앞으로 이동할 때 저장된 위치를 복원하려고 시도합니다.

현재 구현에서는 최대 50개의 기록 항목에 대한 스크롤 위치가 저장됩니다.

- [소스 코드 살펴보기 | 페이지 전환 알고리즘](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/navigator/navigator_web.dart#L559-L706)
- [소스 코드 살펴보기 | 브라우저 이벤트 및 기록 관리](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/navigator/navigator_web.dart#L728-L844)
- [MDN | History API 사용하기](https://developer.mozilla.org/en-US/docs/Web/API/History_API/Working_with_the_History_API)

## 요약

Tutisella!에서 탐색 작업을 수행할 때는 필요에 맞는 메서드를 선택할 수 있습니다.

| 수행하려는 작업 | 사용법 |
|---|---|
| 다른 페이지로 이동하기 | `Navigator.goPage('/about')` |
| 현재 기록 항목 교체하기 | `Navigator.replacePage('/about')` |
| 기록에서 뒤로 이동하기 | `Navigator.backPage()` |
| 기록에서 앞으로 이동하기 | `Navigator.forwardPage()` |
| 현재 페이지 새로고침하기 | `Navigator.reloadPage()` |
| 페이지 미리 로드하기 | `Navigator.preloadPage('/about')` |
| 페이지 캐시 비우기 | `Navigator.clearPageCache()` |
| 탐색 상태 확인하기 | `Navigator.isNavigating` |
| 캐시된 페이지 수 확인하기 | `Navigator.cacheCount` |
| 특정 HTML 요소로 이동하기 | `Navigator.goPage('#comments')` |
| 표준 링크 생성하기 | `Block.link('/about')` |
| 브라우저의 기본 탐색 사용하기 | `Block.link('/about', native: true)` |

`Navigator` 클래스는 Tutisella!의 서버 측에서 생성된 페이지 구조를 브라우저의 기록, 캐시 및 DOM 메커니즘과 결합하여 앱 내 탐색을 관리합니다.