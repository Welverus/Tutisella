# Tutisella!의 모든 것

웹 애플리케이션을 구성하는 기본 요소들을 생각해 봅시다. 사용자가 방문할 수 있는 페이지, 이 페이지에 포함된 제목, 텍스트, 이미지, 버튼, 그리고 이들이 어떻게 배치될지를 결정하는 레이아웃이 있습니다.

Tutisella!는 이러한 모든 구조를 두 개의 핵심 클래스를 중심으로 구성합니다.

- **Page**는 웹 페이지를 나타냅니다.
- **Block**은 페이지의 인터페이스를 구성하는 컴포넌트를 나타냅니다.

Tutisella!로 애플리케이션을 개발할 때 접하게 되는 대부분의 구조는 직간접적으로 이 두 클래스와 관련되어 있습니다. 따라서 먼저 이 클래스들의 역할과 서로 간의 관계를 이해하는 것이 중요합니다.

## 1. Page란 무엇인가요?

웹 페이지는 화면에 보이는 콘텐츠 외에도 주소, 제목, 설명, 테마 및 다양한 동작을 가집니다.

Tutisella!에서는 이러한 모든 속성이 `Page` 클래스 내부에 정의됩니다.

```dart
Page(
  path: '/',
  seo: const Seo(
    title: 'Ana Sayfa',
    description: 'Web sitemin ana sayfası.',
  ),
  builder: (data) {
    return [
      Block.h1('Merhaba Dünya!'),
      Block.p('Web siteme hoş geldiniz.'),
    ];
  },
)
```

이 예제에는 서로 다른 세 가지 책임이 있습니다.

| 속성 | 책임 |
|---|---|
| `path` | 페이지가 어떤 주소에서 표시될지 결정합니다. |
| `seo` | 페이지의 제목, 설명 및 기타 메타데이터를 정의합니다. |
| `builder` | 페이지의 인터페이스를 생성합니다. |

예를 들어 `Seo` 내부에 정의한 `title`은 브라우저 탭에 표시되는 페이지 제목을 결정합니다. 반면 `Block.h1()`은 페이지 본문에서 사용자에게 보여지는 제목을 생성합니다.

둘 다 제목이지만 HTML 문서 내부에서는 서로 다른 역할을 수행합니다.

```html
<html>
  <head>
    <title>Ana Sayfa</title>
  </head>
  <body>
    <h1>Merhaba Dünya!</h1>
    <p>Web siteme hoş geldiniz.</p>
  </body>
</html>
```

위 HTML은 해당 예제를 단순화한 결과입니다.

`Page` 클래스가 가진 모든 속성은 [Tutisella! 소스 코드의 page.dart 파일](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page.dart)에서 확인할 수 있습니다.

## 2. Block이란 무엇인가요?

`Block`은 Tutisella!의 기본 인터페이스 단위입니다. HTML 요소의 유형, 콘텐츠, 외관, 속성 및 상호작용을 정의할 수 있습니다.

예를 들어 문단을 만들고 싶다고 가정해 봅시다.

```dart
Block(
  tag: 'p',
  text: 'Merhaba Dünya!',
)
```

이 정의를 통해 생성되는 HTML 요소의 기본 형태는 다음과 같습니다.

```html
<p>Merhaba Dünya!</p>
```

동일한 작업을 Tutisella!가 제공하는 기본 메서드로도 수행할 수 있습니다.

```dart
Block.p('Merhaba Dünya!')
```

두 가지 사용 방식 모두 `Block` 객체를 생성합니다.

`Block` 클래스의 주요 속성 중 일부는 다음과 같습니다.

| 속성 | 설명 |
|---|---|
| `tag` | 생성할 HTML 요소의 유형입니다. |
| `id` | 컴포넌트의 고유 식별자입니다. |
| `text` | 컴포넌트의 텍스트 콘텐츠입니다. |
| `contents` | 컴포넌트 내부에 포함되는 다른 컴포넌트들입니다. |
| `decoration` | 컴포넌트의 시각적 속성입니다. |
| `attributes` | HTML 속성 및 이벤트 정의입니다. |
| `className` | 컴포넌트의 CSS 클래스입니다. |
| `onClick` | 클릭이 발생했을 때 실행할 함수입니다. |

