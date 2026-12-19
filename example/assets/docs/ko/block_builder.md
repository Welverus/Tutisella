# Block 구조와 Block들

Tutisella!에서 사용자 인터페이스를 구성할 때 가장 자주 사용하게 되는 클래스는 `Block` 클래스입니다. 제목부터 복잡한 폼 구조, 이미지부터 애니메이션이 적용된 컴포넌트까지 모든 UI 요소가 이 클래스를 통해 표현됩니다.

Tutisella!는 110개(또는 그 이상!)의 기본 제공 컴포넌트 메서드뿐만 아니라 Markdown 지원 및 커스텀 HTML 요소를 생성할 수 있는 범용 Block 구조를 제공합니다.

이 섹션에서는 기본 제공 컴포넌트들과 사용 방법, 그리고 내부적으로 어떤 과정을 거쳐 처리되는지 살펴봅니다.

## 1. Block 클래스의 구조

Block 객체를 생성하는 가장 기본적인 방법은 `Block` 클래스의 생성자를 직접 사용하는 것입니다.

```dart
Block(
  tag: 'div',
  id: 'welcome',
  className: 'welcome-container',
  decoration: Decoration(
    padding: .px(16),
    backgroundColor: Color(0x171717),
    borderRadius: .px(12),
  ),
  contents: [
    .h1('Merhaba Dünya!'),
    .p('Tutisella uygulamama hoş geldiniz.'),
  ],
)
```

이 예제에서는 HTML `div` 요소를 생성하고 스타일을 지정한 뒤, 그 안에 두 개의 서로 다른 컴포넌트를 배치했습니다.

### Block 매개변수

| 매개변수 | 타입 | 설명 |
|---|---|---|
| `tag` | `String` | 생성할 HTML 태그를 지정합니다. |
| `id` | `String` | 컴포넌트의 고유 ID를 지정합니다. |
| `text` | `String?` | 컴포넌트의 텍스트 내용을 지정합니다. |
| `contents` | `List<Block>?` | 하위 컴포넌트들을 포함합니다. |
| `decoration` | `Decoration?` | CSS 속성을 정의합니다. |
| `attributes` | `Attributes?` | HTML 속성과 이벤트를 정의합니다. |
| `className` | `String?` | CSS 클래스를 지정합니다. |
| `title` | `String?` | 컴포넌트에 대한 추가 정보를 제공합니다. |
| `role` | `String?` | 컴포넌트의 접근성 역할을 지정합니다. |
| `tabindex` | `String?` | 키보드 포커스 동작을 제어합니다. |
| `lang` | `String?` | 콘텐츠의 언어를 명시합니다. |
| `dir` | `String?` | 텍스트의 쓰기 방향을 지정합니다. |
| `dataName` | `String?` | HTML 요소에 `data-name` 속성을 추가합니다. |
| `onClick` | `EventCallback?` | 클릭 이벤트를 처리합니다. |

범용 Block 생성자에서 필수인 유일한 매개변수는 `tag` 값입니다. 반면 기본 제공 컴포넌트들은 사용 목적에 따라 서로 다른 필수 매개변수를 가질 수 있습니다.

[소스 코드 보기 | Block 클래스](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/block.dart)

## 2. 기본 제공 Block은 어떻게 동작할까요?

Tutisella!는 모든 HTML 요소를 수동으로 작성하지 않아도 되도록 다양한 헬퍼 메서드를 제공합니다.

예를 들어 제목을 만들고 싶다고 가정해 봅시다.

```dart
Block(
  tag: 'h1',
  text: 'Merhaba Dünya!',
)
```

동일한 컴포넌트를 아래와 같은 표현으로도 생성할 수 있습니다.

```dart
Block.h1('Merhaba Dünya!')
```

`Block` 클래스의 소스 코드를 살펴보면 다음과 같은 정의들을 확인할 수 있습니다.

```dart
static const h1 = Text.h1;
static const p = Text.p;
static const row = Layout.row;
static const column = Layout.column;
static const button = Button.create;
static const image = Media.image;
```

여기에서는 함수를 값으로 다룰 수 있는 Dart의 특성을 활용합니다. `Block.h1`은 `Text.h1` 함수를 직접 참조합니다.

따라서 아래 세 가지 사용법은 모두 동일합니다.

```dart
Block first = Block.h1('Merhaba!');
Block second = Text.h1('Merhaba!');
Block third = .h1('Merhaba!');
```

세 번째 사용법은 Dart의 **dot shorthand** 기능을 활용합니다. 기대되는 데이터 타입이 이미 알려져 있으므로 클래스 이름을 반복해서 작성할 필요가 없습니다.

### buildBlock 함수

