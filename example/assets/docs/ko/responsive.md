# 반응형 디자인

웹 애플리케이션을 넓은 컴퓨터 화면만을 기준으로 설계하면, 스마트폰이나 태블릿 사용자는 넘치는 텍스트와 깨진 메뉴를 마주하게 됩니다.

Tutisella!는 별도의 CSS 미디어 쿼리를 작성하지 않고도 기기 크기를 관리할 수 있도록 `pxResponsive` 단위와 반응형 `Page.info` 구조를 함께 제공합니다.

## 1. 화면 중단점은 어떻게 결정되나요?

Tutisella!는 브라우저 너비(`window.innerWidth`)를 확인하여 기기 유형을 세 그룹으로 나눕니다.

| 속성 | 조건 (브라우저) | 서버 기본값 |
|---|---|---|
| `Page.info.isMobile` | `width < 768` | `false` |
| `Page.info.isTablet` | `width >= 768` 및 `width < 1024` | `false` |
| `Page.info.isDesktop` | `width >= 1024` | `true` |

이와 함께 화면 방향 및 터치 지원 정보도 읽을 수 있습니다.

```dart
final info = Page.info;
if (info.isPortrait) {
  print('세로 화면: ${info.width}x${info.height}');
}
```

## 2. pxResponsive로 한 줄에 반응형 크기 지정하기

`Margin`, `Padding`, `Width`, `Height`, `FontSize`, `Gap`과 같은 모든 픽셀 기반 CSS 클래스는 `.pxResponsive(...)` 생성자를 지원합니다.

```dart
Block.column(
  decoration: Decoration(
    width: .pxResponsive(
      isDesktop: 960,
      isTablet: 680,
      isMobile: 340,
    ),
    padding: .pxResponsive(
      isDesktop: 32,
      isMobile: 16,
    ),
    gap: .pxResponsive(
      isDesktop: 24,
      isTablet: 16,
      isMobile: 12,
    ),
  ),
  contents: [
    .h1(
      '반응형 제목',
      decoration: Decoration(
        fontSize: .pxResponsive(isDesktop: 48, isTablet: 36, isMobile: 26),
      ),
    ),
    .p('화면 크기가 변경되면 치수가 자동으로 업데이트됩니다.'),
  ],
)
```

### 값 상속 순서

세 가지 매개변수를 모두 전달할 필요는 없습니다. 특정 기기에 대한 값이 주어지지 않으면 Tutisella!는 정해진 우선순위에 따라 다른 값을 사용하며, 아무것도 주어지지 않으면 `0`을 반환합니다.

| 활성 기기 | 탐색 순서 |
|---|---|
| 모바일 (`isMobile`) | `isMobile` -> `isTablet` -> `isDesktop` -> `0` |
| 태블릿 (`isTablet`) | `isTablet` -> `isMobile` -> `isDesktop` -> `0` |
| 데스크톱 (`isDesktop`) | `isDesktop` -> `isTablet` -> `isMobile` -> `0` |

예를 들어 `isDesktop: 32`와 `isMobile: 16`만 전달하면, 태블릿에서는 먼저 `isTablet`을 찾고 비어 있으므로 `isMobile` 값(`16`)을 가져옵니다. `isMobile: 12`만 전달하면 모든 기기에서 `12`가 사용됩니다.

## 3. Page.info로 레이아웃 변경하기

크기뿐만 아니라 화면 너비에 따라 컴포넌트 구조 자체를 직접 변경할 수 있습니다. 데스크톱에서 나란히(`row`) 배치된 카드를 모바일에서 위아래(`column`)로 쌓는 것이 가장 흔한 예입니다.

```dart
Page(
  path: '/',
  builder: (data) {
    final info = Page.info;
    final items = [
      _kart('빠른 설정'),
      _kart('단일 언어 Dart'),
      _kart('자동 SEO'),
    ];
    if (info.isMobile) {
      return [
        .column(gap: .px(12), contents: items),
      ];
    }
    return [
      .row(mainAlignment: .center, gap: .px(20), contents: items),
    ];
  },
)
```