여기서 중요한 세부 사항이 있습니다. Tutisella!의 `Block` 개념은 CSS의 `display: block` 속성과는 무관합니다. `span`, `button`, `img` 또는 `input` 요소 역시 Tutisella! 내부에서는 하나의 Block으로 표현됩니다.

관련 소스 코드는 [block.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/block.dart) 파일에서 찾을 수 있습니다.

## 3. 왜 모든 것이 Block인가요?

제목, 버튼, 이미지는 서로 매우 다른 특성을 가지고 있습니다. 그럼에도 인터페이스 안에서 함께 존재할 수 있어야 하며, 동일한 방식으로 관리될 수 있어야 합니다.

다음 예제를 살펴봅시다.

```dart
List<Block> contents = [
  Block.h1('Profilim'),
  Block.image('/assets/profile.png'),
  Block.p('JeaFriday'),
  Block.button(
    text: 'Profili düzenle',
    onClick: (details) {
      print('Düzenleme başlatıldı.');
    },
  ),
];
```

이 목록에는 네 개의 서로 다른 HTML 요소가 들어 있습니다. 하지만 Dart 관점에서 각각의 반환 타입이 `Block`이므로 모두 같은 리스트 안에 저장할 수 있습니다.

이러한 공통 구조 덕분에 다음과 같은 이점이 있습니다.

- 서로 다른 컴포넌트를 동일한 데이터 구조 안에 보관할 수 있습니다.
- 컴포넌트를 서로의 내부에 중첩하여 배치할 수 있습니다.
- 인터페이스를 Dart 함수로 만들어 재사용할 수 있습니다.
- 모든 컴포넌트를 공통된 HTML 생성 과정으로 처리할 수 있습니다.
- 상태 관리를 다양한 컴포넌트 유형에 동일하게 적용할 수 있습니다.

이 접근 방식은 프레임워크가 각 컴포넌트 유형마다 완전히 독립적인 인터페이스 관리 시스템을 개발해야 하는 부담을 줄여 줍니다.

### 기본 제공 컴포넌트는 어떻게 동작하나요?

Tutisella!에서 `Block.h1()`, `Block.image()` 또는 `Block.button()`과 같은 표현을 사용하면 내부적으로 해당 컴포넌트를 생성하는 헬퍼 메서드가 실행됩니다.

예를 들어 `Block` 클래스 내부에는 다음과 같은 정의가 포함되어 있습니다.

```dart
static const h1 = Text.h1;
static const p = Text.p;
static const row = Layout.row;
static const column = Layout.column;
static const button = Button.create;
static const image = Media.image;
```

따라서 다음 두 가지 사용 방식은 동일한 컴포넌트를 생성합니다.

```dart
Block.h1('Merhaba Dünya!')
```

```dart
Text.h1('Merhaba Dünya!')
```

Tutisella!는 여러 카테고리로 나뉜 컴포넌트들에 `Block`을 통한 공통 접근 지점을 제공합니다.

이러한 구조가 어떻게 구현되어 있는지는 관련 소스 파일에서 확인할 수 있습니다.

- [Text | 텍스트 컴포넌트](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/text.dart)
- [Layout | 레이아웃 컴포넌트](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/layout.dart)
- [Button | 버튼 컴포넌트](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/button.dart)
- [Media | 미디어 컴포넌트](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/media.dart)
- [Input | 입력 컴포넌트](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/input.dart)

## 4. Block 트리

웹 페이지의 요소들은 대부분 계층적인 관계를 가집니다. 하나의 카드 안에 이미지, 제목, 설명이 들어갈 수 있으며, 카드 자체도 다른 레이아웃 요소 안에 포함될 수 있습니다.

