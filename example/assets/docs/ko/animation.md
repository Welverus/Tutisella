# 애니메이션 클래스

사용자가 인터페이스 변화를 인지할 때, 갑자기 바뀌는 것보다 부드럽게 진행되는 편이 훨씬 자연스럽고 이해하기 쉬운 경험을 제공합니다. 열리는 메뉴, 사라지는 알림, 제자리로 미끄러져 들어오는 카드 등이 좋은 예입니다.

Tutisella!는 이러한 움직임을 위해 브라우저 자체 애니메이션 시스템을 사용합니다. 별도의 라이브러리가 필요하지 않습니다. 전체 애니메이션 시스템은 두 개의 계층으로 구성됩니다.

| 계층 | 언제 사용하나요? |
|---|---|
| 애니메이션 블록 | 값이 바뀔 때 인터페이스가 부드럽게 전환되기를 원할 때. |
| `animate()` 함수 | 블록을 프레임 단위로 직접 움직이고 싶을 때. |

두 계층 모두 `Motion` 클래스를 사용합니다. 먼저 `Motion`부터 살펴보겠습니다.

> 파티클 효과와 물리는 [게임 코딩](/docs/game) 섹션에서 다룹니다. 이 페이지는 인터페이스 애니메이션에 집중합니다.

## 1. Motion 클래스

`Motion`은 움직임이 얼마나 지속될지, 그리고 어떻게 가속하고 감속할지를 결정합니다.

```dart
const Motion(
  duration: Duration(milliseconds: 300),
  easing: 'ease-in-out',
)
```

| 매개변수 | 타입 | 설명 |
|---|---|---|
| `duration` | `Duration` | 움직임의 지속 시간. 기본값은 300밀리초입니다. |
| `easing` | `String` | 가속 곡선. 모든 CSS 이징 함수를 사용할 수 있습니다. |

### 기본 제공 모션

대부분의 경우 곡선을 직접 작성할 필요가 없습니다.

| 모션 | 지속 시간 | 설명 |
|---|---|---|
| `Motion()` | 300 ms | 시작과 끝이 부드러운 범용 전환. |
| `Motion.linear()` | 300 ms | 일정한 속도로 진행합니다. |
| `Motion.smooth()` | 300 ms | `Motion()`과 동일합니다. |
| `Motion.fast()` | 200 ms | 빠르게 시작해서 부드럽게 끝납니다. |
| `Motion.easeIn()` | 300 ms | 천천히 시작합니다. |
| `Motion.easeOut()` | 300 ms | 천천히 끝납니다. |
| `Motion.spring()` | 약 700 ms | 스프링처럼 살짝 흔들리다 멈춥니다. |
| `Motion.elastic()` | 약 700 ms | 강한 스프링 움직임입니다. |
| `Motion.bounce()` | 약 750 ms | 통통 튀면서 멈춥니다. |

기본 제공 모션의 지속 시간은 변경할 수 있습니다.

```dart
Motion.fast(duration: Duration(milliseconds: 120))
```

### 스프링, 탄성 및 바운스

이 세 가지 모션은 지속 시간 대신 속도와 강도를 받습니다.

```dart
Motion.spring(speed: 1.5, bounce: 0.5)
Motion.elastic(speed: 1)
Motion.bounce(speed: 1, strength: 0.8)
```

| 매개변수 | 범위 | 설명 |
|---|---|---|
| `speed` | 0.1에서 10 | 값이 커질수록 움직임이 짧아집니다. |
| `bounce` | 0에서 1 | 스프링이 얼마나 흔들릴지 결정합니다. |
| `strength` | 0에서 1 | 튀어 오르는 강도를 결정합니다. |

범위를 벗어난 값은 자동으로 제한됩니다.

### 직접 곡선 작성하기

CSS 곡선을 직접 지정할 수 있습니다.

```dart
Motion.custom(
  easing: 'cubic-bezier(0.2, 0, 0, 1)',
  duration: Duration(milliseconds: 400),
)
```

곡선을 Dart 함수로도 정의할 수 있습니다. `Motion.sampled`는 함수를 일정 간격으로 측정해 브라우저가 이해할 수 있는 곡선으로 변환합니다.

```dart
Motion.sampled(
  duration: Duration(milliseconds: 500),
  curve: (t) => t * t,
)
```

`t`는 움직임의 진행도입니다. 0에서 1 사이의 값을 가집니다. `samples` 매개변수는 측정 횟수를 결정합니다. 기본값은 48이며 2에서 120 사이로 유지됩니다.

