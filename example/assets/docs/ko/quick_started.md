# 빠른 시작

Tutisella! 빠른 시작 가이드에 오신 것을 환영합니다. 이 섹션에서는 개발 환경을 준비하고, 첫 번째 웹 애플리케이션을 만들고, Tutisella!의 기본 작동 원리를 배우게 됩니다.

가이드 전반에 걸쳐 간단한 웹 페이지를 만들고, 페이지의 모양을 꾸미며, 사용자 상호작용에 응답하는 카운터를 개발해 보겠습니다.

## 1. 요구 사항

Tutisella!를 사용하려면 컴퓨터에 [Dart SDK](https://dart.dev/get-dart)가 설치되어 있기만 하면 됩니다. Flutter, Node.js 또는 추가적인 웹 개발 환경을 설치할 필요가 없습니다.

시작하기 전에 터미널에서 Dart 버전을 확인하세요.

```bash
dart --version
```

Tutisella!를 사용하려면 최소 Dart 3.14.2 버전을 사용해야 합니다.

아직 Dart 프로그래밍 언어에 익숙하지 않다면 [Dart 언어 소개](https://dart.dev/language) 문서를 살펴보는 것을 권장합니다.

## 2. 첫 번째 프로젝트 만들기

터미널을 열고 아래 명령어를 순서대로 실행하세요.

```bash
dart create -t console my_app
cd my_app
dart pub add tutisella
```

이 명령어들을 통해 순서대로:

1. `my_app`이라는 이름의 새 Dart 프로젝트를 만들었습니다.
2. 생성한 프로젝트의 디렉터리로 이동했습니다.
3. 프로젝트 의존성에 Tutisella! 패키지를 추가했습니다.

웹 애플리케이션을 개발하고 있음에도 불구하고 `console` 템플릿을 사용한 것을 눈치채셨을 것입니다. 그 이유는 애플리케이션이 Dart HTTP 서버를 통해 시작되기 때문입니다. 브라우저에 필요한 HTML, CSS, JavaScript 출력 생성은 Tutisella!가 담당합니다.

Dart의 프로젝트 생성 및 패키지 관리에 대해 더 자세히 알아보려면 [dart create](https://dart.dev/tools/dart-create) 및 [dart pub add](https://dart.dev/tools/pub/cmd/pub-add) 문서를 참고하세요.

## 3. 프로젝트 구조 준비하기

프로젝트의 `bin` 디렉터리에 `my_app.dart`라는 파일이 생성된 것을 볼 수 있습니다. 같은 디렉터리에 `app.dart`라는 새 파일을 만드세요.

이 단계에서 사용할 파일들은 다음과 같습니다.

```text
my_app/
├── bin/
│   ├── my_app.dart
│   └── app.dart
└── pubspec.yaml
```

| 파일 | 역할 |
|---|---|
| `my_app.dart` | 애플리케이션의 진입점입니다. 여기에서 서버가 시작됩니다. |
| `app.dart` | 페이지와 사용자 인터페이스가 정의되는 파일입니다. |
| `pubspec.yaml` | 프로젝트 정보, SDK 요구 사항 및 의존성을 포함합니다. |

Tutisella!는 클라이언트 측에서 실행될 코드를 컴파일할 때 진입 파일이 있는 디렉터리에서 `app.dart` 파일을 찾습니다. 따라서 파일의 이름과 위치가 중요합니다.

## 4. 서버 구성하기

`bin/my_app.dart` 파일의 기존 내용을 아래 코드로 교체하세요.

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

Dart 애플리케이션에서 프로그램 실행이 시작되는 지점은 `main()` 함수입니다. 여기에서 `Tutisella` 객체를 생성하고 `init()` 메서드로 애플리케이션을 시작합니다.

사용한 매개변수들을 살펴봅시다.

| 매개변수 | 설명 |
|---|---|
| `pages` | 애플리케이션에 포함된 페이지들을 반환하는 함수입니다. |
| `isDebugMode` | 개발 모드를 활성화합니다. |
| `systemLanguage` | 프레임워크에서 생성되는 시스템 메시지의 언어를 지정합니다. |

여기서는 아직 `pages` 함수를 정의하지 않았습니다. 다음 단계에서 이 함수를 만들겠습니다.

## 5. 첫 번째 페이지 만들기

`bin/app.dart` 파일에 아래 코드를 추가하세요.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) {
      return [
        Block.h1('Merhaba Dünya!'),
        Block.p('İlk Tutisella uygulamama hoş geldiniz.'),
      ];
    },
  ),
];
```

이 예제에서는 Tutisella!의 세 가지 핵심 개념을 만날 수 있습니다.

### Page

`Page`는 하나의 웹 페이지를 나타냅니다. 페이지의 주소, 콘텐츠, 테마, SEO 정보 및 생명주기와 같은 속성들이 이 클래스를 통해 관리됩니다.

`path: '/'` 표현식은 우리가 만든 페이지가 애플리케이션의 루트 주소에 표시됨을 나타냅니다.

### Builder

`builder`는 페이지의 콘텐츠를 생성하는 함수입니다. 매개변수로 페이지에 전달된 데이터를 받아 `List<Block>`을 반환합니다.

Tutisella!는 페이지를 생성하거나 다시 평가해야 할 때 이 함수를 실행합니다.

### Block

`Block`은 사용자 인터페이스를 구성하는 기본 단위입니다. 제목, 단락, 버튼, 이미지 및 레이아웃 요소는 모두 하나의 Block 객체입니다.

예를 들어 아래의 Dart 코드는:

```dart
Block.h1('Merhaba Dünya!')
```

HTML 측에서는 기본적으로 다음과 같은 구조에 해당합니다.

```html
<h1>Merhaba Dünya!</h1>
```

또한 Tutisella!는 컴포넌트를 관리할 수 있도록 필요한 ID와 스타일 정보를 자동으로 생성합니다.

## 6. 애플리케이션 실행하기

프로젝트의 루트 디렉터리에서 아래 명령어를 실행하세요.

```bash
dart run bin/my_app.dart
```

첫 실행 시 Tutisella!는 의존성을 확인하고, 클라이언트 코드를 JavaScript로 컴파일하며, HTTP 서버를 시작합니다.

작업이 완료되면 브라우저에서 [http://localhost:8884](http://localhost:8884) 주소로 이동하세요.

방금 만든 제목과 단락을 볼 수 있을 것입니다.

개발 모드가 활성화되어 있는 동안 Tutisella!는 Dart 파일의 변경 사항을 추적합니다. 클라이언트 코드가 성공적으로 다시 컴파일되면 브라우저의 페이지가 새로고침됩니다. 서버 측 변경 사항을 적용하려면 애플리케이션을 다시 시작해야 할 수 있습니다.

## 7. 인터페이스 꾸미기

웹 페이지를 만들 때는 컴포넌트의 모양과 서로에 대한 배치 방식을 정해야 합니다.

Tutisella!에서는 레이아웃 작업을 위해 `Row`, `Column`, `Grid`와 같은 레이아웃을 생성하는 Block 메서드를 사용하고, 시각적 속성을 위해서는 `Decoration` 클래스를 사용합니다.

`app.dart` 파일을 다음과 같이 업데이트해 봅시다.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) {
      return [
        Block.column(
          mainAlignment: .center,
          crossAlignment: .center,
          gap: .px(12),
          decoration: Decoration(
            minHeight: .vh(100),
            backgroundColor: Color(0x171717),
          ),
          contents: [
            Block.h1(
              'Merhaba Dünya!',
              decoration: Decoration(
                color: Colors.turquoise,
                fontSize: .px(36),
              ),
            ),
            Block.p(
              'İlk Tutisella uygulamam.',
              decoration: Decoration(
                color: Colors.white,
              ),
            ),
          ],
        ),
      ];
    },
  ),
];
```

