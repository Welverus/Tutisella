# 스타일 및 Decoration

페이지나 블록은 무엇을 보여주는지뿐만 아니라 화면에서 어떻게 보이는지도 중요합니다. 모든 요소에 원시 CSS 문자열을 직접 작성하면 오타가 발생하기 쉽고 타입 검사도 활용할 수 없습니다.

Tutisella!는 이를 위해 타입이 지정되고 예측 가능한 `Decoration` 클래스를 제공합니다. 너비부터 그림자, 색상, 스크롤바까지 모든 CSS 속성을 Dart 내부에서 자동 완성 지원과 함께 직접 작성할 수 있습니다.

## 1. Decoration 적용 방법

`Decoration`은 `Page` 클래스와 모든 `Block` 컴포넌트에서 사용할 수 있습니다.

```dart
Block.column(
  decoration: Decoration(
    width: .px(360),
    padding: .px(20),
    backgroundColor: Color(0x171717),
    border: .of(width: 1, color: Color(0x262626)),
    borderRadius: .px(12),
  ),
  contents: [
    .h2('Öne Çıkan Kart'),
    .p('Tüm stil özellikleri tipli olarak tanımlanır.'),
  ],
)
```

> 점 축약 표기(`.px`, `.of`, `.center`)를 사용하면 Dart가 매개변수를 통해 기대되는 CSS 타입을 자동으로 추론합니다.

### 주요 스타일 메서드

| 메서드 | 반환 타입 | 설명 |
|---|---|---|
| `copyWith(...)` | `Decoration` | 지정한 필드를 변경하여 새 복사본을 생성합니다. |
| `merge(other)` | `Decoration` | 충돌하는 원시 규칙을 업데이트하면서 두 `Decoration` 객체를 병합합니다. |
| `toMap()` | `Map<String, String>` | 생성된 CSS 속성을 키-값 맵으로 반환합니다. |
| `toCss()` | `String` | 인라인 `style` 속성용으로 결합된 CSS 문자열을 생성합니다. |

## 2. 크기 및 여백 단위

너비, 높이, 여백, 글꼴 크기 같은 필드는 모두 각자의 타입이 지정된 값 클래스를 가지며 공통 크기 생성자를 제공합니다.

```dart
Decoration(
  width: .percent(100),
  maxWidth: .px(960),
  minHeight: .vh(60),
  padding: .symmetric(vertical: 16, horizontal: 24),
  margin: .only(top: 12, bottom: 24),
  gap: .rem(1.5),
)
```

### 지원되는 주요 단위

| 생성자 | CSS 대응 값 | 사용 영역 |
|---|---|---|
| `.px(16)` | `16px` | 고정 픽셀 크기 |
| `.pxResponsive(...)` | `16px` | 기기에 맞게 조정되는 픽셀 크기 |
| `.percent(50)` | `50%` | 컨테이너 대비 백분율 |
| `.vw(80)` / `.vh(100)` | `80vw` / `100vh` | 뷰포트 너비 및 높이 |
| `.dvw(100)` / `.dvh(100)` | `100dvw` / `100dvh` | 동적 모바일 뷰포트 단위 |
| `.em(1.2)` / `.rem(1)` | `1.2em` / `1rem` | 글꼴 크기에 비례하는 단위 |
| `.ch(60)` / `.pt(12)` | `60ch` / `12pt` | 문자 너비 및 포인트 단위 |

`Margin`과 `Padding` 같은 네 방향 필드에서는 `.symmetric(vertical: ..., horizontal: ...)`와 `.only(top: ..., right: ..., bottom: ..., left: ...)` 축약형도 제공됩니다.

## 3. 색상 (Color 및 Colors)

`Color` 클래스는 배경, 텍스트, 테두리, 그림자, 선 등 색상을 받는 모든 속성과 바로 호환됩니다.

```dart
Decoration(
  color: Colors.turquoise,
  backgroundColor: Color(0x0A0A0A),
  borderColor: Color.rgba(255, 255, 255, 0.12),
)
```

### Color 생성 방법

| 사용법 | 설명 |
|---|---|
| `Color(0x0A0A0A)` | 24비트 정수 16진수 값으로 색상을 생성합니다. |
| `Color.fromHex('#00D2D3')` | 문자열 형태의 16진수 코드(3, 4, 6 또는 8자리)를 파싱합니다. |
| `Color.rgb(0, 210, 211)` | 빨강, 초록, 파랑 채널(0에서 255 사이)로 생성합니다. |
| `Color.rgba(0, 210, 211, 0.5)` | 투명도(`0.0`에서 `1.0`)를 추가하여 색상을 생성합니다. |
| `Color.fromARGB(255, 0, 210, 211)` | 알파 채널이 포함된 기존 0-255 정수 형식을 사용합니다. |
| `Color.hsl(180, 100, 41)` | 색상, 채도, 명도 값으로 생성합니다. |
| `Colors.turquoise` | 표준 명명된 CSS 색상 상수에서 선택합니다. |

> 잘못된 16진수 코드나 범위를 벗어난 채널 값이 전달되면 Tutisella!는 오류를 던지는 대신 경고 로그를 남기고 안전하게 `Colors.transparent`를 반환합니다.

## 4. 그라데이션 (Gradient)

배경이나 텍스트 위에 다중 색상 전환 효과를 만들려면 `gradient` 매개변수를 사용합니다.

```dart
Decoration(
  gradient: Gradient.linear(
    [Colors.turquoise, Color(0x3B82F6)],
    angle: 135,
  ),
)
```

