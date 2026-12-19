# 페이지 구조

웹 애플리케이션에서 사용자는 서로 다른 주소에 방문하여 다양한 콘텐츠에 접근합니다. 쇼핑몰의 메인 페이지, 상품 상세 정보, 사용자 프로필, 장바구니가 이러한 예시에 해당합니다.

Tutisella!에서는 이러한 각 페이지가 `Page` 클래스로 정의됩니다. 페이지의 주소, 콘텐츠, 모양, 생명주기 및 브라우저와의 상호작용은 이 클래스를 통해 관리됩니다.

이 장에서는 `Page` 클래스의 구조, 전달할 수 있는 매개변수, 그리고 페이지를 생성하는 방법을 살펴보겠습니다.

## 1. 페이지 정의하기

가장 기본적인 형태의 페이지는 다음과 같이 생성할 수 있습니다.

```dart
Page(
  path: '/',
  builder: (data) {
    return [
      Block.h1('Ana Sayfa'),
      Block.p('Web siteme hoş geldiniz.'),
    ];
  },
)
```

`Page` 클래스의 유일한 필수 매개변수는 `path` 값입니다. 하지만 콘텐츠를 화면에 표시하려면 `builder` 함수도 함께 정의해야 합니다.

페이지를 별도의 Dart 함수 내부에 정의하는 것도 가능합니다.

```dart
Page homePage() {
  return Page(
    path: '/',
    builder: (data) {
      return [
        .h1('Ana Sayfa'),
        .p('Web siteme hoş geldiniz.'),
      ];
    },
  );
}
```

그런 다음 생성한 페이지를 `app.dart` 내부에 등록할 수 있습니다.

```dart
List<Page> pages() => [
  homePage(),
];
```

프로젝트가 커질수록 각 페이지를 별도의 파일로 정의하면 소스 코드의 가독성과 유지보수성이 높아집니다.

```text
bin/
├── my_app.dart
├── app.dart
└── app/
    └── pages/
        ├── home_page.dart
        ├── about_page.dart
        └── contact_page.dart
```

이 디렉터리 구조는 권장 사항입니다. Tutisella!는 페이지를 어떤 하위 디렉터리에 저장해야 하는지 강제하지 않습니다.

## 2. Page 매개변수

`Page` 클래스는 페이지의 다양한 속성을 관리하기 위해 여러 매개변수를 제공합니다.

| 매개변수 | 타입 | 설명 |
|---|---|---|
| `path` | `String` | 페이지의 주소를 지정합니다. |
| `builder` | `Function` | 페이지의 UI를 생성합니다. |
| `decoration` | `Decoration?` | 페이지 본문의 CSS 속성을 지정합니다. |
| `theme` | `TutisellaTheme?` | 페이지의 전반적인 테마를 지정합니다. |
| `isDarkTheme` | `bool?` | 다크 테마와 관련된 브라우저 알림을 관리합니다. |
| `seo` | `Seo?` | 페이지별 SEO 정보를 정의합니다. |
| `imports` | `List<Import>?` | 페이지에 외부 리소스를 추가합니다. |
| `pageStarted` | `Function?` | 페이지가 클라이언트 측에서 시작될 때 실행됩니다. |
| `pageClosed` | `Function?` | 앱 내 페이지 전환 시 현재 페이지가 닫힐 때 실행됩니다. |
| `exportStatic` | `bool?` | 페이지를 정적으로 내보낼 수 있도록 합니다. |
| `cacheEnabled` | `bool` | 페이지 캐시를 활성화합니다. |
| `cacheDuration` | `Duration` | 페이지를 캐시에 유지할 수 있는 기간을 지정합니다. |
| `preloadEnabled` | `bool` | 페이지를 미리 불러올 수 있도록 합니다. |
| `windowEvents` | `Map<String, EventCallback>` | 브라우저 창에 속한 이벤트를 정의합니다. |
| `documentEvents` | `Map<String, EventCallback>` | HTML 문서에 속한 이벤트를 정의합니다. |