이 예제에서는 `Block.column()`을 사용하여 컴포넌트를 수직으로 나열했습니다.

- `mainAlignment`는 주축에서의 정렬을 결정합니다.
- `crossAlignment`는 교차축에서의 정렬을 결정합니다.
- `gap`은 컴포넌트 사이의 간격을 결정합니다.
- `contents`는 하위 컴포넌트들을 포함합니다.
- `decoration`은 컴포넌트의 시각적 속성을 정의합니다.

`.px(12)` 표현식은 12픽셀을, `.vh(100)`은 브라우저 뷰포트 높이 전체를 나타냅니다.

Tutisella!의 레이아웃 시스템은 CSS 속성을 활용합니다. 레이아웃 동작을 더 잘 이해하려면 [CSS Flexbox](https://developer.mozilla.org/en-US/docs/Web/CSS/CSS_flexible_box_layout/Basic_concepts_of_flexbox) 및 [CSS 길이 단위](https://developer.mozilla.org/en-US/docs/Web/CSS/length)에 대해 알아두면 도움이 됩니다.

## 8. 사용자 상호작용 및 상태 관리

이제 사용자가 버튼을 누를 때마다 값이 증가하는 간단한 카운터를 만들어 봅시다.

`app.dart` 파일의 내용을 아래 코드로 교체하세요.

```dart
import 'package:tutisella/tutisella.dart';

int counter = 0;

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) {
      return [
        .column(
          mainAlignment: .center,
          crossAlignment: .center,
          gap: .px(12),
          decoration: Decoration(
            minHeight: .vh(100),
          ),
          contents: [
            .h1('Sayaç'),
            .p('Mevcut değer: $counter'),
            .button(
              text: 'Artır',
              onClick: (details) {
                counter++;
                setState();
              },
            ),
          ],
        ),
      ];
    },
  ),
];
```

버튼을 클릭할 때마다 아래 작업이 수행됩니다.

1. 브라우저가 클릭 이벤트를 생성합니다.
2. `onClick` 함수가 실행됩니다.
3. `counter` 변수의 값이 1 증가합니다.
4. `setState()`가 인터페이스를 다시 평가하도록 합니다.
5. Tutisella!가 필요한 변경 사항을 브라우저의 HTML 요소에 적용합니다.

이 과정 동안 페이지 전체를 다시 로드하거나 서버에 새로운 HTTP 요청을 보낼 필요가 없습니다.

카운터 값은 브라우저 메모리에 저장되므로 페이지를 완전히 새로고침하면 초기 값으로 돌아갑니다.

### 왜 Block을 쓰지 않게 되었나요?

마지막 예제에서 `Block.column()` 대신 `.column()`을, `Block.h1()` 대신 `.h1()`을 사용한 것을 눈치채셨을 것입니다.

이러한 사용법은 Dart의 [Dot Shorthands](https://dart.dev/language/dot-shorthands) 기능 덕분에 가능합니다. Dart가 문맥으로부터 예상되는 데이터 타입을 추론할 수 있는 경우 클래스 이름을 반복해서 작성할 필요가 없습니다.

따라서 아래의 두 표현식은 동일한 결과를 생성합니다.

```dart
Block title = Block.h1('Merhaba!');
```

```dart
Block title = .h1('Merhaba!');
```

## 9. Tutisella!는 내부적으로 어떻게 작동하나요?

지금까지 Dart 코드만 작성하여 HTTP 서버와 상호작용형 웹 인터페이스를 모두 만들었습니다.

이를 가능하게 하기 위해 Tutisella!는 애플리케이션을 두 가지 서로 다른 실행 환경에서 평가합니다.

### 서버 측

브라우저가 페이지를 요청하면 서버는 해당 `Page` 객체를 찾습니다. 페이지의 `builder` 함수를 실행하여 Block 트리를 생성하고, 이 트리를 HTML 및 CSS 출력으로 변환합니다.

이 접근 방식을 [서버 사이드 렌더링 (SSR)](https://web.dev/articles/rendering-on-the-web)이라고 합니다.

### 클라이언트 측

Tutisella!는 브라우저에서 실행되어야 하는 Dart 코드를 JavaScript로 컴파일합니다. 브라우저는 이 코드를 실행하여 사용자 상호작용, 상태 변경 및 페이지 전환을 관리합니다.

인터페이스 변경이 발생하면 Tutisella!는 기존 DOM 구조를 새로 생성된 구조와 비교하고 필요한 업데이트를 수행합니다.

이러한 아키텍처 때문에 `app.dart` 내에서 사용하는 라이브러리는 서버 환경과 브라우저 환경 모두와 호환되어야 합니다. 데이터베이스 연결, 비밀 키 및 서버 전용 작업은 서버 측에 유지해야 합니다.
