# 게임 개발

Tutisella!에서는 웹사이트와 사용자 인터페이스뿐만 아니라 2D 브라우저 게임도 개발할 수 있습니다.

Tutisella!는 게임 개발 과정에서 필요한 드로잉 서피스, 게임 루프, 키보드 제어, 터치스크린 지원, 물리 연산, 충돌 감지, 파티클 효과 등 다양한 메커니즘을 제공합니다.

이 섹션에서는 이러한 메커니즘이 어떻게 작동하는지 살펴보고, 배운 내용을 활용하여 직접 플레이할 수 있는 게임을 만들어 보겠습니다.

## 1. Tutisella!의 게임 아키텍처

웹 게임을 개발할 때는 일반 사용자 인터페이스와는 다른 동작 모델이 필요합니다.

일반 웹 애플리케이션에서는 주로 사용자 상호작용이나 데이터 변경의 결과로 인터페이스가 업데이트됩니다. 반면 게임에서는 오브젝트의 위치, 물리적 상태, 화면 그래픽이 지속적으로 평가됩니다.

Tutisella!의 게임 시스템은 이러한 작업을 수행하기 위해 다음과 같은 구조를 제공합니다.

| 클래스 또는 함수 | 역할 |
|---|---|
| `Block.gameSurface()` | 게임 서피스를 생성합니다. |
| `startGame()` | 게임 루프를 시작합니다. |
| `GameLoop` | 게임 루프와 사용자 입력을 관리합니다. |
| `GameCanvas` | 2D 그리기 작업을 수행합니다. |
| `PhysicsWorld` | 물리 시뮬레이션을 관리합니다. |
| `PhysicsBody` | 물리 게임 오브젝트를 나타냅니다. |
| `PhysicsCollision` | 충돌 정보를 담습니다. |
| `ParticleEmitter` | 파티클 효과를 생성합니다. |
| `getGame()` | 시작된 게임 루프에 접근합니다. |
| `stopGame()` | 지정한 게임을 중지합니다. |
| `stopAllGames()` | 모든 게임 루프를 중지합니다. |

이 구조들은 Tutisella! 패키지 안에 포함되어 있습니다. 기본적인 2D 게임을 개발하기 위해 별도의 게임 라이브러리를 설치할 필요가 없습니다.

## 2. 게임 서피스 생성하기

먼저 게임이 표시될 영역을 만들어야 합니다.

```dart
Block.gameSurface(
  id: 'my-game',
  width: 800,
  height: 600,
)
```

`gameSurface()` 메서드는 브라우저 내부에 HTML `canvas` 요소를 생성합니다.

Canvas는 JavaScript를 통해 프로그래밍 방식으로 그림을 그릴 수 있는 HTML 요소입니다.

| 매개변수 | 타입 | 기본값 | 설명 |
|---|---|---|---|
| `id` | `String` | 필수 | 게임 서피스의 식별자를 지정합니다. |
| `width` | `int` | `800` | 그리기 영역의 너비를 지정합니다. |
| `height` | `int` | `600` | 그리기 영역의 높이를 지정합니다. |
| `decoration` | `Decoration?` | `null` | 게임 서피스의 CSS 스타일을 설정합니다. |

다른 Block 구조와 마찬가지로 게임 서피스의 외형도 커스터마이징할 수 있습니다.

```dart
Block.gameSurface(
  id: 'my-game',
  width: 800,
  height: 600,
  decoration: Decoration(
    borderRadius: .px(16),
  ),
)
```

Tutisella!는 게임 서피스에 기본적으로 다음 CSS 속성을 적용합니다.

```css
display: block;
max-width: 100%;
height: auto;
touch-action: none;
```

이 속성들은 게임 서피스가 좁은 화면에 맞춰 적응하고 터치 상호작용을 원활하게 처리할 수 있도록 돕습니다.

### 좌표계

Canvas에서 좌표계의 원점은 왼쪽 상단 모서리입니다.

```text
(0, 0) ──────────────────────► X
   │
   │
   │           (400, 300)
   │                ●
   │
   │
   ▼
   Y                       (800, 600)
```

- `x` 값이 증가할수록 오브젝트는 오른쪽으로 이동합니다.
- `x` 값이 감소할수록 오브젝트는 왼쪽으로 이동합니다.
- `y` 값이 증가할수록 오브젝트는 아래로 이동합니다.
- `y` 값이 감소할수록 오브젝트는 위로 이동합니다.

800 × 600 크기 게임 서피스의 중심 좌표는 `(400, 300)`입니다.

[소스 코드 보기 | GameSurface](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_surface.dart)

[MDN | Canvas API](https://developer.mozilla.org/en-US/docs/Web/API/Canvas_API)

## 3. 첫 번째 게임 시작하기

게임 서피스를 생성한 후에는 `startGame()` 함수로 게임 루프를 시작할 수 있습니다.

다음 예제를 `app.dart`에서 사용할 수 있습니다.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',

    pageStarted: () {
      startGame(
        'my-game',

        update: (game, delta) {
          // Oyun mantığı
        },

        draw: (game) {
          final canvas = game.canvas;

          canvas.clear('#171717');

          canvas.circle(
            400,
            300,
            40,
            color: '#40E0D0',
          );
        },
      );
    },

    builder: (data) => [
      Block.gameSurface(
        id: 'my-game',
        width: 800,
        height: 600,
      ),
    ],
  ),
];
```

이 예제를 실행하면 어두운 배경의 중앙에 청록색 원이 표시됩니다.

여기서 `startGame()` 함수를 `pageStarted` 내부에서 호출했다는 점에 주목하세요.

게임 시스템은 브라우저의 Canvas 요소를 필요로 합니다. `pageStarted`는 페이지가 클라이언트 측에서 준비된 이후 실행되므로 게임 루프를 시작하기에 적절한 위치입니다.

`builder` 함수는 여러 번 실행될 수 있으므로 게임 루프를 `builder` 내부에서 직접 시작해서는 안 됩니다.

## 4. 게임 루프는 어떻게 작동하나요?

게임 프로그래밍의 핵심 개념 중 하나는 **Game Loop**, 즉 **게임 루프**입니다.

게임이 실행되는 동안 일반적으로 다음 작업이 반복됩니다.

```text
게임 시작
       │
       ▼