이 매개변수들 외에도 다수의 브라우저 이벤트를 `Page` 클래스를 통해 직접 정의할 수 있습니다.

클래스의 모든 매개변수와 기본값은 [Page 소스 코드](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page.dart)에서 확인할 수 있습니다.

## 3. Path와 페이지 주소

`path`는 페이지가 어떤 URL 경로를 통해 접근 가능한지를 결정합니다.

```dart
Page(
  path: '/about',
  builder: (data) => [
    .h1('Hakkımızda'),
  ],
)
```

이 페이지는 개발 환경에서 `http://localhost:8884/about` 주소로 접근할 수 있습니다.

여러 페이지를 정의해 보겠습니다.

```dart
List<Page> pages() => [
  Page(
    path: '/',
    builder: (_) => [
      .h1('Ana Sayfa'),
    ],
  ),
  Page(
    path: '/about',
    builder: (_) => [
      .h1('Hakkımızda'),
    ],
  ),
  Page(
    path: '/contact',
    builder: (_) => [
      .h1('İletişim'),
    ],
  ),
];
```

Tutisella!는 들어온 요청의 주소를 등록된 페이지들과 비교하여 어떤 페이지를 생성할지 결정합니다.

| 요청 주소 | 표시될 페이지 |
|---|---|
| `/` | 메인 페이지 |
| `/about` | 회사 소개 |
| `/contact` | 문의 |
| `/example` | 404 페이지를 찾을 수 없음 |

페이지 주소를 정의할 때는 대소문자 구분과 주소 끝에 붙는 `/` 문자에 주의하세요. 현재 라우팅 시스템에서는 `/about`과 `/about/`을 서로 다른 주소로 처리합니다.

### 동적 페이지 주소

수천 권의 서로 다른 책이 있는 도서 판매 애플리케이션을 생각해 봅시다. 모든 책마다 별도의 `Page`를 정의하는 대신 가변 주소를 사용할 수 있습니다.

```dart
Page(
  path: '/books/:id',
  builder: (data) {
    final id = data['routeParams']['id'] as String;

    return [
      .h1('Kitap Detayları'),
      .p('Kitap numarası: $id'),
    ];
  },
)
```

주소 안의 `:id` 표현식은 동적 매개변수를 정의합니다.

| 방문한 주소 | `id` 값 |
|---|---|
| `/books/1` | `1` |
| `/books/42` | `42` |
| `/books/abc` | `abc` |

동적 주소 매개변수는 `String` 타입으로 전달됩니다. 숫자 값을 기대한다면 변환 및 검증 작업을 직접 수행해야 합니다.

```dart
final id = int.tryParse(data['routeParams']['id']);
```

여러 개의 동적 매개변수를 정의할 수도 있습니다.

```dart
Page(
  path: '/categories/:category/books/:id',
  builder: (data) {
    final params = data['routeParams'];

    return [
      .h1('Kategori: ${params['category']}'),
      .p('Kitap: ${params['id']}'),
    ];
  },
)
```

`/categories/history/books/25` 주소에 방문하면 `routeParams`에는 다음 데이터가 포함됩니다.

```json
{
  "category": "history",
  "id": "25"
}
```

Tutisella!는 먼저 고정 주소를 평가한 뒤 동적 주소를 평가합니다. 따라서 `/books/new`와 `/books/:id`가 함께 정의되어 있을 때 `/books/new` 주소로 들어온 요청은 고정 페이지와 일치합니다.

이 작업은 `Page` 클래스의 `isDynamic`, `matchPath()` 및 `find()` 메서드에 의해 수행됩니다.

