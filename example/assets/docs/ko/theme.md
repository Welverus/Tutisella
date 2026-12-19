# 테마

웹 애플리케이션에서 모든 제목, 버튼, 카드마다 동일한 색상과 글꼴을 일일이 작성하는 것은 번거로울 뿐만 아니라 유지보수도 어렵게 만듭니다. 색상을 변경하고 싶을 때 수십 개의 파일을 수정해야 하기 때문입니다.

Tutisella!는 `TutisellaTheme` 클래스로 이 문제를 해결합니다. 페이지의 배경, 기본 색상, 글꼴, 다크 또는 라이트 모드, 그리고 모든 기본 블록의 공통 스타일을 한곳에서 관리할 수 있습니다.

## 1. 테마 생성 및 페이지에 적용하기

가장 기본적인 형태로 테마를 정의하고 `theme` 매개변수를 통해 페이지에 전달할 수 있습니다.

```dart
import 'package:tutisella/tutisella.dart';

final theme = TutisellaTheme(
  background: Color(0x0A0A0A),
  primary: Colors.turquoise,
  onPrimary: Color(0x171717),
  surface: Color(0x171717),
  secondSurface: Color(0x262626),
  textColor: Color(0xFAFAFA),
  secondaryTextColor: Color(0xA1A1A1),
  colorScheme: .dark,
);
```

그런 다음 원하는 페이지에서 이 테마를 사용할 수 있습니다.

```dart
Page(
  path: '/',
  theme: theme,
  builder: (_) => [
    .h1('Ana Sayfa'),
    .p('Tema renkleri otomatik uygulanır.'),
    .button(text: 'Devam Et'),
  ],
)
```

공통 파일이나 `app.dart` 내부에 테마를 정의하여 모든 페이지에 전달할 수 있습니다. 이렇게 하면 단 한 번의 색상 변경으로 애플리케이션 전체에 반영됩니다.

## 2. 색상 매개변수

`TutisellaTheme`은 애플리케이션의 색상 구성을 이루는 여덟 가지 기본 색상 매개변수를 제공합니다.

| 매개변수 | 타입 | 설명 |
|---|---|---|
| `background` | `Color?` | 페이지 배경색. |
| `primary` | `Color?` | 기본 강조 색상. 버튼과 링크에 사용됩니다. |
| `onPrimary` | `Color?` | 기본 강조 색상 위에 표시되는 텍스트 색상. |
| `surface` | `Color?` | 카드, 창 및 알림의 배경색. |
| `secondSurface` | `Color?` | 보조 영역, 코드 블록 및 강조된 행의 배경색. |
| `textColor` | `Color?` | 기본 텍스트 색상. |
| `secondaryTextColor` | `Color?` | 보조 텍스트 및 플레이스홀더 색상. |
| `borderColor` | `Color?` | 테두리 및 구분선 색상. |

이 값들은 페이지에 CSS 변수로 추가됩니다. 값을 지정하지 않으면 Tutisella!는 라이트 모드와 다크 모드 모두에 어울리는 기본값을 사용합니다.

| 매개변수 | 생성되는 CSS 변수 |
|---|---|
| `background` | `--tutisella-background` |
| `primary` | `--tutisella-primary` |
| `onPrimary` | `--tutisella-on-primary` |
| `surface` | `--tutisella-surface` |
| `secondSurface` | `--tutisella-second-surface` |
| `textColor` | `--tutisella-text` |
| `secondaryTextColor` | `--tutisella-secondary-text` |
| `borderColor` | `--tutisella-border` |

원한다면 커스텀 `Decoration` 내부에서 이 변수들을 직접 사용할 수도 있습니다.

## 3. 다크 모드와 라이트 모드

Tutisella!에는 라이트 및 다크 모드를 관리하는 두 가지 설정이 있습니다: `TutisellaTheme` 내부의 `colorScheme`과 `Page` 내부의 `isDarkTheme`입니다.

### ColorScheme

`colorScheme`은 브라우저와 기본 색상에 페이지가 어떤 색상 모드로 동작할지 알려줍니다.

| 값 | 설명 |
|---|---|
| `.dark` | 다크 모드를 강제합니다. 기본값으로 활성화되어 있습니다. |
| `.light` | 라이트 모드를 강제합니다. |
| `.lightDark` | 사용자의 운영체제 설정에 따라 변경됩니다. |
| `.normal` | 브라우저의 기본 동작을 사용합니다. |
| `.onlyLight` | 라이트 모드만 적용합니다. |
| `.onlyDark` | 다크 모드만 적용합니다. |

### isDarkTheme