> `builder` 내부에서 `Page.info`를 읽는 순간 Tutisella!는 이 의존성을 기록합니다. 브라우저 창 크기가 조정될 때(`resize` 또는 `orientationchange`) 페이지가 자동으로 다시 그려집니다.

## 4. 사용 가능한 모든 Page.info 속성

| 속성 | 타입 | 설명 |
|---|---|---|
| `width` / `height` | `int` | 뷰포트의 픽셀 단위 너비와 높이입니다. |
| `screenWidth` / `screenHeight` | `int` | 물리적 기기 화면의 너비와 높이입니다. |
| `devicePixelRatio` | `double` | 화면 픽셀 밀도 비율입니다. |
| `isMobile` / `isTablet` / `isDesktop` | `bool` | 화면 너비에 따른 기기 분류입니다. |
| `isLandscape` / `isPortrait` | `bool` | 가로 또는 세로 화면 방향입니다. |
| `isTouch` | `bool` | 기기가 터치 입력을 지원하는지 여부입니다. |
| `prefersDarkMode` | `bool` | 사용자의 다크 모드 선호 여부입니다. |
| `prefersReducedMotion` | `bool` | 동작 줄이기 선호 여부입니다. |
| `isOnline` / `isVisible` / `isFocused` | `bool` | 네트워크 연결, 탭 가시성 및 포커스 상태입니다. |

## 5. 서버 및 클라이언트 동작

초기 HTML 응답이 서버에서 생성될 때는 브라우저의 실제 화면 너비를 아직 알 수 없습니다. 따라서 서버 측에서 `Page.info`는 기본값(`width: 1024`, `height: 768`, `isDesktop: true`)으로 동작합니다.

페이지가 브라우저에서 열리면 클라이언트가 실제 화면 너비를 측정합니다. 초기 렌더링과 브라우저 크기가 다르면 UI가 빠르게 업데이트됩니다.

> 서버에서 고정된 큰 픽셀 계산을 하는 대신 `.percent(90)`, `maxWidth: .px(500)` 또는 `.pxResponsive(...)` 같은 유연한 단위를 사용하면 초기 로드 시의 화면 튐 현상을 최소화할 수 있습니다.

## 6. 자주 하는 실수

**창 크기를 줄였는데 `Page.info.isMobile`이 바뀌지 않았습니다.**
`Page.info` 값을 페이지 외부의 전역 변수에 저장하지 말고 `builder` 또는 `schema` 함수 내부에서 매번 새로 읽으세요.

**서버에서 모바일 UI가 그려지지 않습니다.**
서버 요청 시점에는 화면 너비를 알 수 없으므로 초기 HTML은 항상 데스크톱 기본값으로 생성됩니다. 클라이언트가 로드되면 실제 기기 크기로 전환됩니다.

**`pxResponsive` 안에 백분율 값을 넣을 수 없습니다.**
`pxResponsive`는 픽셀 값 전용으로 설계되었습니다. 백분율이나 뷰포트 단위를 사용하려면 `.percent(...)`, `.vw(...)` 또는 `Page.info.isMobile ? .percent(90) : .px(500)` 방식을 사용하세요.

## 요약

| 필요한 작업 | 사용할 코드 |
|---|---|
| 기기별 픽셀 크기 지정 | `.pxResponsive(isDesktop:, isTablet:, isMobile:)` |
| 모바일에서 다른 블록 트리 그리기 | `if (Page.info.isMobile)` |
| 실시간 너비 가져오기 | `Page.info.width` |
| 시스템 다크 모드 확인하기 | `Page.info.prefersDarkMode` |
| 동작 민감도 설정 확인하기 | `Page.info.prefersReducedMotion` |