[소스 코드 보기 | 페이지 매칭 알고리즘](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/page.dart#L144-L186)

## 4. Builder 함수

`builder`는 사용자에게 보여줄 페이지의 콘텐츠를 생성하는 함수입니다.

소스 코드에서의 정의는 다음과 같습니다.

```dart
final List<Block> Function(Map<String, dynamic> data)? builder;
```

이 정의로부터 세 가지 중요한 사실을 알 수 있습니다.

- `builder`는 매개변수로 `Map<String, dynamic>`을 받습니다.
- 반환값으로 `List<Block>`을 돌려줍니다.
- 동기적으로 동작하는 함수입니다.

Builder 내부에서는 Dart의 조건문, 반복문, 변수 및 함수를 사용할 수 있습니다.

```dart
Page(
  path: '/books',
  builder: (data) {
    final books = [
      'Çalıkuşu',
      'Kürk Mantolu Madonna',
      'İnce Memed',
    ];

    return [
      .h1('Kitaplığım'),

      if (books.isEmpty)
        .p('Henüz bir kitap bulunmuyor.'),

      for (final book in books)
        .p(book),
    ];
  },
)
```

이 예시에서는 컬렉션 내부에서 사용할 수 있는 Dart의 `if` 및 `for` 표현식을 활용했습니다.

목록에 새 책을 추가하고 UI가 다시 평가되면 새 책도 자동으로 콘텐츠에 포함됩니다.

이러한 언어 기능에 대한 자세한 내용은 [Dart Collections](https://dart.dev/language/collections) 문서를 참고할 수 있습니다.

### Builder는 언제 실행되나요?

`builder` 함수는 애플리케이션이 실행되는 동안 여러 번 호출될 수 있습니다.

예를 들어:

- 서버가 초기 HTML 문서를 생성할 때,
- 브라우저가 클라이언트 측 UI를 준비할 때,
- `setState()`가 호출되었을 때,
- 페이지가 사용하는 화면 정보가 변경되었을 때,
- 앱 내 페이지 전환이 발생했을 때.

따라서 `builder` 내부에서는 호출될 때마다 반복되기를 원치 않는 작업을 수행하지 않아야 합니다.

다음 사용법이 그 예시입니다.

```dart
builder: (data) {
  Client.send('/api/visit', {});

  return [
    .h1('Ana Sayfa'),
  ];
},
```

이러한 방식은 UI가 다시 생성될 때마다 동일한 HTTP 요청이 반복되는 원인이 될 수 있습니다.

일회성 클라이언트 작업에는 `pageStarted`를, 사용자가 시작하는 작업에는 해당 이벤트 함수를 사용하는 것이 좋습니다.

## 5. Builder 내부의 data 매개변수

`builder` 함수에 전달되는 `data`는 페이지를 생성할 때 필요한 데이터를 담고 있습니다.

이 데이터는 서버 측에서 결정할 수 있습니다.

예를 들어 서버가 다음과 같은 응답을 생성한다고 가정해 봅시다.

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': 'JeaFriday',
    'age': 25,
    'isPremium': true,
  },
);
```

이 데이터는 페이지 내부에서 바로 사용할 수 있습니다.

```dart
Page(
  path: '/profile',
  builder: (data) {
    final username = data['username'] as String? ?? 'Misafir';
    final age = data['age'] as int?;
    final isPremium = data['isPremium'] == true;

    return [
      .h1(username),

      if (age != null)
        .p('Yaş: $age'),

      if (isPremium)
        .strong('Premium üye'),
    ];
  },
)
```

`Server.getPage()`는 서버의 `handle` 함수 내부에서 사용해야 하며, 전달된 주소는 요청 주소와 일치해야 합니다.

전달되는 데이터는 JSON 형식으로 변환 가능해야 합니다.

### 데이터는 브라우저로 어떻게 전달되나요?

Tutisella!는 서버에서 온 페이지 데이터를 JSON 형식으로 변환합니다. 그런 다음 UTF-8과 Base64를 사용하여 HTML 문서 내의 `meta` 요소에 배치합니다.

```html
<meta name="tutisella-page-data" content="...">
```

클라이언트 측의 JavaScript 코드는 이 데이터를 읽어 다시 Dart 객체로 변환합니다. 이를 통해 서버와 클라이언트가 동일한 초기 데이터를 사용할 수 있습니다.

**보안상 중요:** Base64는 인코딩 방식일 뿐이며 기밀성을 보장하지 않습니다. `data`에 추가한 모든 정보는 브라우저에서 읽을 수 있습니다. UI에 표시하지 않은 값이라도 HTML 소스에 포함될 수 있습니다.

따라서 비밀번호, 비공개 API 키 및 서버에만 남아 있어야 하는 정보는 `data`에 추가하지 말아야 합니다.

관련 구현:

- [서버 측 페이지 데이터 준비](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart)
- [클라이언트 측 페이지 데이터 읽기](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart)

## 6. 페이지 모양 구성하기

Tutisella!는 페이지의 모양을 관리하기 위해 `decoration`과 `theme` 매개변수를 제공합니다.

### Decoration

페이지에 전달된 `Decoration`은 HTML 문서의 `body` 요소에 대한 스타일 속성을 결정합니다.

```dart
Page(
  path: '/',
  decoration: Decoration(
    display: .flex,
    flexDirection: .column,
    alignItems: .center,
    justifyContent: .center,
    minHeight: .vh(100),
    backgroundColor: Color(0x171717),
    scrollBar: ScrollBar(visible: false),
  ),
  builder: (_) => [
    .h1('Merhaba Dünya!'),
    .p('Sayfanın merkezindeyim.'),
  ],
)
```

이 예시에서는 페이지 바로 아래에 있는 컴포넌트들이 가로 및 세로 중앙에 정렬되었습니다.

### Theme

`TutisellaTheme`은 페이지 내부에서 사용되는 컴포넌트들의 전반적인 모양을 결정합니다.

```dart
final theme = TutisellaTheme(
  background: Color(0x0A0A0A),
  primary: Colors.turquoise,
  surface: Color(0x171717),
  textColor: Color(0xFAFAFA),
  secondaryTextColor: Color(0xA1A1A1),
  colorScheme: .dark,
);
```

생성한 테마는 여러 페이지에서 사용할 수 있습니다.

```dart
Page(
  path: '/',
  theme: theme,
  builder: (_) => [
    .h1('Ana Sayfa'),
  ],
)
```

`isDarkTheme` 매개변수의 기본값은 `true`로 설정되어 있습니다. 이 매개변수는 브라우저에 다크 색 구성표와 관련된 메타데이터를 전송할지 제어합니다. 테마 색상은 `TutisellaTheme`을 통해 구성됩니다.

[소스 코드 보기 | TutisellaTheme](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/theme.dart)

## 7. 외부 리소스 및 SEO

### Imports

페이지 내부에서 외부 글꼴, CSS 파일 또는 JavaScript 라이브러리를 사용하고 싶을 수 있습니다.

이러한 리소스는 `imports` 매개변수로 정의할 수 있습니다.

```dart
Page(
  path: '/',
  imports: [
    Import.googleFont('Ubuntu Mono'),
    Import.css('/assets/styles.css'),
    Import.js('/assets/script.js'),
  ],
  builder: (_) => [
    .h1('Ana Sayfa'),
  ],
)
```

Tutisella!는 정의된 리소스를 HTML 문서의 `head` 섹션에 추가합니다.

지원되는 리소스 유형에는 `googleFont`, `localFont`, `css`, `js` 및 `favicon`이 있습니다.

[소스 코드 보기 | Import](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/assets/import.dart)

### SEO

각 페이지는 고유한 검색 엔진 및 소셜 미디어 정보를 가질 수 있습니다.

```dart
Page(
  path: '/about',
  seo: const Seo(
    title: 'Hakkımızda',
    description: 'Ekibimiz ve çalışmalarımız hakkında bilgiler.',
    language: 'tr',
    keywords: [
      'Tutisella',
      'Dart',
      'Web geliştirme',
    ],
    includeInSitemap: true,
  ),
  builder: (_) => [
    .h1('Hakkımızda'),
  ],
)
```

Tutisella!는 `Tutisella().init()` 내부에 정의된 전역 SEO 설정을 페이지별 설정과 결합합니다.

따라서 모든 페이지에 공통으로 적용되는 정보를 매번 다시 정의할 필요가 없습니다.

[소스 코드 보기 | Seo](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/seo.dart)

## 8. 페이지 생명주기

페이지가 표시되기 시작하는 시점과 사용자가 다른 페이지로 이동할 때 현재 페이지가 닫히는 시점은 애플리케이션이 관리해야 하는 두 가지 중요한 단계입니다.

Tutisella!는 이러한 작업을 위해 `pageStarted`와 `pageClosed` 함수를 제공합니다.

```dart
Page(
  path: '/profile',

  pageStarted: () {
    print('Profil sayfası başlatıldı.');
  },

  pageClosed: () {
    print('Profil sayfasından ayrılındı.');
  },

  builder: (_) => [
    .h1('Profil'),
  ],
)
```

### pageStarted

페이지의 클라이언트 측 UI가 준비된 후 실행됩니다.

다음과 같은 작업에 사용할 수 있습니다.

- HTTP 요청 수행.
- 로컬 데이터베이스에서 정보 읽기.
- 애니메이션 시작.
- 타이머 생성.
- 특정 컴포넌트의 상태 업데이트.

```dart
Page(
  path: '/profile',

  pageStarted: () async {
    final result = await Client.send('/api/profile', {});

    if (result == null) {
      State('username').setText('Bilgiler alınamadı.');
      return;
    }

    State('username').setText(
      result['username'] as String? ?? 'Misafir',
    );
  },

  builder: (_) => [
    .h1('Profil'),
    .p('Yükleniyor...', id: 'username'),
  ],
)
```

이 예시에서는 페이지가 처음 생성될 때 사용자에게 로딩 텍스트가 표시됩니다. 서버 응답을 받으면 해당 컴포넌트의 내용이 업데이트됩니다.

### pageClosed

Tutisella!가 관리하는 앱 내 페이지 전환 시 현재 페이지에서 벗어날 때 실행됩니다.

특히 생성한 리소스를 해제할 때 유용합니다.

```dart
import 'dart:async';
import 'package:tutisella/tutisella.dart';