`Page` 클래스의 `isDarkTheme` 매개변수는 기본적으로 `true`입니다. 페이지가 다크 모드로 표시되면 HTML 문서의 `head` 섹션에 브라우저 및 다크 모드 확장 프로그램을 위한 관련 메타데이터가 추가됩니다.

라이트 테마를 구성하는 경우 `colorScheme`과 `isDarkTheme` 설정을 모두 함께 업데이트해야 합니다.

```dart
final lightTheme = TutisellaTheme(
  background: Color(0xFFFFFF),
  primary: Color(0x111111),
  onPrimary: Color(0xFFFFFF),
  surface: Color(0xF5F5F5),
  textColor: Color(0x111111),
  secondaryTextColor: Color(0x666666),
  borderColor: Color(0xE5E5E5),
  colorScheme: .light,
);

Page(
  path: '/',
  isDarkTheme: false,
  theme: lightTheme,
  builder: (_) => [
    .h1('Açık Tema'),
    .p('Sayfa açık renk düzeninde görünür.'),
  ],
)
```

사용자의 시스템 설정에 맞추려면 `colorScheme: .lightDark`를 지정하여 색상을 직접 지정하지 않고도 Tutisella!의 기본 라이트/다크 색상 전환 기능을 활용할 수 있습니다.

## 4. 글꼴

Tutisella!는 기본적으로 `Geist Sans`, `Geist Mono`, `Poppins` 글꼴을 내장하여 제공합니다. 이를 위해 외부 주소가 필요하지 않습니다.

페이지의 전체 글꼴을 변경하려면 `fontFamily` 매개변수를 사용할 수 있습니다.

```dart
final theme = TutisellaTheme(
  fontFamily: .sansSerif,
);
```

커스텀 글꼴 이름을 지정하려면 `FontFamily.named`를 사용할 수 있습니다. 여러 글꼴을 폴백(fallback)과 함께 정의하려면 `FontFamily.fallbacks`가 있습니다.

```dart
final theme = TutisellaTheme(
  fontFamily: .fallbacks([
    .named('Ubuntu Mono'),
    .monospace,
  ]),
);
```

시스템에 설치되지 않은 글꼴을 사용하려면 `imports`를 통해 페이지에 로드하는 것을 잊지 마세요.

```dart
Page(
  path: '/',
  imports: [
    Import.googleFont('Ubuntu Mono', weights: [400, 700]),
  ],
  theme: TutisellaTheme(
    fontFamily: .fallbacks([
      .named('Ubuntu Mono'),
      .monospace,
    ]),
  ),
  builder: (_) => [
    .h1('Özel Yazı Tipi'),
  ],
)
```

로컬 글꼴 파일을 로드하려면 `Import.localFont('FontAdı', 'fonts/font.woff2')`를 사용할 수 있습니다.

### 기본 제공 FontFamily 값

| 값 | 설명 |
|---|---|
| `FontFamily.systemUi` | 운영체제 글꼴 |
| `FontFamily.sansSerif` | 일반 고딕(산세리프) 글꼴 |
| `FontFamily.serif` | 명조(세리프) 글꼴 |
| `FontFamily.monospace` | 고정폭 글꼴 |
| `FontFamily.uiSansSerif` | UI 고딕 글꼴 |
| `FontFamily.uiSerif` | UI 명조 글꼴 |
| `FontFamily.uiMonospace` | UI 고정폭 글꼴 |
| `FontFamily.uiRounded` | 둥근 UI 글꼴 |

## 5. 블록 일괄 스타일링

색상을 넘어 모든 제목, 모든 버튼 또는 모든 입력 필드의 모양을 `TutisellaTheme`을 통해 개별적으로 커스터마이징할 수 있습니다.

```dart
final theme = TutisellaTheme(
  primary: Colors.turquoise,
  onPrimary: Color(0x0A0A0A),
  h1: Decoration(
    fontSize: .px(40),
    letterSpacing: .px(-1),
  ),
  button: Decoration(
    borderRadius: .px(10),
    padding: .symmetric(vertical: 10, horizontal: 20),
  ),
  input: Decoration(
    borderRadius: .px(8),
  ),
);
```

여기에 지정한 스타일은 낮은 우선순위의 선택자로 적용됩니다. 즉, 특정 블록에 자체 `decoration` 매개변수를 전달하면 블록 자체의 스타일이 항상 테마 스타일을 덮어씁니다.

### 커스터마이징 가능한 속성

| 카테고리 | 매개변수 |
|---|---|
| 일반 | `body`, `text` |
| 텍스트 | `h1`, `h2`, `h3`, `h4`, `h5`, `h6`, `paragraph` |
| 미디어 | `image`, `video`, `audio` |
| 폼 및 상호작용 | `button`, `input`, `checkbox`, `radio`, `range`, `select`, `textarea`, `form`, `label` |
| 테이블 | `table`, `tableHeader`, `tableRow`, `tableCell` |
| 내비게이션 및 목록 | `link`, `navigation`, `list`, `listItem` |
| 창 및 카드 | `dialog`, `modal`, `toast`, `popup`, `card` |