사용자 입력 읽기
       │
       ▼
게임 로직 업데이트
       │
       ▼
물리 연산 수행
       │
       ▼
충돌 판정
       │
       ▼
화면 그리기
       │
       └──────► 루프 반복
```

Tutisella!는 이러한 작업을 두 개의 핵심 함수를 통해 구성합니다.

```dart
startGame(
  'my-game',
  update: (game, delta) {},
  draw: (game) {},
);
```

### Update

`update` 함수는 게임 상태를 업데이트하는 역할을 합니다.

이 함수 내부에서 다음과 같은 작업을 수행할 수 있습니다.

- 플레이어 이동 처리
- 키보드 및 터치 입력 평가
- 적의 위치 업데이트
- 물리 시뮬레이션 진행
- 점수 및 체력 계산
- 게임의 승리 또는 패배 조건 확인

### Draw

`draw` 함수는 게임의 현재 상태를 화면에 그리는 역할을 합니다.

```dart
draw: (game) {
  final canvas = game.canvas;

  canvas.clear('#171717');

  canvas.circle(
    playerX,
    playerY,
    20,
    color: '#FFFFFF',
  );
},
```

매 그리기 전에 Canvas를 지우지 않으면 이전 프레임에 그려진 오브젝트가 화면에 남아 있을 수 있습니다.

일부 시각 효과에서는 이러한 동작을 의도적으로 활용하기도 합니다.

### StartGame 매개변수

```dart
GameLoop? startGame(
  String id, {
  required GameUpdate update,
  required GameDraw draw,
  int updatesPerSecond = 120,
  int maxStepsPerFrame = 8,
})
```

| 매개변수 | 설명 |
|---|---|
| `id` | 게임 서피스의 식별자입니다. |
| `update` | 게임 로직을 업데이트하는 함수입니다. |
| `draw` | 게임 화면을 생성하는 함수입니다. |
| `updatesPerSecond` | 초당 목표로 하는 논리 업데이트 횟수입니다. |
| `maxStepsPerFrame` | 하나의 화면 프레임에서 수행할 수 있는 최대 업데이트 횟수입니다. |

`updatesPerSecond` 값은 1에서 240 사이여야 하며, `maxStepsPerFrame` 값은 1에서 30 사이여야 합니다.

잘못된 설정을 사용하거나 Canvas 요소를 찾지 못하면 `startGame()`은 `null`을 반환할 수 있습니다.

[소스 코드 보기 | 게임 루프](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_web.dart)

## 5. Delta Time과 FPS

게임 프로그래밍에서 자주 발생하는 실수 중 하나는 이동량을 화면에 표시되는 프레임 수에 직접 연결하는 것입니다.

다음 코드를 살펴봅시다.

```dart
double playerX = 0;

draw: (game) {
  playerX += 5;
},
```

플레이어는 매 그리기 프레임마다 5단위씩 이동하게 됩니다.

| FPS | 1초 동안 이동하는 거리 |
|---|---|
| 30 FPS | 150단위 |
| 60 FPS | 300단위 |
| 120 FPS | 600단위 |

이 경우 화면 주사율이 다른 기기에서 게임이 서로 다른 속도로 동작하게 됩니다.

이 문제를 해결하기 위해 시간 기반 이동 계산을 사용할 수 있습니다.

```dart
double playerX = 0;
double speed = 300;

update: (game, delta) {
  playerX += speed * delta;
},
```

여기서 사용하는 수학적 관계는 매우 간단합니다.

```text
거리 = 속도 × 시간
```

`speed` 변수는 초당 이동하고자 하는 거리를 나타내며, `delta`는 업데이트 단계의 시간(초 단위)을 나타냅니다.

### Tutisella!의 고정 시간 간격

Tutisella!는 게임 루프에서 **Fixed Timestep**, 즉 고정 시간 간격 방식을 사용합니다.

기본 설정에서는 초당 120회의 논리 업데이트를 목표로 합니다.

```text
delta = 1 / 120

delta ≈ 0.008333초
```

하나의 화면 프레임 안에서 여러 번의 `update` 작업이 실행될 수 있습니다.

```text
60 FPS 렌더링
초당 120회 업데이트