Tutisella!에서는 이러한 관계를 `contents` 속성으로 구성합니다.

```dart
Block.column(
  contents: [
    Block.h1('Kitaplığım'),
    Block.row(
      contents: [
        Block.image(
          '/assets/book.png',
          width: 100,
        ),
        Block.column(
          contents: [
            Block.h2('Kürk Mantolu Madonna'),
            Block.p('Sabahattin Ali'),
          ],
        ),
      ],
    ),
  ],
)
```

이 코드가 생성하는 인터페이스 구조는 트리 형태로 나타낼 수 있습니다.

```text
Column
├── H1
└── Row
    ├── Image
    └── Column
        ├── H2
        └── P
```

이 구조에서 다른 컴포넌트를 내부에 포함하는 컴포넌트를 상위 컴포넌트라고 하고, 그 내부에 포함된 컴포넌트를 하위 컴포넌트라고 할 수 있습니다.

Block의 `contents` 속성 역시 `List<Block>` 타입입니다. 덕분에 인터페이스를 필요한 만큼의 깊이로 구성할 수 있습니다.

다만 HTML 규칙은 여전히 유효합니다. 예를 들어 `img`, `input`, `br` 같은 HTML 요소는 하위 요소를 가질 수 없습니다.

이러한 계층적 접근 방식은 브라우저가 HTML 문서를 표현하기 위해 사용하는 [Document Object Model (DOM)](https://developer.mozilla.org/en-US/docs/Web/API/Document_Object_Model/Introduction) 구조와 직접적으로 연결되어 있습니다.

## 5. 나만의 컴포넌트 만들기

애플리케이션의 여러 영역에서 동일한 인터페이스를 사용하고 싶을 수 있습니다. 예를 들어 도서 판매 사이트에서는 각 책마다 비슷한 카드 디자인이 필요할 것입니다.

Tutisella!에서 나만의 컴포넌트를 만들려면 `Block`을 반환하는 Dart 함수를 작성하기만 하면 됩니다.

```dart
Block bookCard({
  required String title,
  required String author,
}) {
  return Block.column(
    gap: .px(8),
    decoration: Decoration(
      padding: .px(16),
      backgroundColor: Color(0x171717),
      borderRadius: .px(12),
    ),
    contents: [
      .h2(title),
      .p(author),
    ],
  );
}
```

이제 이 컴포넌트를 서로 다른 데이터와 함께 원하는 만큼 사용할 수 있습니다.

```dart
Page(
  path: '/books',
  builder: (data) {
    return [
      .h1('Kitaplığım'),
      .column(
        gap: .px(12),
        contents: [
          bookCard(
            title: 'Kürk Mantolu Madonna',
            author: 'Sabahattin Ali',
          ),
          bookCard(
            title: 'Çalıkuşu',
            author: 'Reşat Nuri Güntekin',
          ),
          bookCard(
            title: 'Saatleri Ayarlama Enstitüsü',
            author: 'Ahmet Hamdi Tanpınar',
          ),
        ],
      ),
    ];
  },
)
```

카드의 디자인을 변경하고 싶을 때는 `bookCard()` 함수만 수정하면 됩니다.

### 여러 개의 Block 반환하기

경우에 따라 컴포넌트들을 새로운 컨테이너 요소 안에 감싸지 않고 함께 사용하고 싶을 수 있습니다.

이를 위해 `List<Block>`을 반환하는 함수를 만들 수 있습니다.

```dart
List<Block> pageHeader() {
  return [
    .h1('Kitaplığım'),
    .p('Okumak istediğiniz kitabı seçin.'),
    .sizedBox(height: 20),
  ];
}
```

이 함수가 반환하는 리스트는 Dart의 스프레드 연산자를 사용하여 기존 리스트에 추가할 수 있습니다.

```dart
Page(
  path: '/books',
  builder: (data) {
    return [
      ...pageHeader(),
      bookCard(
        title: 'Çalıkuşu',
        author: 'Reşat Nuri Güntekin',
      ),
    ];
  },
)
```

`...` 연산자는 반환된 리스트의 요소들을 해당 위치에 각각 개별적으로 추가합니다. 따라서 불필요한 추가 HTML 컨테이너가 생성되지 않습니다.

이에 대한 자세한 내용은 [Dart 컬렉션과 스프레드 연산자](https://dart.dev/language/collections#spread-operators) 문서에서 확인할 수 있습니다.

## 6. Page와 Block은 어떻게 HTML로 변환되나요?

Tutisella!는 페이지를 생성할 때 먼저 해당 `Page` 객체를 결정합니다. 그런 다음 페이지의 `builder` 함수를 실행하여 `List<Block>`을 얻습니다.

모든 Block은 자신의 HTML 표현을 생성할 수 있는 `toHTML()` 메서드를 가지고 있습니다.

```dart
final block = Block.h1('Merhaba Dünya!');

print(block.toHTML());
```

하나의 Block 내부에 다른 Block 객체들이 포함되어 있다면, 해당 객체들의 `toHTML()` 메서드도 함께 호출됩니다. 이 과정은 트리의 가장 아래에 있는 컴포넌트에 도달할 때까지 계속됩니다.

컴퓨터 과학에서는 이러한 방식을 [재귀 (recursion)](https://developer.mozilla.org/en-US/docs/Glossary/Recursion)라고 부릅니다.

생성 과정을 단순화하면 다음과 같이 나타낼 수 있습니다.

```text
Page
  │
  └── builder(data)
        │
        └── List<Block>
              │
              ├── Block.toHTML()
              ├── Block.toHTML()
              │     ├── Block.toHTML()
              │     └── Block.toHTML()
              └── Block.toHTML()
                        │
                        ▼
                  HTML 문서
```

서버는 이렇게 생성된 HTML 콘텐츠를 페이지의 SEO 정보, 테마, 외부 리소스 및 필요한 JavaScript 파일과 결합하여 브라우저로 전송합니다.

클라이언트 측에서는 동일한 인터페이스 정의가 이벤트 리스너를 연결하고 상태 변경 사항을 DOM에 적용하는 데 사용됩니다.

이 과정의 소스 코드는 다음 파일들에서 확인할 수 있습니다.

| 소스 | 역할 |
|---|---|
| [page.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page.dart) | 페이지 정의 및 콘텐츠 생성 |
| [block.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/block.dart) | 컴포넌트 정의 및 HTML 변환 |
| [page_renderer.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart) | HTML 문서 생성 |
| [reactive_web.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart) | 클라이언트 상호작용 및 DOM 업데이트 |

## 7. 언제 Page를 쓰고, 언제 Block을 써야 하나요?

인터페이스를 개발할 때는 만들려는 구조가 독립적인 페이지인지, 아니면 기존 페이지의 일부인지 판단해야 합니다.

| 만들려는 구조 | 사용할 유형 |
|---|---|
| 메인 페이지 | `Page` |
| 사용자 프로필 페이지 | `Page` |
| 상품 상세 페이지 | `Page` |
| 내비게이션 바 | `Block` |
| 사용자 프로필 카드 | `Block` |
| 상품 카드 | `Block` |
| 로그인 폼 | `Block` |
| 여러 개의 독립적인 인터페이스 요소 | `List<Block>` |

예를 들어 쇼핑 애플리케이션에서 `/products` 주소는 하나의 Page로 표현됩니다. 이 페이지에 표시되는 각 상품 카드는 Block으로 만들 수 있습니다. 사용자가 상품을 선택했을 때 이동하는 `/products/:id` 주소 역시 별도의 Page로 정의할 수 있습니다.

이러한 구분을 통해 애플리케이션의 라우팅 구조와 인터페이스 컴포넌트를 서로 독립적으로 개발할 수 있습니다. 페이지는 애플리케이션의 주소로 접근 가능한 영역을 구성하고, Block 객체는 그 영역의 콘텐츠를 구성합니다.