| 생성자 | 설명 |
|---|---|
| `Gradient.linear(colors, {angle = 180})` | 지정된 각도로 선형 색상 전환을 생성합니다. |
| `Gradient.radial(colors)` | 중심에서 바깥으로 원형 색상 전환을 생성합니다. |
| `Gradient.conic(colors, {angle = 0})` | 시계 방향의 각도 원뿔형 전환을 생성합니다. |

`Gradient`는 최소 두 개의 색상을 필요로 합니다. 색상이 하나만 전달되거나 목록이 비어 있으면 경고를 표시하고 그라데이션을 비활성화합니다. 이미지(`img`) 위에 적용할 때는 필터 레이어로 동작하며 `imageOpacity`로 강도를 조절할 수 있습니다.

## 5. 테두리, 그림자, 블러 및 모션

카드, 모달 창, 인터랙티브 버튼에 자주 쓰이는 복합 속성들도 타입이 지정되어 있습니다.

```dart
Decoration(
  border: .of(width: 2, style: .solid, color: Colors.turquoise),
  borderRadius: .px(16),
  boxShadow: .combine([
    .offset(x: 0, y: 12, blur: 28, color: Color.rgba(0, 0, 0, 0.35)),
  ]),
  backdropFilter: .blur(12),
  transform: .rotate(-2),
  transition: .seconds(0.25),
)
```

| 속성 | 자주 쓰는 도우미 | 설명 |
|---|---|---|
| `border` | `Border.of(width:, style:, color:)` | 한 줄로 두께, 선 스타일, 색상을 지정합니다. |
| `boxShadow` | `BoxShadow.offset(...)` / `.combine([...])` | 단일 또는 다중 박스 그림자를 정의합니다. |
| `backdropFilter` | `BackdropFilter.blur(10)` | 배경을 흐리게 하거나 밝기를 조절합니다. |
| `transform` | `Transform.rotate`, `.translateX`, `.translateY` | 요소를 회전하거나 이동합니다. |
| `transition` | `Transition.seconds(0.2)` / `.easeInOut` | 상태 변경 시 부드러운 전환 효과를 제공합니다. |

## 6. 커스텀 스크롤바 (ScrollBar)

페이지나 스크롤 가능한 블록의 스크롤바를 `scrollBar`로 숨기거나 테마에 맞게 색상을 조정할 수 있습니다.

```dart
Decoration(
  overflowY: .scroll,
  scrollBar: ScrollBar(
    visible: true,
    width: .px(8),
    color: Color(0x404040),
    hoverColor: Colors.turquoise,
    backgroundColor: Color(0x121212),
    borderRadius: .px(8),
  ),
)
```

스크롤바를 완전히 숨기려면 `ScrollBar(visible: false)`만 지정하면 됩니다.

## 7. 원시 CSS 규칙 (raw)

아직 전용 생성자로 작성하고 싶지 않거나 브라우저별 새 CSS 규칙을 추가해야 하는 경우에는 `raw` 맵을 사용할 수 있습니다.

```dart
Decoration(
  padding: .px(16),
  raw: {
    'aspect-ratio': '16 / 9',
    'scroll-snap-align': 'start',
  },
)
```

`raw` 안에 작성한 규칙은 최종 인라인 스타일에 추가됩니다. 다만 자주 사용하는 스타일은 가능한 한 타입이 지정된 매개변수로 작성해야 오류를 조기에 발견할 수 있습니다.

## 8. 자주 하는 실수

**숫자 크기 값을 직접 입력했는데 허용되지 않습니다.**
`width: 100` 대신 `width: .px(100)` 또는 `width: .percent(100)`처럼 단위를 명시하는 생성자를 사용해야 합니다.

**`margin`에는 음수를 넣었는데 `padding`에서는 허용되지 않습니다.**
CSS 표준에 따라 `margin`은 음수 값을 가질 수 있지만 `padding`, `width`, `height` 같은 필드는 최솟값이 `0`으로 제한됩니다. 음수를 전달하면 Tutisella!가 경고를 표시하고 `0`을 사용합니다.

**그라데이션이나 그림자가 보이지 않습니다.**
`Gradient`에는 최소 2개의 색상을 지정했는지, `BoxShadow`에는 흐림(`blur`) 또는 위치(`x`, `y`) 값이 `0` 이외의 의미 있는 값을 가지는지 확인하세요.

**`copyWith`로 `raw` 필드를 추가했는데 기존 규칙이 사라졌습니다.**
`copyWith`는 전달된 새 `raw` 맵으로 기존 맵을 대체합니다. 두 `Decoration` 객체의 원시 규칙을 잃지 않고 병합하려면 `merge()` 메서드를 사용하세요.

## 요약

| 필요한 작업 | 사용 방법 |
|---|---|
| 크기 및 여백 정의 | `.px()`, `.percent()`, `.vw()`, `.vh()`, `.symmetric()`, `.only()` |
| 화면에 따른 픽셀 지정 | `.pxResponsive(isDesktop:, isTablet:, isMobile:)` |
| 색상 정의 | `Color(...)`, `Color.rgba(...)`, `Colors` |
| 다중 색상 배경 추가 | `Gradient.linear`, `Gradient.radial`, `Gradient.conic` |
| 테두리 및 그림자 지정 | `Border.of(...)`, `BoxShadow.offset(...)` |
| 스크롤바 숨기기 | `ScrollBar(visible: false)` |
| 지원되지 않는 원시 CSS 작성 | `Decoration(raw: {...})` |