프레임 1 → Update → Update → Draw
프레임 2 → Update → Update → Draw
프레임 3 → Update → Update → Draw
```

이 표시는 이상적인 타이밍 조건을 나타냅니다. 실제 업데이트 횟수는 브라우저 타이밍과 시스템 성능에 따라 달라집니다.

Tutisella!는 긴 지연이 발생했을 때 누적된 업데이트가 제어 없이 한꺼번에 실행되는 것을 방지하기 위해 한 프레임에서 처리할 시간과 업데이트 횟수를 제한합니다.

화면 프레임의 타이밍은 브라우저의 `requestAnimationFrame()` 메커니즘을 통해 처리됩니다.

[소스 코드 보기 | 고정 시간 간격 알고리즘](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/animation/game_web.dart#L255-L283)

[MDN | requestAnimationFrame](https://developer.mozilla.org/en-US/docs/Web/API/Window/requestAnimationFrame)

## 6. GameLoop 클래스

`update`와 `draw` 함수에서 사용하는 `game` 매개변수는 `GameLoop` 객체입니다.

```dart
update: (GameLoop game, double delta) {
  // ...
},
```

이 객체를 통해 게임의 실행 상태, 시간 정보, 사용자 입력에 접근할 수 있습니다.

| 속성 | 타입 | 설명 |
|---|---|---|
| `canvas` | `GameCanvas` | 게임의 그리기 서피스입니다. |
| `isRunning` | `bool` | 게임 루프의 실행 상태입니다. |
| `fps` | `double` | 스무딩된 화면 프레임 속도 추정치입니다. |
| `elapsed` | `double` | 시뮬레이션에서 경과한 총 시간입니다. |
| `delta` | `double` | 마지막 화면 프레임들 사이에 경과한 시간입니다. |
| `pointerX` | `double` | 포인터의 수평 좌표입니다. |
| `pointerY` | `double` | 포인터의 수직 좌표입니다. |
| `pointerDown` | `bool` | 포인터가 눌려 있는지 여부입니다. |
| `keyDown()` | `bool` | 지정한 키가 눌려 있는지 여부입니다. |

예를 들어 게임의 FPS와 경과 시간 정보를 화면에 출력할 수 있습니다.

```dart
draw: (game) {
  final canvas = game.canvas;

  canvas.clear('#171717');

  canvas.text(
    'FPS: ${game.fps.toStringAsFixed(0)}',
    20,
    30,
  );

  canvas.text(
    'Süre: ${game.elapsed.toStringAsFixed(1)}',
    20,
    60,
  );
},
```

> `update` 함수에 전달되는 `delta`와 `game.delta`는 서로 다른 값을 나타냅니다. 이동 및 물리 계산에서는 `update` 함수에 전달되는 고정 시간 간격을 사용해야 합니다.

[소스 코드 보기 | GameLoop 및 GameCanvas](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_types.dart)

## 7. GameCanvas로 그리기

`GameCanvas`는 Tutisella!의 2D 그리기 작업을 수행하는 클래스입니다.

```dart
final canvas = game.canvas;
```

### 배경 지우기

```dart
canvas.clear('#171717');
```

색상을 지정하지 않고 서피스를 지울 수도 있습니다.

```dart
canvas.clear();
```

### 사각형 그리기

```dart
canvas.rectangle(
  100,
  150,
  200,
  80,
  color: '#2196F3',
);
```

매개변수는 순서대로 `x`, `y`, 너비, 높이를 나타냅니다.

사각형을 그릴 때 좌표는 왼쪽 상단 모서리를 기준으로 합니다.

### 원 그리기

```dart
canvas.circle(
  400,
  300,
  50,
  color: '#FF9800',
);
```

매개변수는 순서대로 중심 좌표와 반지름을 나타냅니다.

### 선 그리기

```dart
canvas.line(
  100,
  100,
  500,
  300,
  color: '#FFFFFF',
  width: 4,
);
```

처음 두 값은 시작점을, 나머지 두 값은 끝점을 나타냅니다.

### 텍스트 그리기

```dart
canvas.text(
  'Puan: 150',
  20,
  40,
  color: '#FFFFFF',
  font: 'bold 24px Arial',
);
```

### 그리기 서피스 크기 읽기

```dart
final width = canvas.width;
final height = canvas.height;
```

이를 통해 특정 해상도에 의존하지 않고 그림을 배치할 수 있습니다.

```dart
canvas.circle(
  canvas.width / 2,
  canvas.height / 2,
  30,
  color: '#40E0D0',
);
```

### 변환 작업

GameCanvas는 다음과 같은 변환 메서드도 지원합니다.

| 메서드 | 역할 |
|---|---|
| `save()` | 현재 그리기 상태를 저장합니다. |
| `restore()` | 저장된 그리기 상태를 복원합니다. |
| `translate(x, y)` | 좌표계의 원점을 이동합니다. |
| `rotate(radians)` | 좌표계를 라디안 단위로 회전합니다. |
| `scale(x, y)` | 좌표계의 크기를 조절합니다. |
| `opacity(value)` | 그리기 투명도를 설정합니다. |

예를 들어 계속 회전하는 정사각형을 만들어 봅시다.

```dart
draw: (game) {
  final canvas = game.canvas;

  canvas.clear('#171717');

  canvas.save();

  canvas.translate(
    canvas.width / 2,
    canvas.height / 2,
  );

  canvas.rotate(game.elapsed);

  canvas.rectangle(
    -40,
    -40,
    80,
    80,
    color: '#40E0D0',
  );

  canvas.restore();
},
```

`save()`와 `restore()`를 사용하여 변환 작업이 이후에 수행되는 그리기에 영향을 주지 않도록 했습니다.

## 8. 키보드 제어

게임에서 캐릭터를 키보드로 이동시키려면 `keyDown()` 메서드를 활용할 수 있습니다.

```dart
double playerX = 400;
double playerY = 300;