버튼, 폼 요소, 미디어 컴포넌트, 테이블 등 많은 기본 제공 컴포넌트는 내부적으로 `buildBlock()`이라는 공통 헬퍼 함수를 사용합니다.

예를 들면 다음과 같습니다.

```dart
Block.button(
  text: 'Kaydet',
  disabled: false,
  onClick: (details) {
    print('Kaydet butonuna tıklandı.');
  },
)
```

이 호출은 다음 단계를 거칩니다.

```text
Block.button()
      │
      ▼
Button.create()
      │
      ▼
buildBlock()
      │
      ├── HTML 속성을 준비합니다
      ├── 이벤트 함수를 연결합니다
      ├── 시각적 속성을 전달합니다
      └── Block 객체를 생성합니다
```

모든 컴포넌트가 이 헬퍼 함수를 반드시 사용하는 것은 아닙니다. 예를 들어 텍스트와 레이아웃 컴포넌트는 자체적인 생성 메커니즘을 가지고 있습니다.

`buildBlock()`은 프레임워크 내부 메커니즘에서 사용됩니다. 애플리케이션을 개발할 때는 범용 `Block` 클래스와 기본 제공 메서드를 사용하는 것만으로 충분합니다.

- [Block 메서드 정의](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/block.dart#L351-L460)
- [buildBlock 함수 소스 코드](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/block_builder.dart)

## 3. 텍스트 컴포넌트

텍스트 컴포넌트는 `Text` 클래스 내부에 정의되어 있습니다.

Tutisella!는 HTML의 시맨틱 구조를 유지하면서 다양한 목적에 맞는 텍스트 요소를 생성할 수 있도록 지원합니다.

| Block | 사용 목적 |
|---|---|
| `.h1()` – `.h6()` | 다양한 수준의 제목 |
| `.p()` | 문단 |
| `.span()` | 인라인 텍스트 그룹 |
| `.b()` | 시각적으로 강조되는 텍스트 |
| `.strong()` | 중요한 콘텐츠 |
| `.i()` | 다른 어조나 용어 표현 |
| `.em()` | 의미적 강조 |
| `.u()` | 텍스트 밑줄 표시 |
| `.s()` | 유효하지 않거나 오래된 콘텐츠 |
| `.small()` | 부가 설명 및 작은 텍스트 |
| `.mark()` | 하이라이트된 텍스트 |
| `.del()` | 삭제된 콘텐츠 |
| `.ins()` | 나중에 추가된 콘텐츠 |
| `.sub()` | 아래 첨자 |
| `.sup()` | 위 첨자 |
| `.code()` | 소스 코드 |
| `.pre()` | 서식이 미리 지정된 텍스트 |
| `.blockquote()` | 블록 수준 인용문 |
| `.q()` | 인라인 인용문 |
| `.cite()` | 작품명 또는 출처 제목 |
| `.abbr()` | 약어 |
| `.kbd()` | 키보드 입력 |
| `.samp()` | 프로그램 출력 예시 |
| `.variable()` | 변수 또는 수학적 표현 |
| `.dfn()` | 정의되는 용어 |
| `.time()` | 날짜 또는 시간 |
| `.address()` | 연락처 정보 |
| `.label()` | 레이블 |
| `.a()` | HTML 링크 요소 |
| `.br()` | 줄 바꿈 |
| `.wbr()` | 가능한 줄 바꿈 지점 |
| `.rich()` | 여러 텍스트 컴포넌트 결합 |

예제:

```dart
Block.column(
  contents: [
    .h1('Tutisella!'),
    .h2('Kurulum'),
    .p('Terminal üzerinden aşağıdaki komutu çalıştırın.'),
    .code('dart pub add tutisella'),
    .small('Dart SDK gereklidir.'),
  ],
)
```

### 리치 텍스트

텍스트의 특정 부분에만 다른 스타일이나 의미를 부여하고 싶을 때 `.rich()`를 사용할 수 있습니다.

```dart
Block.rich(
  contents: [
    .span('Bu işlem '),
    .strong('geri alınamaz'),
    .span('. Devam etmek istiyor musunuz?'),
  ],
)
```

### 코드 하이라이팅

`Decoration` 내부의 `highlightLanguage` 속성을 사용하면 소스 코드를 구문에 맞게 색상으로 강조할 수 있습니다.

```dart
Block.pre(
  '''
void main() {
  print("Merhaba Dünya!");
}
''',
  decoration: Decoration(
    highlightLanguage: 'dart',
    backgroundColor: Color(0x171717),
    padding: .px(16),
    borderRadius: .px(8),
  ),
)
```

Dart, Java, Kotlin, JavaScript, TypeScript, Python, HTML, CSS, SQL, JSON, YAML, Bash, PowerShell, C, C++, CSV 등의 형식을 지원합니다.

- [Text 소스 코드](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/text.dart)
- [코드 하이라이팅 메커니즘](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/highlight_text.dart)

## 4. 레이아웃 컴포넌트

레이아웃 컴포넌트는 다른 Block 객체들이 페이지 내에서 어떻게 배치될지를 결정합니다.

이 컴포넌트들은 `Layout` 클래스 내부에 정의되어 있으며 주로 CSS Flexbox와 Grid 기능을 활용합니다.

| Block | 설명 |
|---|---|
| `.row()` | 컴포넌트를 가로로 나열합니다. |
| `.column()` | 컴포넌트를 세로로 나열합니다. |
| `.stack()` | 컴포넌트를 겹쳐서 배치할 수 있게 합니다. |
| `.positioned()` | 컴포넌트의 절대 위치를 지정합니다. |
| `.wrap()` | 공간에 맞지 않는 컴포넌트를 다음 줄로 넘깁니다. |
| `.grid()` | 지정된 열 수에 따라 그리드를 생성합니다. |
| `.center()` | 컴포넌트를 가로 및 세로 중앙에 배치합니다. |
| `.spacer()` | 유연한 빈 공간을 생성합니다. |
| `.sizedBox()` | 지정된 크기를 가진 영역을 생성합니다. |

### Row와 Column

```dart
Block.column(
  gap: .px(16),
  contents: [
    .h1('Kullanıcı profili'),
    .row(
      gap: .px(8),
      contents: [
        .image('/assets/profile.png', width: 48),
        .strong('JeaFriday'),
        .spacer(),
        .button(text: 'Düzenle'),
      ],
    ),
  ],
)
```

`Row`와 `Column`에서 자주 마주치게 되는 매개변수는 다음과 같습니다.

| 매개변수 | 설명 |
|---|---|
| `mainAlignment` | 주축에서의 정렬을 지정합니다. |
| `crossAlignment` | 교차축에서의 정렬을 지정합니다. |
| `gap` | 컴포넌트 사이의 간격을 지정합니다. |
| `scrollable` | 주축 방향의 스크롤을 활성화합니다. |
| `isExpanded` | 유연한 레이아웃에서 컴포넌트가 사용 가능한 공간을 채우도록 합니다. |

`Row`의 주축은 가로 방향이고 `Column`의 주축은 세로 방향입니다. 이 차이는 정렬 매개변수의 동작에 직접적인 영향을 미칩니다.

### Grid

```dart
Block.grid(
  columns: 3,
  gap: .px(12),
  contents: [
    .p('Birinci'),
    .p('İkinci'),
    .p('Üçüncü'),
    .p('Dördüncü'),
    .p('Beşinci'),
    .p('Altıncı'),
  ],
)
```

이 예제는 3열 그리드 레이아웃을 생성합니다.

```text
┌───────────┬───────────┬───────────┐
│ 첫 번째   │ 두 번째   │ 세 번째   │
├───────────┼───────────┼───────────┤
│ 네 번째   │ 다섯 번째 │ 여섯 번째 │
└───────────┴───────────┴───────────┘
```

### Stack과 Positioned

```dart
Block.stack(
  contents: [
    .image('/assets/product.png', width: 300),
    .positioned(
      top: 10,
      right: 10,
      content: .strong('Yeni'),
    ),
  ],
)
```

`Stack`은 하위 컴포넌트들을 동일한 CSS Grid 영역에 배치합니다. `Positioned`는 전달된 컴포넌트의 CSS 위치 지정 속성을 변경합니다.

이 두 컴포넌트를 함께 사용하면 이미지 위에 배지, 버튼 또는 설명을 배치할 수 있습니다.

### content와 contents의 차이

Tutisella!에서 이 두 매개변수는 서로 다른 데이터 타입을 나타냅니다.

```dart
Block.center(
  content: .p('Tek bir bileşen'),
)
```

```dart
Block.column(
  contents: [
    .p('Birinci bileşen'),
    .p('İkinci bileşen'),
  ],
)
```

`content`는 단일 Block을 받고, `contents`는 `List<Block>`을 받습니다.

[소스 코드 보기 | Layout](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/layout.dart)

## 5. 버튼

버튼 컴포넌트는 `Button` 클래스에 정의되어 있습니다.

| Block | 설명 |
|---|---|
| `.button()` | 범용으로 커스터마이징 가능한 버튼을 생성합니다. |
| `.normal()` | 기본 버튼을 생성합니다. |
| `.submit()` | 폼 제출 동작을 실행합니다. |
| `.reset()` | 폼 요소를 초기값으로 되돌립니다. |

```dart
Block.button(
  text: 'Kaydet',
  onClick: (details) {
    showSuccessToast('Kaydedildi.');
  },
)
```

버튼 내부에 다른 컴포넌트를 함께 사용할 수도 있습니다.

```dart
Block.button(
  contents: [
    .row(
      gap: .px(8),
      contents: [
        .icon(Icons.user, size: 20),
        .span('Profilim'),
      ],
    ),
  ],
  onClick: (_) {
    Navigator.goPage('/profile');
  },
)
```

`.button()` 메서드의 기본 HTML 타입은 `button`으로 설정되어 있습니다. 따라서 폼 내부에 배치하더라도 자동으로 폼 제출이 발생하지 않습니다.

[소스 코드 보기 | Button](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/button.dart)

## 6. 입력 컴포넌트

입력 컴포넌트는 사용자로부터 다양한 형태의 데이터를 입력받기 위해 사용됩니다.

| Block | 사용 목적 |
|---|---|
| `.input()` | HTML 입력 타입을 직접 지정 |
| `.inputText()` | 한 줄 텍스트 |
| `.password()` | 비밀번호 입력 |
| `.email()` | 이메일 주소 |
| `.number()` | 숫자 값 |
| `.checkbox()` | 체크 가능한 선택 항목 |
| `.radio()` | 그룹 내 단일 선택 |
| `.range()` | 슬라이더를 통한 숫자 선택 |
| `.file()` | 파일 선택 |
| `.date()` | 날짜 선택 |
| `.color()` | 색상 선택 |
| `.hidden()` | 화면에 보이지 않는 폼 필드 |
| `.textarea()` | 여러 줄 텍스트 |
| `.select()` | 선택 목록 |
| `.option()` | 선택 목록의 항목 |
| `.optionGroup()` | 선택 항목 그룹화 |

### 텍스트 입력

```dart
Block.inputText(
  id: 'username',
  name: 'username',
  placeholder: 'Kullanıcı adınız',
  maxLength: 32,
  isRequired: true,
  onInput: (details) {
    print(details.value);
  },
)
```

사용자가 입력한 값은 나중에 ID를 통해 읽어올 수도 있습니다.

```dart
final username = State('username').getValue();
```

### 선택 목록

```dart
Block.select(
  id: 'language',
  contents: [
    .option('Türkçe', value: 'tr'),
    .option('English', value: 'en'),
    .option('Deutsch', value: 'de'),
  ],
  onChange: (details) {
    print(details.value);
  },
)
```

### 체크박스

```dart
Block.checkbox(
  id: 'agreement',
  checked: false,
  onChange: (details) {
    print(details.checked);
  },
)
```

텍스트 필드의 값은 `details.value`로, 체크 가능한 요소의 상태는 `details.checked`로 읽을 수 있습니다.

입력 컴포넌트가 브라우저 측에서 수행하는 유효성 검사는 사용자 경험을 향상시킵니다. 서버로 전송되는 데이터는 서버 측에서도 별도로 검증해야 합니다.

[소스 코드 보기 | Input](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/input.dart)

## 7. 폼 컴포넌트

폼은 서로 관련된 사용자 입력을 논리적인 하나의 단위로 묶기 위해 사용됩니다.

| Block | 대응 HTML 요소 | 설명 |
|---|---|---|
| `.form()` | `form` | 폼을 생성합니다. |
| `.fieldset()` | `fieldset` | 관련 필드를 그룹화합니다. |
| `.legend()` | `legend` | 필드 그룹에 제목을 추가합니다. |
| `.formLabel()` | `label` | 입력 요소에 설명 레이블을 연결합니다. |
| `.output()` | `output` | 연산 결과를 표시합니다. |

간단한 도서 검색 폼을 만들어 봅시다.

```dart
Block.form(
  onSubmit: (details) {
    details.preventDefault();

    final name = State('book-name').getValue();

    if (name == null || name.trim().isEmpty) {
      showWarningToast('Bir kitap adı giriniz.');
      return;
    }

    State('result').setText('Aranan kitap: $name');
  },
  contents: [
    .column(
      gap: .px(12),
      contents: [
        .formLabel(
          'Kitap adı',
          forId: 'book-name',
        ),
        .inputText(
          id: 'book-name',
          isRequired: true,
        ),
        .submit('Ara'),
        .p('', id: 'result'),
      ],
    ),
  ],
)
```

`details.preventDefault()`는 브라우저의 기본 폼 제출 동작을 막아줍니다. 이를 통해 폼 데이터를 Dart 코드에서 직접 처리할 수 있습니다.

`formLabel`의 `forId` 매개변수는 레이블과 해당 입력 필드 사이에 의미적 연결을 만듭니다. 이 연결은 키보드와 스크린 리더를 사용하는 방문자에게 매우 중요합니다.

[소스 코드 보기 | Form](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/form.dart)

## 8. 미디어 컴포넌트

Tutisella!는 이미지, 오디오, 비디오 및 벡터 그래픽을 `Media` 클래스를 통해 관리합니다.

| Block | 사용 목적 |
|---|---|
| `.icon()` | 기본 제공 벡터 아이콘 |
| `.image()` | 이미지 |
| `.video()` | 비디오 플레이어 |
| `.audio()` | 오디오 플레이어 |
| `.source()` | 대체 미디어 소스 |
| `.track()` | 자막 및 텍스트 트랙 |
| `.picture()` | 조건에 맞는 다양한 이미지 소스 |
| `.iframe()` | 외부 HTML 문서 |
| `.canvas()` | 프로그래밍 방식의 드로잉 영역 |
| `.svg()` | 벡터 그래픽 |
| `.svgPath()` | SVG 드로잉 경로 |

### 이미지 사용

```dart
Block.image(
  Assets.get('images/book.png'),
  alt: 'Kitabın ön kapağı',
  width: 240,
  lazy: true,
  decoration: Decoration(
    borderRadius: .px(12),
  ),
)
```

`alt` 매개변수는 이미지의 대체 텍스트를 제공합니다. `lazy` 속성은 브라우저가 이미지 로딩을 지연시킬 수 있도록 합니다.

### 아이콘 사용

```dart
Block.icon(
  Icons.user,
  size: 32,
  color: Colors.turquoise,
  label: 'Kullanıcı profili',
)
```

Tutisella!의 기본 제공 아이콘은 SVG 컴포넌트로 생성됩니다. `IconWeight`를 통해 지원되는 다양한 아이콘 굵기를 선택할 수 있습니다.

### 비디오 사용

```dart
Block.video(
  controls: true,
  contents: [
    .source(
      Assets.get('videos/example.mp4'),
      type: 'video/mp4',
    ),
    .track(
      Assets.get('videos/subtitles.vtt'),
      lang: 'tr',
      label: 'Türkçe',
    ),
  ],
)
```

- [Media 소스 코드](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/media.dart)
- [아이콘 시스템](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/icons/icon.dart)
- [기본 제공 아이콘 목록](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/icons/icons.dart)

## 9. 리스트 컴포넌트

HTML에는 순서 있는 목록, 순서 없는 목록, 설명 목록을 만들기 위한 다양한 요소가 있습니다. Tutisella!는 이러한 요소들을 `ListView` 클래스를 통해 제공합니다.

| Block | 대응 HTML 요소 |
|---|---|
| `.ordered()` | `ol` |
| `.unordered()` | `ul` |
| `.item()` | `li` |
| `.description()` | `dl` |
| `.term()` | `dt` |
| `.definition()` | `dd` |

### 순서 있는 목록

```dart
Block.ordered(
  contents: [
    .item(text: 'Dart SDK kurulumunu gerçekleştir.'),
    .item(text: 'Yeni bir proje oluştur.'),
    .item(text: 'Tutisella paketini ekle.'),
  ],
)
```

### 동적 목록

Dart의 컬렉션 생성 기능을 사용하여 데이터 목록을 UI로 바로 변환할 수 있습니다.

```dart
final languages = [
  'Dart',
  'Java',
  'Kotlin',
  'Python',
];

final list = Block.unordered(
  contents: [
    for (final language in languages)
      .item(text: language),
  ],
);
```

### 설명 목록

```dart
Block.description(
  contents: [
    .term('Page'),
    .definition('Bir web sayfasını temsil eder.'),
    .term('Block'),
    .definition('Bir arayüz bileşenini temsil eder.'),
  ],
)
```

[소스 코드 보기 | ListView](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/list_view.dart)

## 10. 테이블 컴포넌트

테이블은 행과 열의 관계를 가진 데이터를 표시하는 데 사용됩니다.

| Block | 대응 HTML 요소 | 역할 |
|---|---|---|
| `.table()` | `table` | 테이블을 생성합니다. |
| `.tableHead()` | `thead` | 헤더 섹션을 생성합니다. |
| `.tableBody()` | `tbody` | 본문 데이터 섹션을 생성합니다. |
| `.tableFoot()` | `tfoot` | 푸터 섹션을 생성합니다. |
| `.tableRow()` | `tr` | 행을 생성합니다. |
| `.tableCell()` | `td` | 데이터 셀을 생성합니다. |
| `.tableHeader()` | `th` | 헤더 셀을 생성합니다. |

```dart
Block.table(
  caption: 'Kitap listesi',
  headers: [
    .tableRow(
      contents: [
        .tableHeader(text: 'Kitap', scope: 'col'),
        .tableHeader(text: 'Yazar', scope: 'col'),
      ],
    ),
  ],
  rows: [
    .tableRow(
      contents: [
        .tableCell(text: 'Çalıkuşu'),
        .tableCell(text: 'Reşat Nuri Güntekin'),
      ],
    ),
    .tableRow(
      contents: [
        .tableCell(text: 'İnce Memed'),
        .tableCell(text: 'Yaşar Kemal'),
      ],
    ),
  ],
)
```

생성된 테이블은 다음과 같은 데이터를 표시합니다.

| 도서 | 저자 |
|---|---|
| Çalıkuşu | Reşat Nuri Güntekin |
| İnce Memed | Yaşar Kemal |

`Block.table()` 메서드는 `headers`, `rows`, `footer` 매개변수를 사용하여 해당하는 HTML 섹션을 자동으로 생성합니다.

셀을 병합하려면 `colSpan`과 `rowSpan` 속성을 활용할 수 있습니다.

[소스 코드 보기 | Table](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/table.dart)

## 11. 내비게이션 컴포넌트

내비게이션 컴포넌트는 사용자가 다른 페이지로 이동하거나 파일을 다운로드할 수 있도록 하는 데 사용됩니다.

| Block | 설명 |
|---|---|
| `.link()` | 링크를 생성합니다. |
| `.nav()` | 내비게이션 링크들을 그룹화합니다. |
| `.download()` | 파일 다운로드 링크를 생성합니다. |

```dart
Block.nav(
  label: 'Ana menü',
  contents: [
    .row(
      gap: .px(16),
      contents: [
        .link('/', text: 'Ana Sayfa'),
        .link('/books', text: 'Kitaplar'),
        .link('/about', text: 'Hakkımızda'),
      ],
    ),
  ],
)
```

`Block.link()`는 실제 HTML `a` 요소를 생성합니다. 적절한 링크는 Tutisella!의 클라이언트 측 내비게이션 시스템으로 관리할 수 있습니다.

브라우저의 기본 이동 동작을 사용하고 싶을 때는 `native` 매개변수를 활성화할 수 있습니다.

```dart
Block.link(
  'https://dart.dev',
  text: 'Dart dokümanları',
  target: '_blank',
  native: true,
)
```

파일 다운로드 링크를 생성하려면:

```dart
Block.download(
  Assets.get('documents/guide.pdf'),
  text: 'Kılavuzu indir',
  fileName: 'guide.pdf',
)
```

[소스 코드 보기 | Navigation](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/navigation.dart)

## 12. Markdown 컴포넌트

Tutisella!는 Markdown 형식의 텍스트를 Block 트리로 직접 변환할 수 있습니다.

```dart
Block.markdown('''
# Tutisella!

Bu bir **Markdown** örneğidir.

- Birinci madde
- İkinci madde
- Üçüncü madde
''')
```

Markdown 콘텐츠를 처리할 때는 다음 단계가 수행됩니다.

1. 텍스트를 Markdown 파서가 읽습니다.
2. 제목, 문단, 목록 및 기타 콘텐츠를 파싱합니다.
3. 지원하는 요소를 Block 객체로 변환합니다.
4. 링크와 이미지 주소를 확인합니다.
5. 언어가 지정된 코드 블록에 구문 강조를 적용합니다.

Markdown 지원은 GitHub Flavored Markdown 확장을 활용합니다. Tutisella!는 파싱된 요소를 자체적으로 지원하는 태그로 제한합니다.

`Assets.readFile()`을 사용하여 Markdown 파일을 읽어올 수도 있습니다.

```dart
final content = await Assets.readFile(
  'docs/introduction.md',
);
```

그런 다음 읽어온 텍스트를 UI에 전달할 수 있습니다.

```dart
Block.markdown(content)
```

파일 읽기 작업은 비동기로 동작하므로 동기적으로 실행되는 `Page.builder` 내부에서 직접 수행해서는 안 됩니다.

[소스 코드 보기 | Markdown 메커니즘](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/block.dart#L221-L327)

## 13. 애니메이션 컴포넌트

Tutisella!는 상태가 변경될 때 컴포넌트의 시각적 속성 사이에 전환 효과를 줄 수 있도록 애니메이션 Block 메서드를 제공합니다.

| Block | 제어하는 속성 |
|---|---|
| `.animatedOpacity()` | 투명도 |
| `.animatedScale()` | 크기 배율 |
| `.animatedRotation()` | 회전 |
| `.animatedSlide()` | 가로 및 세로 이동 |
| `.animatedPadding()` | 내부 여백 |
| `.animatedContainer()` | 여러 시각적 속성 |
| `.animatedPositioned()` | 위치 및 크기 |
| `.animatedAlign()` | 정렬 |
| `.animatedSwitcher()` | 콘텐츠 전환 |
| `.animatedSize()` | 콘텐츠에 따른 크기 변화 |
| `.animatedCrossFade()` | 두 컴포넌트 간의 투명도 교차 전환 |

간단한 투명도 애니메이션을 만들어 봅시다.

```dart
bool visible = true;

Block animationExample() {
  return .column(
    gap: .px(12),
    contents: [
      .animatedOpacity(
        opacity: visible ? 1.0 : 0.0,
        content: .h2('Merhaba Dünya!'),
      ),
      .button(
        text: 'Görünürlüğü değiştir',
        onClick: (_) {
          visible = !visible;
          setState();
        },
      ),
    ],
  );
}
```

`visible` 변수가 업데이트되면 `setState()`가 UI를 다시 평가합니다. 투명도 값이 변경된 컴포넌트는 정의된 전환 속성에 따라 애니메이션을 재생합니다.

애니메이션의 지속 시간과 전환 동작은 `Motion` 클래스를 통해 구성할 수 있습니다.

- [AnimatedBlocks 소스 코드](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/animated_blocks.dart)
- [Motion 소스 코드](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/motion.dart)

## 14. 게임 서피스

Tutisella!는 2D 게임과 실시간 드로잉을 구현할 수 있도록 전용 게임 서피스를 제공합니다.

```dart
Block.gameSurface(
  id: 'game',
  width: 800,
  height: 600,
)
```

이 컴포넌트는 게임 엔진이 인식할 수 있는 특수 속성을 가진 HTML Canvas 요소를 생성합니다.

게임 루프는 `startGame()` 함수로 시작합니다.

```dart
startGame(
  'game',
  update: (game, delta) {
    // 게임 상태를 업데이트합니다.
  },
  draw: (game) {
    game.canvas.clear('#171717');

    game.canvas.circle(
      400,
      300,
      40,
      color: '#40E0D0',
    );
  },
);
```

`update` 함수는 게임 로직을, `draw` 함수는 그리기 작업을 담당합니다. 이 함수는 게임 서피스가 생성된 후, 예를 들어 `pageStarted` 내부에서 호출할 수 있습니다.

[소스 코드 보기 | GameSurface](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_surface.dart)

## 15. Block은 어떻게 HTML로 변환될까요?

Tutisella!의 UI 생성 메커니즘 중심에는 `toHTML()` 메서드가 있습니다.

```dart
final block = Block.p(
  'Dart & HTML',
  id: 'example',
);

print(block.toHTML());
```

생성되는 출력은 다음과 같습니다.

```html
<p id="example" data-tutisella-id="0">Dart &amp; HTML</p>
```

여기에는 주목해야 할 몇 가지 중요한 처리 과정이 있습니다.

### ID 생성

컴포넌트에 ID가 지정되지 않으면 Tutisella!는 트리 내에서의 위치를 기반으로 자동 ID를 생성합니다.

```dart
Block.column(
  contents: [
    .h1('Başlık'),
    .p('Açıklama'),
    .button(text: 'Kaydet'),
  ],
)
```

이 구조가 첫 번째 최상위 컴포넌트라고 가정하면 자동 ID는 다음과 같이 생성됩니다.

```text
tutisella-auto-0
├── tutisella-auto-0-0
├── tutisella-auto-0-1
└── tutisella-auto-0-2
```

`data-tutisella-id` 속성은 트리 내 컴포넌트의 위치를 나타냅니다. 프레임워크는 이벤트 리스너를 해당 HTML 요소에 연결할 때 이 정보를 활용합니다.

자동 ID는 컴포넌트의 순서가 바뀌면 함께 변경될 수 있습니다. `State`로 관리할 컴포넌트에는 직접 고유하고 고정된 ID를 지정해야 합니다.

### 텍스트 처리

HTML에서 특별한 의미를 가지는 문자가 텍스트 내용에 사용되면 적절한 HTML 문자 엔티티로 변환됩니다.

예제:

```dart
Block.p('<strong>Merhaba</strong>')
```

이 코드는 사용자에게 HTML 태그를 그대로 텍스트로 표시합니다. 굵은 텍스트를 만들려면 해당하는 컴포넌트를 사용해야 합니다.

```dart
Block.strong('Merhaba')
```

또한 Tutisella!는 줄 바꿈, 탭 또는 연속된 공백이 포함된 텍스트에 대해 필요한 경우 `white-space: pre-wrap` 스타일을 자동으로 추가합니다.

### 하위 컴포넌트 생성

Block 내부에 다른 Block 객체가 포함되어 있으면 각 객체의 `toHTML()` 메서드가 호출됩니다.

소스 코드에서는 이 과정이 다음과 같이 구현되어 있습니다.

```dart
String content = "";

for (int i = 0; i < (contents?.length ?? 0); i++) {
  content += contents![i].toHTML(path: "$path-$i");
}
```

이 과정은 모든 하위 컴포넌트가 생성될 때까지 계속됩니다.

`img`, `input`, `br`, `source`와 같이 콘텐츠를 허용하지 않는 HTML 요소에 텍스트나 하위 컴포넌트가 전달되면 프레임워크는 경고를 출력하고 해당 콘텐츠를 건너뜁니다.

[소스 코드 보기 | Block.toHTML()](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/block.dart#L66-L185)

## 16. Block 객체 복제와 변환

Block 클래스는 기존 컴포넌트로부터 새 컴포넌트를 만들거나 컴포넌트 데이터를 다른 형식으로 표현하기 위한 다양한 메서드를 제공합니다.

### copyWith()

기존 Block 객체의 특정 속성만 변경하여 새로운 Block을 생성합니다.

```dart
final original = Block.p(
  'Birinci metin',
  decoration: Decoration(
    color: Colors.white,
    fontSize: .px(16),
  ),
);

final modified = original.copyWith(
  text: 'İkinci metin',
);
```

`original` 객체의 텍스트는 변경되지 않습니다. `modified` 객체는 기존 스타일 속성을 그대로 유지한 채 새로운 텍스트를 사용합니다.

### toMap()

Block 객체의 지원되는 속성들을 `Map<String, dynamic>` 구조로 변환합니다.

```dart
final block = Block.h1(
  'Merhaba',
  id: 'title',
);

final map = block.toMap();
```

반환되는 데이터:

```json
{
  "tag": "h1",
  "id": "title",
  "text": "Merhaba"
}
```

### toJson()

`toMap()`이 생성한 데이터를 JSON 형식의 String으로 변환합니다.

```dart
final json = block.toJson();
```

이벤트 함수처럼 실행 가능한 Dart 코드는 이 변환에 포함되지 않습니다. 따라서 JSON 출력은 컴포넌트의 모든 실행 동작을 저장하지는 않습니다.

## 17. Block과 상태 관리의 관계

Block을 생성한다는 것은 UI가 어떻게 보여야 하는지를 정의하는 것입니다. 브라우저에 실제로 표시되는 요소는 이 정의를 바탕으로 생성된 DOM 요소입니다.

Tutisella!는 이 두 구조 사이의 관계를 반응형 상태 관리를 통해 유지합니다.

예를 들어 재사용 가능한 도서 카드를 만들어 봅시다.

```dart
Block bookCard(
  String id,
  String title,
  String author,
) {
  return Block(
    tag: 'article',
    id: 'book-$id',
    decoration: Decoration(
      padding: .px(16),
    ),
    contents: [
      .h2(title),
      .p(
        'Yazar henüz gösterilmedi.',
        id: 'author-$id',
      ),
      .button(
        text: 'Yazarı göster',
        onClick: (_) {
          State('author-$id').setText(author);
        },
      ),
    ],
  );
}
```

이 컴포넌트를 페이지 내에서 사용해 봅시다.

```dart
Page(
  path: '/',
  builder: (_) => [
    .h1('Kitaplığım'),

    bookCard(
      '42',
      'Çalıkuşu',
      'Reşat Nuri Güntekin',
    ),

    bookCard(
      '57',
      'İnce Memed',
      'Yaşar Kemal',
    ),
  ],
)
```

각 도서 카드는 동일한 함수로 생성되지만 서로 다른 ID를 가집니다. 사용자가 첫 번째 카드의 버튼을 클릭하면 `author-42` ID를 가진 컴포넌트의 텍스트만 업데이트됩니다.

전체 동작 흐름은 다음과 같습니다.

```text
Block 정의
       │
       ▼
HTML 생성
       │
       ▼
브라우저 DOM 트리
       │
       ▼
이벤트 리스너 연결
       │
       ▼
사용자 상호작용
       │
       ├── setState()
       │     └── 페이지 트리 재평가
       │
       └── State(id)
             └── 해당 컴포넌트 업데이트
                      │
                      ▼
                 DOM 업데이트
```

`setState()`가 호출되면 페이지의 Block 트리가 다시 평가되고 현재 DOM과 비교됩니다. 반면 `State(id)`를 통해 수행되는 변경에서는 해당 컴포넌트와 필요한 경우 그 하위 컴포넌트만 처리됩니다.

이러한 차이는 특히 많은 수의 컴포넌트를 포함하는 페이지에서 어떤 상태 관리 방식을 사용할지 결정할 때 중요합니다.

관련 메커니즘의 소스 코드는 아래 파일에서 확인할 수 있습니다.

- [반응형 UI 및 DOM 업데이트 시스템](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart)
- [Block에서 수행되는 상태 연산](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/state_operations.dart)
- [입력 필드의 상태 관리](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/input_state.dart)