## 2. 애니메이션 블록

가장 쉬운 방법입니다. 값만 바꾸면 Tutisella!가 전환을 자동으로 처리합니다.

```dart
import 'package:tutisella/tutisella.dart';

bool visible = true;

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) {
      return [
        .column(
          mainAlignment: .center,
          crossAlignment: .center,
          gap: .px(16),
          contents: [
            .animatedOpacity(
              opacity: visible ? 1 : 0,
              motion: Motion.smooth(),
              content: .h1('안녕하세요!'),
            ),
            .button(
              text: '표시 / 숨기기',
              onClick: (details) {
                visible = !visible;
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

버튼을 누르면 `visible` 값이 바뀌고 `setState()`가 인터페이스를 다시 평가합니다. 제목이 갑자기 사라지지 않고 300밀리초 동안 서서히 흐려집니다.

애니메이션 블록은 내부 콘텐츠를 `div`로 감싸고 해당 CSS 속성에 전환을 정의합니다. 따라서 블록 안에 원하는 다른 블록을 넣을 수 있습니다.

### 공통 매개변수

모든 애니메이션 블록에는 공통 매개변수가 있습니다.

| 매개변수 | 설명 |
|---|---|
| `id` | 블록의 식별자. 선택 사항입니다. |
| `content` | 움직일 콘텐츠. 필수 사항입니다. |
| `motion` | 전환의 지속 시간과 곡선. 기본값은 `Motion()`입니다. |

### 블록 목록

| 블록 | 변경하는 속성 | 전용 매개변수 |
|---|---|---|
| `animatedOpacity` | 투명도 | `opacity` (0에서 1 사이) |
| `animatedScale` | 크기 배율 | `scale`, `origin` |
| `animatedRotation` | 회전 | `turns` (전체 회전 수), `origin` |
| `animatedSlide` | 이동 | `x`, `y` (픽셀) |
| `animatedPadding` | 내부 여백 | `padding`, `top`, `right`, `bottom`, `left` |
| `animatedContainer` | 여러 CSS 속성 | `decoration`, `properties` |
| `animatedPositioned` | 위치와 크기 | `left`, `right`, `top`, `bottom`, `width`, `height` |
| `animatedAlign` | 정렬 | `x`, `y` (-1에서 1 사이), `decoration` |
| `animatedSwitcher` | 콘텐츠 교체 | `switchKey` |
| `animatedSize` | 크기 | `animateWidth` |
| `animatedCrossFade` | 두 콘텐츠 간 전환 | `showSecond`, `first`, `second` |

몇 가지 예시입니다.

```dart
.animatedScale(
  scale: hovered ? 1.2 : 1,
  motion: Motion.spring(),
  content: .p('확대하기'),
)
```

```dart
.animatedRotation(
  turns: opened ? 0.5 : 0,
  content: .span('▼'),
)
```

```dart
.animatedSlide(
  x: 0,
  y: shown ? 0 : 40,
  motion: Motion.easeOut(),
  content: .p('아래에서 올라옴'),
)
```

`turns` 값은 전체 회전 수입니다. 0.5는 반 바퀴, 즉 180도를 의미합니다.

### animatedContainer

이 블록은 `Decoration`을 받아 변경된 CSS 속성을 부드럽게 전환합니다.

```dart
.animatedContainer(
  decoration: Decoration(
    width: .px(selected ? 200 : 100),
    height: .px(100),
    backgroundColor: selected ? Colors.turquoise : Color(0x444444),
  ),
  motion: Motion.smooth(),
  content: .p('상자'),
)
```

기본적으로 너비, 높이, 색상, 테두리, 그림자, 여백, 투명도, 변형 속성이 추적됩니다. 특정 속성만 추적하려면 `properties` 매개변수를 사용하세요.

```dart
.animatedContainer(
  properties: ['background-color'],
  decoration: Decoration(
    backgroundColor: active ? Colors.turquoise : Color(0x444444),
  ),
  content: .p('색상 전환만'),
)
```

### animatedAlign

`x`와 `y` 값은 -1에서 1 사이입니다. `(-1, -1)`은 왼쪽 위, `(0, 0)`은 가운데, `(1, 1)`은 오른쪽 아래 모서리입니다.

```dart
.animatedAlign(
  x: right ? 1 : -1,
  y: 0,
  decoration: Decoration(
    width: .px(300),
    height: .px(80),
  ),
  content: .p('점'),
)
```

## 3. 콘텐츠 변경 애니메이션

일부 전환은 단일 값 변경만으로 이루어지지 않습니다. 이를 위해 세 가지 전용 블록이 제공됩니다.

### animatedSwitcher

`switchKey`가 바뀔 때 콘텐츠가 부드럽게 새로고침됩니다.

```dart
.animatedSwitcher(
  switchKey: 'sayfa-$pageIndex',
  motion: Motion.fast(),
  content: .p('페이지 $pageIndex'),
)
```

키가 그대로 유지되는 동안에는 콘텐츠가 바뀌어도 애니메이션이 재생되지 않습니다. 콘텐츠를 식별할 수 있는 값으로 키를 생성하세요.

### animatedSize

콘텐츠가 길어지거나 짧아질 때 크기가 갑자기 튀지 않고 부드럽게 맞춰집니다. 기본적으로 높이만 애니메이션됩니다.

```dart
.animatedSize(
  motion: Motion.smooth(),
  animateWidth: false,
  content: .column(
    contents: [
      .p('제목'),
      if (expanded) .p('자세한 설명이 여기에 표시됩니다.'),
    ],
  ),
)
```

### animatedCrossFade

두 콘텐츠 중 하나가 흐려지면서 다른 하나가 나타납니다. 두 콘텐츠는 같은 공간을 공유합니다.

```dart
.animatedCrossFade(
  showSecond: loggedIn,
  first: .p('로그인'),
  second: .p('환영합니다!'),
  motion: Motion.smooth(),
)
```

숨겨진 콘텐츠는 클릭할 수 없으며 스크린 리더에서도 숨겨집니다.

## 4. animate()로 프레임 단위 움직임 구현하기

애니메이션 블록은 두 상태 사이를 전환합니다. 더 복잡한 움직임에는 `animate()` 함수를 사용하세요. 예를 들어 흔들리는 상자나 화면으로 미끄러져 들어오는 카드 등이 있습니다.

`animate()`는 식별자(`id`)를 통해 블록을 찾습니다. 따라서 움직일 블록에 `id`를 지정해야 합니다.

```dart
.column(
  contents: [
    .p('흔들어 보세요', id: 'kutu'),
    .button(
      text: '흔들기',
      onClick: (details) {
        animate(
          'kutu',
          motion: Motion(duration: Duration(milliseconds: 400)),
          frames: [
            MotionFrame(styles: {'transform': 'translateX(0)'}),
            MotionFrame(styles: {'transform': 'translateX(-12px)'}),
            MotionFrame(styles: {'transform': 'translateX(12px)'}),
            MotionFrame(styles: {'transform': 'translateX(0)'}),
          ],
        );
      },
    ),
  ],
)
```

여기서는 `setState()`를 호출할 필요가 없습니다. `animate()`는 인터페이스를 다시 빌드하지 않고 브라우저에 있는 기존 요소를 직접 움직입니다.

### MotionFrame

각 프레임은 해당 시점의 CSS 값을 정의합니다.

| 매개변수 | 타입 | 설명 |
|---|---|---|
| `styles` | `Map<String, String>` | CSS 속성과 값. 필수 사항입니다. |
| `offset` | `double?` | 움직임 내에서 프레임의 위치. 0은 시작, 1은 끝입니다. |
| `easing` | `String?` | 이 프레임 다음 구간의 곡선. |

`offset`을 지정하지 않으면 프레임이 균등한 간격으로 배치됩니다. 최소 두 개의 프레임을 제공해야 합니다. 그보다 적으면 애니메이션이 시작되지 않습니다.

```dart
frames: [
  MotionFrame(offset: 0, styles: {'opacity': '0'}),
  MotionFrame(offset: 0.8, styles: {'opacity': '1'}),
  MotionFrame(offset: 1, styles: {'opacity': '1'}),
]
```

### animate() 매개변수

| 매개변수 | 기본값 | 설명 |
|---|---|---|
| `id` | 필수 | 움직일 블록의 식별자. |
| `frames` | 필수 | `MotionFrame` 목록. |
| `motion` | `Motion()` | 지속 시간과 곡선. |
| `delay` | 0 | 시작 전 대기 시간. |
| `repeat` | `1` | 반복 횟수. `0`은 무한 반복을 의미합니다. |
| `direction` | `normal` | 움직임의 방향. |
| `keepEnd` | `false` | `true`이면 움직임이 끝난 후 마지막 프레임 상태를 유지합니다. |
| `respectReducedMotion` | `true` | 사용자가 동작 줄이기를 설정한 경우 애니메이션을 건너뜁니다. |

### 방향

| 값 | 의미 |
|---|---|
| `MotionDirection.normal` | 처음부터 끝까지. |
| `MotionDirection.reverse` | 끝에서 처음까지. |
| `MotionDirection.alternate` | 정방향과 역방향을 번갈아 가며. |
| `MotionDirection.alternateReverse` | 먼저 역방향, 그다음 정방향. |

계속 숨 쉬듯 커졌다 작아지는 상자는 다음과 같이 작성합니다.

```dart
animate(
  'kutu',
  motion: Motion.smooth(duration: Duration(seconds: 1)),
  repeat: 0,
  direction: .alternate,
  frames: [
    MotionFrame(styles: {'scale': '1'}),
    MotionFrame(styles: {'scale': '1.1'}),
  ],
);
```

### 움직임이 끝난 후 마지막 프레임 유지하기

기본적으로 움직임이 끝나면 요소는 원래 상태로 돌아갑니다. 마지막 상태를 유지하려면 `keepEnd: true`를 사용하세요.

```dart
animate(
  'kart',
  keepEnd: true,
  frames: [
    MotionFrame(styles: {'opacity': '0', 'translate': '0 24px'}),
    MotionFrame(styles: {'opacity': '1', 'translate': '0 0'}),
  ],
);
```

### 같은 블록에 새 애니메이션 적용

한 블록에 새로운 `animate()` 호출이 이루어지면 해당 블록의 이전 애니메이션은 취소됩니다. 동시에 두 애니메이션이 충돌하지 않습니다.

## 5. MotionPlayer로 제어하기

`animate()`는 `MotionPlayer`를 반환합니다. 이를 저장해 두고 애니메이션을 제어할 수 있습니다. 이 함수는 `Future`를 반환하므로 `await`로 기다립니다.

```dart
MotionPlayer? oyuncu;