const speed = 250.0;
```

`update` 내부에서 플레이어의 위치를 변경해 봅시다.

```dart
update: (game, delta) {
  if (game.keyDown('ArrowLeft')) {
    playerX -= speed * delta;
  }

  if (game.keyDown('ArrowRight')) {
    playerX += speed * delta;
  }

  if (game.keyDown('ArrowUp')) {
    playerY -= speed * delta;
  }

  if (game.keyDown('ArrowDown')) {
    playerY += speed * delta;
  }
},
```

그다음 플레이어를 그립니다.

```dart
draw: (game) {
  final canvas = game.canvas;

  canvas.clear('#171717');

  canvas.circle(
    playerX,
    playerY,
    20,
    color: '#40E0D0',
  );
},
```

Tutisella!는 브라우저의 `KeyboardEvent.code` 값을 기준으로 키보드 입력을 추적합니다.

| 키 | 사용되는 코드 |
|---|---|
| A | `KeyA` |
| D | `KeyD` |
| W | `KeyW` |
| S | `KeyS` |
| 스페이스 | `Space` |
| Enter | `Enter` |
| Escape | `Escape` |
| 왼쪽 화살표 | `ArrowLeft` |
| 오른쪽 화살표 | `ArrowRight` |
| 위쪽 화살표 | `ArrowUp` |
| 아래쪽 화살표 | `ArrowDown` |

키보드 이벤트는 게임 서피스에 바인딩됩니다. 따라서 키보드 제어를 사용하려면 Canvas 요소에 포커스가 맞춰져 있어야 합니다.

게임 서피스를 클릭하거나 터치하면 자동으로 포커스가 맞춰집니다.

원한다면 프로그래밍 방식으로 포커스를 줄 수도 있습니다.

```dart
State('my-game').focus();
```

### 플레이어를 게임 영역 안에 유지하기

플레이어가 화면 밖으로 나가는 것을 방지하기 위해 Dart의 `clamp()` 메서드를 사용할 수 있습니다.

```dart
const radius = 20.0;

playerX = playerX.clamp(
  radius,
  game.canvas.width - radius,
).toDouble();