Timer? timer;

Page clockPage() {
  return Page(
    path: '/clock',

    pageStarted: () {
      timer = Timer.periodic(
        const Duration(seconds: 1),
        (_) {
          State('clock').setText(
            DateTime.now().toString(),
          );
        },
      );
    },

    pageClosed: () {
      timer?.cancel();
      timer = null;
    },

    builder: (_) => [
      .h1('Saat'),
      .p('Hazırlanıyor...', id: 'clock'),
    ],
  );
}
```

사용자가 다른 페이지로 이동하면 타이머가 중지됩니다. 이를 통해 더 이상 표시되지 않는 페이지에 대해 불필요한 작업이 계속 실행되는 것을 방지합니다.

브라우저 탭을 닫거나 페이지를 완전히 새로 고침하는 동안에는 `pageClosed` 함수의 실행이 보장되지 않습니다. 중요한 데이터 저장 로직을 이 함수에만 의존해서는 안 됩니다.

## 9. 페이지 이벤트

생명주기 함수 외에도 브라우저가 생성하는 이벤트를 직접 수신할 수 있습니다.

```dart
Page(
  path: '/',

  onResize: (details) {
    print('Ekran genişliği: ${Page.info.width}');
  },

  onOnline: (details) {
    print('İnternet bağlantısı sağlandı.');
  },

  onOffline: (details) {
    print('İnternet bağlantısı kesildi.');
  },

  builder: (_) => [
    .h1('Ana Sayfa'),
  ],
)
```

자주 사용되는 페이지 이벤트는 다음과 같습니다.

| 이벤트 | 발생 조건 |
|---|---|
| `onLoad` | 페이지와 관련 리소스의 로드가 완료되었을 때 |
| `onResize` | 브라우저 창의 크기가 변경되었을 때 |
| `onScroll` | 문서가 스크롤되었을 때 |
| `onFocus` | 브라우저 창이 포커스를 얻었을 때 |
| `onBlur` | 브라우저 창이 포커스를 잃었을 때 |
| `onOnline` | 브라우저가 온라인 상태로 전환되었을 때 |
| `onOffline` | 브라우저가 오프라인 상태로 전환되었을 때 |
| `onVisibilityChange` | 문서의 가시성 상태가 변경되었을 때 |
| `onHashChange` | URL 내의 프래그먼트가 변경되었을 때 |
| `onPopState` | 브라우저 기록의 활성 항목이 변경되었을 때 |
| `onBeforeUnload` | 문서가 닫히거나 새로 고침되기 직전 |

더 구체적인 이벤트 정의가 필요한 경우 `windowEvents`와 `documentEvents` 매개변수를 활용할 수 있습니다.

브라우저 이벤트의 동작 원리에 대한 자세한 내용은 [MDN Web Events](https://developer.mozilla.org/en-US/docs/Web/Events) 문서에서 확인할 수 있습니다.

## 10. Page.info로 페이지 정보에 접근하기

`Page.info`는 현재 페이지와 실행 환경에 대한 정보를 제공하는 정적 속성입니다.

이 속성에 접근하기 위해 새로운 `Page` 객체를 생성할 필요는 없습니다.

```dart
final info = Page.info;
```

예를 들어 사용자의 화면 너비에 따라 페이지 콘텐츠를 변경할 수 있습니다.

```dart
Page(
  path: '/',
  builder: (data) {
    final info = Page.info;

    return [
      .h1('Ana Sayfa'),

      if (info.isMobile)
        .p('Mobil görünüm'),

      if (info.isTablet)
        .p('Tablet görünümü'),

      if (info.isDesktop)
        .p('Masaüstü görünümü'),
    ];
  },
)
```

Tutisella!는 `builder` 내부에서 읽히는 화면 정보를 추적합니다. 해당 값 중 하나가 변경되면 UI가 다시 평가되도록 합니다.

| 속성 | 설명 |
|---|---|
| `width`, `height` | 브라우저 뷰포트 크기 |
| `screenWidth`, `screenHeight` | 화면 크기 |
| `isMobile` | 너비가 768픽셀 미만인 경우 |
| `isTablet` | 너비가 768픽셀에서 1024픽셀 사이인 경우 |
| `isDesktop` | 너비가 최소 1024픽셀 이상인 경우 |
| `isBrowser` | 코드가 브라우저 환경에서 실행 중인 경우 |
| `isDebugMode` | 개발 모드가 활성화된 경우 |
| `isStatic` | 정적으로 생성된 페이지에 있는 경우 |
| `path` | 현재 페이지의 주소 경로 |
| `queryParameters` | URL 쿼리 매개변수 |
| `seo` | 현재 페이지의 SEO 정보 |

서버 측에서는 사용자의 실제 화면 크기를 아직 알 수 없으므로 기본값으로 1024×768 값이 사용됩니다. 브라우저가 실행되기 시작하면 실제 크기를 얻게 됩니다.

`Page.info`는 플랫폼에 따라 서로 다른 구현을 사용합니다.

- [PageInfo 클래스](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page_info.dart)
- [서버 구현](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page_info_server.dart)
- [브라우저 구현](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page_info_web.dart)

## 11. 캐시 및 사전 로드

Tutisella!는 페이지 간 전환 속도를 높이기 위해 선택적인 캐시 시스템을 제공합니다.

```dart
Page(
  path: '/about',
  cacheEnabled: true,
  preloadEnabled: true,
  cacheDuration: const Duration(minutes: 10),
  builder: (_) => [
    .h1('Hakkımızda'),
  ],
)
```

이 속성들의 기본값은 다음과 같습니다.

| 매개변수 | 기본값 |
|---|---|
| `cacheEnabled` | `false` |
| `preloadEnabled` | `false` |
| `cacheDuration` | 5분 |

### 캐시

캐시가 활성화되면 Tutisella!는 적합한 페이지 응답을 클라이언트 메모리에 저장할 수 있습니다.

서버 측에서 생성된 페이지에는 `ETag`와 `If-None-Match` 메커니즘이 활용됩니다. 콘텐츠가 변경되지 않았다면 서버는 `304 Not Modified` 응답을 반환할 수 있습니다.

이를 통해 동일한 HTML 콘텐츠가 반복해서 전송되는 것을 방지할 수 있습니다.

### 사전 로드

사용자가 방문할 가능성이 높은 페이지를 미리 불러오려면 다음 메서드를 사용할 수 있습니다.

```dart
Navigator.preloadPage('/about');
```

사전 로드가 작동하려면 대상 페이지의 `cacheEnabled`와 `preloadEnabled` 속성이 모두 활성화되어 있어야 합니다.

세션 시스템을 사용하는 페이지는 사용자별 데이터를 보호하기 위해 캐시되지 않습니다.

이 메커니즘의 세부 사항은 다음 자료에서 확인할 수 있습니다.

- [Tutisella! Navigator](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigator_web.dart)
- [서버 캐시 응답](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigation_response.dart)
- [MDN | HTTP Caching](https://developer.mozilla.org/en-US/docs/Web/HTTP/Guides/Caching)

## 12. 정적 페이지

콘텐츠가 자주 변경되지 않고 모든 방문자에게 동일한 방식으로 생성될 수 있는 페이지는 정적으로 내보낼 수 있습니다.

```dart
Page(
  path: '/about',
  exportStatic: true,
  builder: (_) => [
    .h1('Hakkımızda'),
    .p('Ekibimiz hakkında bilgiler.'),
  ],
)
```

프로덕션 빌드 시 이 페이지는 다음 위치로 내보내집니다.

```text
build/static/about/index.html
```

정적으로 생성된 페이지도 JavaScript를 통해 사용자 상호작용을 지원할 수 있습니다. 그러나 서버 측에서 수행되는 작업을 위해서는 별도로 실행되는 서버가 필요합니다.

`/products/:id`와 같은 동적 주소는 직접 정적으로 내보낼 수 없습니다. 정적 내보내기 시에는 페이지의 주소가 사전에 정해져 있어야 합니다.

[소스 코드 보기 | StaticExport](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/static_export.dart)

## 13. 페이지를 찾을 수 없을 때 어떻게 되나요?

Tutisella!는 방문한 주소와 일치하는 페이지를 찾지 못하면 기본 404 페이지를 생성합니다.

직접 오류 페이지를 디자인하려면 `/404` 주소를 가진 Page를 정의할 수 있습니다.

```dart
Page notFoundPage() {
  return Page(
    path: '/404',
    seo: const Seo(
      title: 'Sayfa bulunamadı',
      noIndex: true,
    ),
    builder: (_) => [
      .column(
        mainAlignment: .center,
        crossAlignment: .center,
        gap: .px(12),
        decoration: Decoration(
          minHeight: .vh(100),
        ),
        contents: [
          .h1('404'),
          .p('Aradığınız sayfa bulunamadı.'),
          .link('/', text: 'Ana sayfaya dön'),
        ],
      ),
    ],
  );
}
```

이 페이지를 다른 페이지들과 마찬가지로 `pages()` 함수에 추가하기만 하면 됩니다.

```dart
List<Page> pages() => [
  homePage(),
  aboutPage(),
  notFoundPage(),
];
```

Tutisella!는 일치하지 않는 주소에 대해 이 페이지를 사용하고 HTTP 상태 코드를 `404`로 설정합니다.

한편 동적 주소에는 중요한 세부 사항이 있습니다. `/books/:id` 라우트가 정의되었을 때 `/books/999` 주소는 유효한 라우트 매칭입니다. 그러나 데이터 소스에 999번 책이 존재하는지 여부는 프레임워크가 스스로 알 수 없습니다.

이러한 경우 레코드의 존재 여부를 서버 측에서 확인하고 적절한 HTTP 응답을 생성하는 것은 애플리케이션의 책임입니다.