.button(
  text: '시작',
  onClick: (details) async {
    oyuncu = await animate('kutu', frames: kareler, repeat: 0);
  },
),
.button(
  text: '일시정지',
  onClick: (details) => oyuncu?.pause(),
),
```

| 멤버 | 설명 |
|---|---|
| `finished` | 애니메이션이 끝나면 완료되는 `Future<bool>`. 정상 종료 시 `true`, 취소 시 `false`를 반환합니다. |
| `isPlaying` | 애니메이션이 현재 재생 중인지 여부. |
| `pause()` | 일시정지합니다. |
| `resume()` | 멈춘 지점부터 다시 재생합니다. |
| `reverse()` | 방향을 반대로 바꿉니다. |
| `cancel()` | 취소합니다. 요소가 원래 상태로 돌아갑니다. |
| `finish()` | 즉시 마지막 프레임으로 건너뜁니다. |
| `seek(시간)` | 지정한 시점으로 이동합니다. |
| `setSpeed(속도)` | 재생 속도를 변경합니다. 1이 기본 속도, 2가 두 배 속도입니다. |

애니메이션이 끝난 후 어떤 작업을 하려면 `finished` 값을 기다리기만 하면 됩니다.

```dart
final oyuncu = await animate('kutu', frames: kareler);
final bitti = await oyuncu?.finished ?? false;
if (bitti) {
  print('애니메이션이 완료되었습니다.');
}
```

### 단일 블록 멈추기

```dart
stopAnimation('kutu');
stopAllAnimations();
```

`stopAnimation`은 지정한 블록의 애니메이션을, `stopAllAnimations`는 페이지의 모든 애니메이션을 취소합니다.

## 6. MotionPath로 곡선 경로 이동하기

`MotionPath.quadratic`은 시작점과 끝점 사이의 굽은 경로를 위한 프레임을 미리 생성합니다. 제어점은 곡선이 어느 방향으로 휘어질지를 결정합니다.

```dart
animate(
  'top',
  motion: Motion.easeOut(duration: Duration(milliseconds: 800)),
  frames: MotionPath.quadratic(
    startX: 0,
    startY: 0,
    controlX: 120,
    controlY: -160,
    endX: 240,
    endY: 0,
  ),
);
```

좌표는 픽셀 단위이며 블록의 현재 위치를 기준으로 계산됩니다. `samples`로 곡선의 프레임 수를 정할 수 있습니다. 기본값은 32이며 2에서 120 사이로 유지됩니다.

## 7. MotionTimeline으로 순차 및 동시 움직임 제어하기

여러 애니메이션을 순서대로 실행하려면 `MotionTimeline`을 사용합니다. 각 단계는 하나의 애니메이션을 시작하는 함수입니다.

### 순차 실행

```dart
final zaman = MotionTimeline([
  () => animate('a', frames: [
    MotionFrame(styles: {'opacity': '0'}),
    MotionFrame(styles: {'opacity': '1'}),
  ]),
  () => animate('b', frames: [
    MotionFrame(styles: {'opacity': '0'}),
    MotionFrame(styles: {'opacity': '1'}),
  ]),
]);
await zaman.play();
```

`a`가 끝나면 `b`가 시작됩니다.

### 동시 실행

```dart
await zaman.play(parallel: true);
```

모든 단계가 동시에 시작됩니다.

`play()`는 `Future<bool>`을 반환합니다. 모든 단계가 중단 없이 완료되면 `true`를 반환합니다. 하나라도 취소되거나 대상을 찾을 수 없으면 `false`를 반환합니다. 타임라인이 이미 실행 중일 때 `play()`를 다시 호출하면 즉시 `false`를 반환합니다.

| 멤버 | 설명 |
|---|---|
| `play({parallel})` | 타임라인을 시작합니다. |
| `pause()` | 실행 중인 단계들을 일시정지합니다. |
| `resume()` | 일시정지된 단계들을 다시 재생합니다. |
| `cancel()` | 타임라인과 실행 중인 단계들을 취소합니다. |

## 8. 동작 줄이기 설정

일부 사용자는 움직이는 콘텐츠에 불편함을 느껴 운영체제에서 "동작 줄이기" 설정을 켭니다. Tutisella!는 이 설정을 존중합니다.

- 설정이 켜져 있으면 `animate()` 호출은 지속 시간과 지연 시간 없이 한 번에 즉시 적용됩니다.
- `animatedSwitcher`와 `animatedSize` 전환은 건너뜁니다.

애니메이션이 정보를 전달하고 있고 어떤 상황에서도 반드시 보여야 한다면 `respectReducedMotion: false`를 지정할 수 있습니다. 다만 이는 정말 필요한 경우에만 사용하세요.

## 9. 서버와 클라이언트

애니메이션은 브라우저에서 실행됩니다.

- 애니메이션 블록의 초기값은 서버에서 HTML로 생성됩니다.
- `animate()`, `stopAnimation()`, `stopAllAnimations()`는 서버에서 아무 동작도 하지 않습니다. `animate()`는 서버에서 `null`을 반환합니다.

따라서 `animate()` 함수는 이벤트 함수나 `pageStarted` 안에서 호출하세요. 페이지가 생성되는 시점, 즉 `builder` 안에서 호출하면 요소가 아직 브라우저에 존재하지 않기 때문에 아무 일도 일어나지 않습니다.

```dart
Page(
  path: '/',
  pageStarted: () {
    animate(
      'baslik',
      frames: [
        MotionFrame(styles: {'opacity': '0', 'translate': '0 16px'}),
        MotionFrame(styles: {'opacity': '1', 'translate': '0 0'}),
      ],
    );
  },
  builder: (data) => [
    .h1('환영합니다', id: 'baslik'),
  ],
)
```

## 10. 자주 하는 실수

**애니메이션이 전혀 재생되지 않습니다.**
`animate()`에 전달한 `id` 값이 블록의 `id`와 일치하는지 확인하세요. 찾을 수 없는 식별자는 오류를 발생시키지 않고 `null`만 반환합니다.

**애니메이션 블록에서 전환이 보이지 않습니다.**
값을 바꾼 뒤 `setState()`를 호출했는지 확인하세요. 또한 `animatedOpacity`의 `opacity`, `animatedScale`의 `scale`처럼 올바른 매개변수가 변경되었는지 점검하세요.

**애니메이션이 끝나면 원래 상태로 돌아갑니다.**
`keepEnd: true`를 사용하세요.

**프레임을 하나만 주었더니 애니메이션이 시작되지 않습니다.**
최소 두 개의 `MotionFrame`이 필요합니다.

**움직임이 너무 딱딱합니다.**
`Motion.spring()` 대신 `Motion.smooth()`나 `Motion.easeOut()`을 사용해 보세요. 대부분의 인터페이스에서는 지속 시간을 200에서 400밀리초 사이로 유지하는 것으로 충분합니다.

**일부 사용자에게 애니메이션이 전혀 보이지 않습니다.**
사용자의 운영체제에서 동작 줄이기 설정이 켜져 있을 수 있습니다. 이는 의도된 동작입니다.