playerY = playerY.clamp(
  radius,
  game.canvas.height - radius,
).toDouble();
```

이렇게 하면 플레이어 전체가 게임 서피스 경계 내부에 유지됩니다.

## 9. 마우스 및 터치스크린 제어

Tutisella!는 마우스, 터치스크린, 스타일러스 같은 포인터 장치를 Pointer Events 메커니즘을 통해 관리합니다.

```dart
update: (game, delta) {
  if (game.pointerDown) {
    playerX = game.pointerX;
    playerY = game.pointerY;
  }
},
```

이 예제에서는 사용자가 마우스 버튼을 누르거나 화면을 터치할 때 플레이어가 해당 좌표로 이동합니다.

| 속성 | 설명 |
|---|---|
| `pointerX` | 게임 서피스 위에서의 포인터 수평 위치 |
| `pointerY` | 게임 서피스 위에서의 포인터 수직 위치 |
| `pointerDown` | 포인터가 눌려 있는지 여부 |

Tutisella!는 포인터 좌표를 Canvas의 실제 그리기 해상도로 자동 변환합니다.

예를 들어 너비가 800픽셀인 게임 서피스가 CSS를 통해 400픽셀 너비로 표시되고 있다고 가정해 봅시다.

사용자가 표시된 영역의 수평 중앙을 터치하면 `pointerX` 값은 약 `400`이 됩니다.

따라서 다양한 화면 크기에서 좌표 변환을 별도로 구현할 필요가 없습니다.

[소스 코드 보기 | 키보드 및 포인터 관리](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/animation/game_web.dart#L167-L253)

## 10. 물리 시스템

Tutisella!는 2D 게임 오브젝트 간의 이동, 중력, 마찰, 반발, 충돌 계산을 수행할 수 있는 물리 시스템을 제공합니다.

이 시스템의 중심에는 두 개의 핵심 클래스가 있습니다.

- `PhysicsWorld`
- `PhysicsBody`

### PhysicsWorld

`PhysicsWorld`는 물리 오브젝트들이 존재하는 시뮬레이션 환경을 나타냅니다.

```dart
final world = PhysicsWorld(
  gravityX: 0,
  gravityY: 980,
  collisionIterations: 3,
);
```

| 매개변수 | 기본값 | 설명 |
|---|---|---|
| `gravityX` | `0` | 수평 중력 가속도 |
| `gravityY` | `980` | 수직 중력 가속도 |
| `collisionIterations` | `3` | 충돌 해결 반복 횟수 |
| `onCollision` | `null` | 충돌이 발생했을 때 호출되는 함수 |

### PhysicsBody

`PhysicsBody`는 물리 시뮬레이션에 참여하는 오브젝트를 나타냅니다.

사각형 오브젝트를 하나 만들어 봅시다.

```dart
final player = PhysicsBody(
  id: 'player',
  x: 200,
  y: 100,
  width: 50,
  height: 80,
  mass: 1,
);
```

원형 오브젝트를 만들려면 `PhysicsBody.circle()` 생성자를 사용할 수 있습니다.

```dart
final ball = PhysicsBody.circle(
  id: 'ball',
  x: 400,
  y: 100,
  radius: 25,
  bounce: 0.8,
);
```

물리 오브젝트에서 `x`와 `y` 값은 오브젝트의 중심을 나타냅니다. 이 세부 사항은 특히 사각형을 그릴 때 중요합니다.

### 물리 오브젝트의 속성

| 속성 | 설명 |
|---|---|
| `x`, `y` | 오브젝트의 중심 좌표 |
| `width`, `height` | 오브젝트의 크기 |
| `velocityX`, `velocityY` | 수평 및 수직 속도 |
| `accelerationX`, `accelerationY` | 수평 및 수직 가속도 |
| `mass` | 오브젝트의 질량 |
| `gravity` | 중력이 오브젝트에 미치는 영향을 결정하는 배율 |
| `bounce` | 충돌 후 반발 계수 |
| `friction` | 접촉 시 마찰 계수 |
| `drag` | 이동 저항 |
| `fixed` | 물리 연산으로 오브젝트가 움직이지 않도록 고정합니다. |
| `solid` | 충돌 시 물리적 반작용 적용 여부를 제어합니다. |
| `speed` | 오브젝트의 순간 속력 크기 |
| `left`, `right` | 오브젝트의 수평 경계 |
| `top`, `bottom` | 오브젝트의 수직 경계 |

### 물리 월드에 오브젝트 추가하기

```dart
world.add(player);
world.add(ball);
```

오브젝트의 물리 업데이트를 수행하려면 게임 루프에서 `step()` 메서드를 호출해야 합니다.

```dart
update: (game, delta) {
  world.step(delta);
},
```

물리 오브젝트를 화면에 표시하려면 `GameCanvas.body()` 메서드를 활용할 수 있습니다.

```dart
draw: (game) {
  final canvas = game.canvas;

  canvas.clear('#171717');

  canvas.body(
    player,
    color: '#2196F3',
  );

  canvas.body(
    ball,
    color: '#FF9800',
  );
},
```

물리 시스템은 오브젝트의 위치를 계산합니다. 이러한 오브젝트를 어떤 색상으로 어떻게 화면에 표시할지는 그리기 함수가 결정합니다.

## 11. 중력과 충돌

간단한 물리 시뮬레이션을 만들어 봅시다.

목표는 중력의 영향으로 아래로 떨어지다가 바닥에 닿으면 튀어 오르는 공을 만드는 것입니다.

```dart
void startSimulation() {
  final world = PhysicsWorld(
    gravityY: 980,
  );

  final ball = PhysicsBody.circle(
    x: 400,
    y: 100,
    radius: 30,
    bounce: 0.85,
    velocityX: 150,
  );

  world.add(ball);

  world.addBounds(
    width: 800,
    height: 600,
    bounce: 1,
  );

  startGame(
    'my-game',

    update: (game, delta) {
      world.step(delta);
    },

    draw: (game) {
      final canvas = game.canvas;

      canvas.clear('#171717');

      canvas.body(
        ball,
        color: '#FF9800',
      );
    },
  );
}
```

이 함수를 페이지가 시작될 때 호출할 수 있습니다.

```dart
Page(
  path: '/',
  pageStarted: startSimulation,
  builder: (data) => [
    Block.gameSurface(
      id: 'my-game',
      width: 800,
      height: 600,
    ),
  ],
)
```

`addBounds()` 메서드는 물리 월드 주변에 네 개의 고정된 경계 오브젝트를 추가합니다.

```text
┌──────────────────────────┐
│                          │
│          ●               │
│          ↓               │
│          ↓               │
│                          │
│                          │
└──────────────────────────┘
```

공이 바닥에 닿으면 물리 시스템이 충돌을 감지하고 반발 계수에 따라 속도를 업데이트합니다.

### 충돌 감지 리스닝하기

```dart
final world = PhysicsWorld(
  onCollision: (collision) {
    print(collision.first.id);
    print(collision.second.id);
  },
);
```

`PhysicsCollision` 객체는 다음 정보를 담고 있습니다.

| 속성 | 설명 |
|---|---|
| `first` | 충돌에 참여한 첫 번째 오브젝트 |
| `second` | 충돌에 참여한 두 번째 오브젝트 |
| `normalX` | 접촉 법선의 수평 성분 |
| `normalY` | 접촉 법선의 수직 성분 |
| `depth` | 두 오브젝트가 서로 겹친 깊이 |

Tutisella!의 물리 시스템은 다음 도형 조합을 지원합니다.

- 사각형 – 사각형
- 원 – 원
- 원 – 사각형

현재 물리 시스템은 축에 정렬된 사각형(AABB)으로 동작합니다. 회전된 다각형의 물리적 충돌은 계산하지 않습니다.

### Solid와 Fixed의 차이점

```dart
final platform = PhysicsBody(
  x: 400,
  y: 550,
  width: 300,
  height: 30,
  fixed: true,
);
```

`fixed: true`를 설정하면 물리적인 힘에 의해 움직이지 않는 플랫폼을 만들 수 있습니다.

```dart
final coin = PhysicsBody.circle(
  x: 300,
  y: 200,
  radius: 15,
  gravity: 0,
  solid: false,
);
```

`solid: false`를 사용하면 접촉은 감지할 수 있지만 오브젝트들이 서로를 물리적으로 밀어내는 것을 방지합니다.

이 속성은 수집 가능한 아이템, 체크포인트, 트리거 영역을 만들 때 유용합니다.

> 서로 계속 접촉하고 있는 오브젝트는 여러 물리 스텝에 걸쳐 충돌 알림을 발생시킬 수 있습니다. 점수 계산 시 동일한 오브젝트가 중복으로 계산되지 않도록 주의해야 합니다.

[소스 코드 보기 | 물리 시스템](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/physics.dart)

[MDN | 2D 충돌 감지](https://developer.mozilla.org/en-US/docs/Games/Techniques/2D_collision_detection)

## 12. 물리 오브젝트 제어하기

`PhysicsBody` 클래스는 오브젝트를 프로그래밍 방식으로 제어하기 위한 다양한 메서드를 제공합니다.

### 오브젝트 위치 변경하기

```dart
player.moveTo(400, 300);
```

### 오브젝트에 속도 부여하기

```dart
player.setVelocity(200, 0);
```

### 현재 속도에 더하기

```dart
player.push(0, -350);
```

이 작업은 위쪽 방향으로 순간적인 속도 변화를 만듭니다. 예를 들어 캐릭터가 점프할 때 사용할 수 있습니다.

### 힘 가하기

```dart
player.applyForce(500, 0);
```

`applyForce()`는 가해진 힘을 오브젝트의 질량에 따라 가속도로 변환합니다.

```text
가속도 = 힘 / 질량
```

물리 시스템은 매 `step()` 작업 이후 누적된 가속도 값을 초기화합니다. 지속적인 힘을 가하려면 해당 작업을 `update` 내부에서 반복해서 호출해야 합니다.

### 오브젝트 정지시키기

```dart
player.stop();
```

이 작업은 현재 속도와 가속도를 0으로 초기화합니다. 중력이 활성화되어 있다면 오브젝트는 다음 물리 스텝에서 다시 움직일 수 있습니다.

### 특정 위치의 오브젝트 찾기

```dart
final selected = world.bodyAt(
  game.pointerX,
  game.pointerY,
);
```

오브젝트가 특정 좌표를 포함하는지도 확인할 수 있습니다.

```dart
if (player.contains(game.pointerX, game.pointerY)) {
  print('İşaretçi oyuncunun üzerinde.');
}
```

## 13. ParticleEmitter로 파티클 효과 만들기

게임에서 폭발, 불꽃, 색종이 조각 등과 같은 시각 효과를 만들기 위해 파티클 시스템을 활용합니다.

Tutisella!는 이를 위해 `ParticleEmitter` 클래스를 제공합니다.

```dart
final particles = ParticleEmitter(
  capacity: 1000,
);
```

`capacity`는 동시에 활성화될 수 있는 최대 파티클 수를 지정합니다.

### 파티클 생성하기

```dart
particles.emit(
  x: 400,
  y: 300,
  count: 50,
  speed: 200,
  spread: 360,
  gravity: 100,
  lifetime: 1.5,
  size: 5,
  colors: [
    '#FF9800',
    '#FFEB3B',
    '#FFFFFF',
  ],
);
```

| 매개변수 | 설명 |
|---|---|
| `x`, `y` | 파티클의 시작 위치 |
| `count` | 생성할 파티클 개수 |
| `speed` | 초기 속도의 최댓값 |
| `direction` | 퍼져 나가는 방향 (도 단위) |
| `spread` | 퍼짐 각도 (도 단위) |
| `gravity` | 수직 가속도 |
| `lifetime` | 파티클 수명의 최댓값 (초 단위) |
| `size` | 파티클 크기의 최댓값 |
| `colors` | 사용할 수 있는 색상 목록 |

파티클이 움직이려면 `update`를, 화면에 표시되려면 `draw` 메서드를 호출해야 합니다.

```dart
startGame(
  'my-game',

  update: (game, delta) {
    particles.update(delta);
  },

  draw: (game) {
    game.canvas.clear('#171717');

    particles.draw(game.canvas);
  },
);
```

### 기본 제공 폭발 효과

```dart
particles.explosion(
  400,
  300,
  count: 100,
);
```

### 기본 제공 색종이 효과

```dart
particles.confetti(
  400,
  300,
  count: 80,
);
```

### 파티클 초기화하기

```dart
particles.clear();
```

Tutisella!는 수명이 다한 파티클을 나중에 재사용할 수 있도록 오브젝트 풀에 보관합니다.

이 방식을 **Object Pooling**이라고 하며, 계속해서 새로운 객체를 생성할 때 발생하는 메모리 비용을 줄이는 데 도움이 됩니다.

[소스 코드 보기 | ParticleEmitter](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/particles.dart)

## 14. 게임 일시정지 및 관리하기

시작된 게임 루프에는 `getGame()` 함수로 접근할 수 있습니다.

```dart
final game = getGame('my-game');
```

해당 ID를 가진 게임을 찾을 수 없으면 `null`이 반환됩니다.

### 일시정지

```dart
game?.pause();
```

### 재개하기

```dart
game?.resume();
```

### 완전히 중지하기

```dart
game?.stop();
```

또는 게임 ID를 통해 중지할 수도 있습니다.

```dart
stopGame('my-game');
```

### 모든 게임 중지하기

```dart
stopAllGames();
```

`pause()`로 일시정지된 게임은 `resume()`으로 재개할 수 있습니다. `stop()`은 게임 루프를 종료하고 관련 이벤트 리스너를 제거합니다. 중지된 게임을 다시 시작하려면 `startGame()`을 호출해야 합니다.

이러한 작업들을 일반 Block 컴포넌트에 연결할 수 있습니다.

```dart
Block.button(
  text: 'Duraklat',
  onClick: (_) {
    getGame('my-game')?.pause();
  },
)
```

```dart
Block.button(
  text: 'Devam et',
  onClick: (_) {
    getGame('my-game')?.resume();

    State('my-game').focus();
  },
)
```

Tutisella!는 동일한 게임 ID로 새 게임이 시작되면 이전 루프를 중지합니다.

또한 애플리케이션 내 페이지 전환 시 기존 게임 루프를 자동으로 정리합니다.

## 15. 실전 예제: 빛 사냥

지금까지 배운 기능들을 활용하여 작은 게임을 만들어 봅시다.

게임 규칙은 다음과 같습니다.

- 플레이어는 화면 하단의 플랫폼을 조종합니다.
- 위에서 떨어지는 빛의 구체를 받아내야 합니다.
- 구체를 하나 받을 때마다 1점을 얻습니다.
- 구체를 하나 놓칠 때마다 생명이 1개 줄어듭니다.
- 점수가 올라갈수록 구체의 초기 낙하 속도가 빨라집니다.
- 플레이어는 3개의 생명을 가집니다.
- 구체를 성공적으로 받을 때마다 파티클 효과가 생성됩니다.

아래 코드를 `app.dart`에서 바로 사용할 수 있습니다.

```dart
import 'dart:math';