### 커스텀 CSS 규칙 (cssRules)

기본 제공 속성이 충분하지 않은 경우 클래스 이름이나 선택자에 대해 `cssRules` 맵을 사용할 수 있습니다.

```dart
final theme = TutisellaTheme(
  cssRules: {
    '.ozel-kart': Decoration(
      backgroundColor: Color(0x1E1E1E),
      padding: .px(16),
      borderRadius: .px(12),
    ),
    '.ozel-kart:hover': Decoration(
      borderColor: Colors.turquoise,
    ),
  },
);
```

### 기본 스타일 끄기 (useDefaults)

Tutisella!는 기본적으로 `button`, `input`, `h1`, `p` 및 창 클래스를 위한 모던한 기본 스타일 패키지와 기본 글꼴을 로드합니다. 처음부터 완전히 자체적인 CSS 구조를 구축하려면 `useDefaults: false`를 전달할 수 있습니다.

```dart
final rawTheme = TutisellaTheme(
  useDefaults: false,
);
```

`useDefaults: false`로 설정하면 기본 글꼴과 기본 제공 컴포넌트 스타일이 페이지에 추가되지 않습니다. 사용자가 정의한 색상 변수, 컴포넌트 스타일 및 `cssRules`만 생성됩니다.

## 6. 선택기 테마 및 텍스트

날짜, 시간, 색상 또는 값 선택기를 사용하는 경우 해당 선택기의 모양과 언어 설정도 테마에 연결할 수 있습니다.

```dart
final theme = TutisellaTheme(
  pickerTheme: PickerTheme(
    primaryColor: Colors.turquoise,
    borderRadius: 12,
  ),
  pickerTexts: PickerTexts(
    cancel: 'Vazgeç',
    confirm: 'Seç',
  ),
  pickerSettings: PickerSettings(
    language: 'tr',
    mondayFirst: true,
    use24HourFormat: true,
  ),
);
```

| 매개변수 | 타입 | 설명 |
|---|---|---|
| `pickerTheme` | `PickerTheme` | 선택기의 색상, 글꼴 및 모서리 둥글기를 결정합니다. |
| `pickerTexts` | `PickerTexts` | 취소, 확인, 월 및 요일 이름과 같은 텍스트를 커스터마이징합니다. |
| `pickerSettings` | `PickerSettings` | 언어, 24시간 형식, 주의 시작 요일 및 날짜 순서를 설정합니다. |

## 7. 자주 발생하는 실수

**라이트 테마를 적용했는데 폼 입력란이나 스크롤바가 어둡게 남아 있습니다.**
`Page`의 `isDarkTheme: false`와 `TutisellaTheme`의 `colorScheme: .light` 설정을 모두 지정했는지 확인하세요.

**커스텀 글꼴이 로드되지 않습니다.**
`FontFamily.named`는 브라우저에 어떤 글꼴을 찾을지만 알려줍니다. 내장 글꼴이 아닌 경우 `Import.googleFont(...)` 또는 `Import.localFont(...)`를 사용하여 페이지에 추가하는 것을 잊지 마세요.

**테마 버튼 색상을 변경했는데 버튼이 바뀌지 않습니다.**
버튼 자체의 `decoration` 매개변수에 `backgroundColor`를 정의했다면 해당 색상이 테마의 스타일을 덮어씁니다. 공통 스타일이 적용되도록 블록의 커스텀 배경색을 제거하세요.

**모든 페이지마다 테마를 반복해서 작성해야 합니다.**
하나의 `TutisellaTheme` 객체 또는 getter를 정의하고 모든 페이지의 `theme` 매개변수에 동일한 객체를 전달하세요.

## 요약

| 요구 사항 | 사용 방법 |
|---|---|
| 애플리케이션 색상 지정 | `background`, `primary`, `surface`, `textColor` |
| 다크 또는 라이트 모드 선택 | `colorScheme` 및 `Page.isDarkTheme` |
| 글꼴 변경 | `fontFamily` 및 필요시 `Page.imports` |
| 모든 제목 또는 버튼 스타일링 | `h1`, `button`, `input` 등의 `Decoration` 속성 |
| 커스텀 선택자 규칙 작성 | `cssRules` |
| 내장 스타일 비활성화 | `useDefaults: false` |
| 선택기를 테마에 맞추기 | `pickerTheme`, `pickerTexts`, `pickerSettings` |