import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',

    pageStarted: startRound,

    builder: (_) => [
      Block.h1('Işık Avı'),

      Block.p(
        'Ok tuşlarıyla hareket et veya ekranda '
        'parmağını sürükle.',
      ),

      Block.gameSurface(
        id: 'arena',
        width: 640,
        height: 360,
      ),

      Block.button(
        text: 'Sıfırla',
        onClick: (_) => startRound(),
      ),
    ],
  ),
];

void startRound() {
  final random = Random();

  final sparks = ParticleEmitter(
    capacity: 100,
  );

  var score = 0;
  var lives = 3;
  var started = false;

  final paddle = PhysicsBody(
    x: 320,
    y: 326,
    width: 100,
    height: 16,
    fixed: true,
  );

  final light = PhysicsBody.circle(
    x: 320,
    y: 56,
    radius: 12,
    velocityY: 60,
    solid: false,
  );

  void drop() {
    light.moveTo(
      16 + random.nextDouble() * 608,
      56,
    );

    light.velocityY = 60.0 + min(score, 10) * 8;
  }

  final world = PhysicsWorld(
    gravityY: 160,

    onCollision: (_) {
      score++;

      sparks.emit(
        x: light.x,
        y: light.y,
        count: 16,
        direction: -90,
        spread: 140,
        lifetime: 0.4,
        colors: const [
          '#FFD166',
          '#FFFFFF',
        ],
      );

      drop();
    },
  )
    ..add(paddle)
    ..add(light);

  startGame(
    'arena',

    update: (game, dt) {
      if (lives == 0) return;

      if (!started) {
        started =
            game.pointerDown || game.keyDown('Space');

        return;
      }

      if (game.keyDown('ArrowLeft')) {
        paddle.x -= 520 * dt;
      }

      if (game.keyDown('ArrowRight')) {
        paddle.x += 520 * dt;
      }

      if (game.pointerDown) {
        paddle.x = game.pointerX;
      }

      paddle.x = paddle.x
          .clamp(50.0, 590.0)
          .toDouble();

      world.step(dt);

      sparks.update(dt);

      if (light.top > game.canvas.height) {
        lives--;

        drop();
      }
    },

    draw: (game) {
      final canvas = game.canvas;

      canvas.clear('#101A32');

      canvas.text(
        'Puan: $score',
        20,
        28,
      );

      canvas.text(
        'Can: $lives',
        550,
        28,
      );

      if (lives == 0) {
        canvas.text(
          'Oyun bitti! Puan: $score',
          215,
          180,
          font: '22px sans-serif',
        );

        game.pause();

        return;
      }

      if (!started) {
        canvas.text(
          'Başlamak için dokun veya boşluk tuşuna bas.',
          150,
          180,
        );
      }

      canvas.body(
        paddle,
        color: '#54E4CF',
      );

      canvas.circle(
        light.x,
        light.y,
        19,
        color: '#FFD16633',
      );

      canvas.body(
        light,
        color: '#FFD166',
      );

      sparks.draw(canvas);
    },
  );
}
```

### 게임의 동작 원리

플레이어가 조종하는 플랫폼은 `fixed: true`로 정의되어 있습니다.

```dart
final paddle = PhysicsBody(
  x: 320,
  y: 326,
  width: 100,
  height: 16,
  fixed: true,
);
```

덕분에 플랫폼은 중력의 영향을 받지 않습니다. 위치는 키보드와 포인터 입력에 따라 직접 변경합니다.

빛의 구체에는 `solid: false`가 사용되었습니다.

```dart
solid: false,
```

이 속성은 구체와 플랫폼의 접촉을 감지할 수 있게 하면서도 물리적인 튕김이 발생하지 않도록 합니다.

물리 월드에는 두 개의 오브젝트만 존재하므로 발생하는 모든 충돌은 곧 성공적인 캐치를 의미합니다.

```dart
onCollision: (_) {
  score++;

  drop();
},
```

`drop()` 함수를 사용하여 구체를 새로운 시작 위치로 이동시킵니다.

```dart
light.moveTo(
  16 + random.nextDouble() * 608,
  56,
);
```

플레이어가 점수를 얻을수록 구체의 초기 속도를 높입니다.

```dart
light.velocityY = 60.0 + min(score, 10) * 8;
```

이 계산의 결과로 다음과 같은 속도 값이 나옵니다.

| 점수 | 초기 속도 |
|---|---|
| 0 | 60 |
| 1 | 68 |
| 5 | 100 |
| 10 | 140 |
| 20 | 140 |

`min()` 함수는 속도 증가를 제한합니다. 이를 통해 게임 후반부에 제어할 수 없을 정도로 빨라지는 것을 방지합니다.

마지막으로 구체 전체가 게임 영역 아래로 벗어나면 플레이어의 생명을 줄입니다.

```dart
if (light.top > game.canvas.height) {
  lives--;

  drop();
}
```

생명이 0에 도달하면 게임 오버 메시지가 그려지고 게임 루프가 일시정지됩니다.

초기화 버튼은 `startRound()` 함수를 다시 호출하여 새로운 게임 상태를 생성합니다.

## 16. 게임 개발 시 성능 고려사항

실시간 게임에서는 1초 안에 수백 번의 계산과 그리기 작업이 수행될 수 있습니다.

따라서 일반 웹 애플리케이션에서는 비용이 작았던 일부 작업이 게임 루프 내부에서는 심각한 성능 문제를 일으킬 수 있습니다.

### 매 프레임마다 새 객체 생성 피하기

다음과 같은 사용 방식은 매 업데이트 단계마다 새로운 객체를 생성합니다.

```dart
update: (game, delta) {
  final player = PhysicsBody(
    x: 100,
    y: 100,
  );
},
```

객체는 게임 루프 밖에서 생성하고 기존 값만 업데이트하는 것이 적절합니다.

```dart
final player = PhysicsBody(
  x: 100,
  y: 100,
);

startGame(
  'my-game',

  update: (game, delta) {
    player.x += 100 * delta;
  },

  draw: (game) {
    game.canvas.clear('#171717');
    game.canvas.body(player);
  },
);
```

### 매 프레임마다 setState 호출하지 않기

```dart
update: (game, delta) {
  setState();
},
```

이러한 사용은 전체 페이지가 불필요하게 다시 평가되도록 만들 수 있습니다.

게임 내에서 계속 변하는 오브젝트는 `GameCanvas`를 통해 그려야 합니다.

일반 Block 컴포넌트에 있는 점수나 인벤토리 같은 정보는 값이 실제로 변경될 때만 업데이트할 수 있습니다.

### 물리 연산 제한하기

물리 월드에 추가되는 오브젝트 수가 많아질수록 충돌 계산 비용도 증가할 수 있습니다.

Tutisella!는 충돌 후보를 선별할 때 오브젝트를 수평 경계 기준으로 정렬하고, 서로 충돌할 수 없는 일부 오브젝트 쌍을 초기 단계에서 제외합니다.

그럼에도 더 이상 사용하지 않는 오브젝트는 물리 월드에서 제거하는 것이 중요합니다.

```dart
world.remove(enemy);
```

모든 오브젝트를 제거하려면 다음 메서드를 사용할 수 있습니다.

```dart
world.clear();
```

### 필요에 맞게 업데이트 빈도 설정하기

```dart
startGame(
  'my-game',
  updatesPerSecond: 60,
  maxStepsPerFrame: 5,

  update: (game, delta) {
    world.step(delta);
  },

  draw: (game) {
    // Çizimler
  },
);
```

업데이트 빈도를 높이면 빠르게 움직이는 오브젝트의 물리 시뮬레이션 정확도를 향상시킬 수 있습니다. 그 대가로 CPU 비용이 증가합니다.

Tutisella!의 현재 `PhysicsWorld.step()` 구현은 단일 물리 스텝을 최대 `1 / 30`초로 평가합니다. 물리 기반 게임에서 업데이트 빈도를 설정할 때 이 제한을 고려해야 합니다.

### 서버와 게임 상태 공유하기

온라인 게임이나 리더보드를 개발하는 경우 클라이언트에서 전송된 점수는 사용자가 변조할 수 있다는 점을 명심하세요.

```dart
await Client.send(
  '/api/game/score',
  {
    'score': score,
  },
);
```

이 요청은 클라이언트가 보고한 점수만 서버로 전달할 뿐, 해당 점수가 실제로 게임 규칙에 맞게 획득되었음을 증명하지는 않습니다.

경쟁형 게임에서 핵심 게임 규칙, 점수, 보상을 신뢰성 있게 검증하려면 서버 측에 추가적인 검증 메커니즘을 구현해야 합니다.

## 17. 소스 코드

Tutisella!의 게임 시스템은 주로 `lib/src/utils/animation/` 디렉터리에 위치합니다.

| 소스 파일 | 역할 |
|---|---|
| [game_surface.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_surface.dart) | HTML Canvas 요소 생성 |
| [game_types.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_types.dart) | GameLoop, GameCanvas 및 이벤트 타입 |
| [game_web.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_web.dart) | 게임 루프, 그리기 및 사용자 입력 |
| [physics.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/physics.dart) | 물리 시뮬레이션 및 충돌 계산 |
| [particles.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/particles.dart) | 파티클 시스템 및 오브젝트 풀 |
| [animation_server.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/animation_server.dart) | 서버 환경의 게임 및 애니메이션 대응 구현 |

## 요약

Tutisella!로 게임을 개발할 때 기본적으로 다음과 같은 작업 흐름을 적용할 수 있습니다.

1. `Block.gameSurface()`로 게임 서피스를 생성합니다.
2. `pageStarted` 내부에서 게임 오브젝트를 준비합니다.
3. `startGame()`으로 게임 루프를 시작합니다.
4. `update` 내부에서 사용자 입력과 게임 로직을 평가합니다.
5. 물리를 사용한다면 `PhysicsWorld.step()`으로 시뮬레이션을 진행합니다.
6. `draw` 내부에서 `GameCanvas`를 통해 게임 월드를 그립니다.
7. 필요할 때 `ParticleEmitter`로 시각 효과를 생성합니다.
8. `pause()`, `resume()`, `stop()` 메서드로 게임 루프를 관리합니다.

이러한 메커니즘을 활용하여 플랫포머 게임, 반사 신경 게임, 물리 기반 퍼즐, 교육용 시뮬레이션 및 다양한 2D 브라우저 게임을 개발할 수 있습니다.
