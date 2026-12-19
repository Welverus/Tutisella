# 游戏编程

在 Tutisella! 中，除了网站和用户界面之外，你还可以开发二维浏览器游戏。

Tutisella! 提供了游戏开发过程中可能需要的各种机制，包括绘图表面、游戏循环、键盘控制、触摸屏支持、物理计算、碰撞检测和粒子效果。

在本节中，我们将探讨这些机制的工作原理，并利用所学知识开发一个可玩的游戏。

## 1. Tutisella! 的游戏架构

开发网页游戏时，我们需要一种不同于普通用户界面的运行模型。

在常规的网页应用中，界面通常只在用户交互或数据变更时更新。而在游戏中，对象的位置、物理状态和画面需要持续不断地进行评估。

Tutisella! 的游戏系统提供以下结构来执行这些操作。

| 类或函数 | 作用 |
|---|---|
| `Block.gameSurface()` | 创建游戏表面。 |
| `startGame()` | 启动游戏循环。 |
| `GameLoop` | 管理游戏循环和用户输入。 |
| `GameCanvas` | 执行二维绘图操作。 |
| `PhysicsWorld` | 管理物理模拟。 |
| `PhysicsBody` | 表示物理游戏对象。 |
| `PhysicsCollision` | 携带碰撞信息。 |
| `ParticleEmitter` | 创建粒子效果。 |
| `getGame()` | 访问已启动的游戏循环。 |
| `stopGame()` | 停止指定的游戏。 |
| `stopAllGames()` | 停止所有游戏循环。 |

这些结构都包含在 Tutisella! 包中。开发基础的二维游戏无需额外安装其他游戏库。

## 2. 创建游戏表面

首先，我们需要创建一个用于显示游戏的区域。

```dart
Block.gameSurface(
  id: 'my-game',
  width: 800,
  height: 600,
)
```

`gameSurface()` 方法会在浏览器中创建一个 HTML `canvas` 元素。

Canvas 是一种可以通过 JavaScript 以编程方式进行绘图的 HTML 元素。

| 参数 | 类型 | 默认值 | 说明 |
|---|---|---|---|
| `id` | `String` | 必填 | 指定游戏表面的标识。 |
| `width` | `int` | `800` | 指定绘图区域的宽度。 |
| `height` | `int` | `600` | 指定绘图区域的高度。 |
| `decoration` | `Decoration?` | `null` | 设置游戏表面的 CSS 外观样式。 |

与其他 Block 结构一样，你也可以自定义游戏表面的外观。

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

Tutisella! 默认会对游戏表面应用以下 CSS 属性。

```css
display: block;
max-width: 100%;
height: auto;
touch-action: none;
```

这些属性有助于游戏表面适应窄屏设备，并协助管理触摸交互。

### 坐标系统

在 Canvas 上，坐标系统的原点位于左上角。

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

- 随着 `x` 值增大，对象向右移动。
- 随着 `x` 值减小，对象向左移动。
- 随着 `y` 值增大，对象向下移动。
- 随着 `y` 值减小，对象向上移动。

尺寸为 800 × 600 的游戏表面，其中心点坐标为 `(400, 300)`。

[查看源代码 | GameSurface](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_surface.dart)

[MDN | Canvas API](https://developer.mozilla.org/en-US/docs/Web/API/Canvas_API)

## 3. 启动我们的第一个游戏

创建游戏表面后，我们可以使用 `startGame()` 函数启动游戏循环。

你可以在 `app.dart` 中使用以下示例。

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',

    pageStarted: () {
      startGame(
        'my-game',

        update: (game, delta) {
          // 游戏逻辑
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

运行此示例时，你将在深色背景的中心看到一个青绿色的圆。

请注意，这里我们在 `pageStarted` 中调用了 `startGame()` 函数。

游戏系统需要依赖浏览器中的 Canvas 元素。由于 `pageStarted` 在页面于客户端准备就绪后执行，因此它是启动游戏循环的合适位置。

由于 `builder` 函数可能会被执行多次，你不应直接在 `builder` 中启动游戏循环。

## 4. 游戏循环是如何工作的？

游戏编程的核心概念之一是 **Game Loop**，即**游戏循环**。

只要游戏在运行，通常会不断重复以下步骤。

```text
游戏启动
   │
   ▼
读取用户输入
   │
   ▼
更新游戏逻辑
   │
   ▼
执行物理计算
   │
   ▼
检测碰撞
   │
   ▼
绘制画面
   │
   └──────► 重复循环
```

Tutisella! 通过两个核心函数来组织这些操作。

```dart
startGame(
  'my-game',
  update: (game, delta) {},
  draw: (game) {},
);
```

### Update

`update` 函数负责更新游戏状态。

你可以在此函数中执行以下操作。

- 移动玩家角色。
- 处理键盘和触摸输入。
- 更新敌人的位置。
- 推进物理模拟。
- 计算得分和生命值。
- 检查游戏的胜利或失败条件。

### Draw

`draw` 函数负责绘制游戏当前的状态。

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

如果在每次绘制前不清空 Canvas，之前帧绘制的对象可能会残留在表面上。

在某些视觉效果中，也可以有意利用这种行为。

### StartGame 参数

```dart
GameLoop? startGame(
  String id, {
  required GameUpdate update,
  required GameDraw draw,
  int updatesPerSecond = 120,
  int maxStepsPerFrame = 8,
})
```

| 参数 | 说明 |
|---|---|
| `id` | 游戏表面的标识。 |
| `update` | 更新游戏逻辑的函数。 |
| `draw` | 生成游戏画面的函数。 |
| `updatesPerSecond` | 每秒目标逻辑更新次数。 |
| `maxStepsPerFrame` | 单帧画面中可执行的最大更新次数。 |

`updatesPerSecond` 的值必须在 1 到 240 之间，`maxStepsPerFrame` 的值必须在 1 到 30 之间。

当使用无效配置或找不到 Canvas 元素时，`startGame()` 可能会返回 `null`。

[查看源代码 | 游戏循环](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_web.dart)

## 5. Delta Time 与 FPS

在游戏编程中，一个常见错误是将移动量直接与渲染的帧数绑定。

请看以下代码。

```dart
double playerX = 0;

draw: (game) {
  playerX += 5;
},
```

玩家在每个绘制帧都会移动 5 个单位。

| FPS | 每秒移动距离 |
|---|---|
| 30 FPS | 150 单位 |
| 60 FPS | 300 单位 |
| 120 FPS | 600 单位 |

在这种情况下，游戏在拥有不同刷新率的设备上会以不同的速度运行。

为了解决这个问题，我们可以使用基于时间的移动计算。

```dart
double playerX = 0;
double speed = 300;

update: (game, delta) {
  playerX += speed * delta;
},
```

这里使用的数学关系非常简单。

```text
距离 = 速度 × 时间
```

`speed` 变量表示我们希望每秒移动的距离，而 `delta` 表示该更新步长持续的秒数。

### Tutisella! 中的固定时间步长

Tutisella! 在游戏循环中采用 **Fixed Timestep**，即固定时间步长的方法。

在默认配置下，目标是每秒执行 120 次逻辑更新。

```text
delta = 1 / 120

delta ≈ 0.008333 秒
```

在一个渲染帧中可以执行多次 `update` 操作。

```text
60 FPS 渲染
120 次更新/秒

帧 1 → Update → Update → Draw
帧 2 → Update → Update → Draw
帧 3 → Update → Update → Draw
```

该示意图表示理想的时间条件。实际更新次数取决于浏览器调度与系统性能。

为防止在长时间延迟时累积的更新失控运行，Tutisella! 会限制单帧内处理的时间和更新次数。

渲染帧的调度通过浏览器的 `requestAnimationFrame()` 机制完成。

[查看源代码 | 固定时间步长算法](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/animation/game_web.dart#L255-L283)

[MDN | requestAnimationFrame](https://developer.mozilla.org/en-US/docs/Web/API/Window/requestAnimationFrame)

## 6. GameLoop 类

我们在 `update` 和 `draw` 函数中使用的 `game` 参数是一个 `GameLoop` 对象。

```dart
update: (GameLoop game, double delta) {
  // ...
},
```

通过该对象，我们可以访问游戏的运行状态、时间信息以及用户输入。

| 属性 | 类型 | 说明 |
|---|---|---|
| `canvas` | `GameCanvas` | 游戏的绘图表面。 |
| `isRunning` | `bool` | 游戏循环的运行状态。 |
| `fps` | `double` | 平滑后的帧率估算值。 |
| `elapsed` | `double` | 模拟中经过的总时间。 |
| `delta` | `double` | 上一渲染帧与当前帧之间经过的时间。 |
| `pointerX` | `double` | 指针的水平坐标。 |
| `pointerY` | `double` | 指针的垂直坐标。 |
| `pointerDown` | `bool` | 指针是否处于按下状态。 |
| `keyDown()` | `bool` | 指定按键是否处于按下状态。 |

例如，我们可以将游戏的 FPS 和时间信息打印到屏幕上。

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
    '时间: ${game.elapsed.toStringAsFixed(1)}',
    20,
    60,
  );
},
```

> 传递给 `update` 函数的 `delta` 与 `game.delta` 代表不同的值。在移动和物理计算中，你应当使用传递给 `update` 函数的固定时间步长。

[查看源代码 | GameLoop 与 GameCanvas](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_types.dart)

## 7. 使用 GameCanvas 进行绘图

`GameCanvas` 是 Tutisella! 中执行二维绘图操作的类。

```dart
final canvas = game.canvas;
```

### 清空背景

```dart
canvas.clear('#171717');
```

你也可以不传入任何颜色来清空表面。

```dart
canvas.clear();
```

### 绘制矩形

```dart
canvas.rectangle(
  100,
  150,
  200,
  80,
  color: '#2196F3',
);
```

参数依次代表 `x`、`y`、宽度和高度。

绘制矩形时，坐标指定的是左上角的位置。

### 绘制圆形

```dart
canvas.circle(
  400,
  300,
  50,
  color: '#FF9800',
);
```

参数依次代表圆心坐标和半径。

### 绘制线条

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

前两个值指定起点，后两个值指定终点。

### 绘制文本

```dart
canvas.text(
  '得分: 150',
  20,
  40,
  color: '#FFFFFF',
  font: 'bold 24px Arial',
);
```

### 读取绘图表面尺寸

```dart
final width = canvas.width;
final height = canvas.height;
```

这样你就可以定位绘图内容，而不必依赖特定的固定分辨率。

```dart
canvas.circle(
  canvas.width / 2,
  canvas.height / 2,
  30,
  color: '#40E0D0',
);
```

### 变换操作

GameCanvas 还支持以下变换方法。

| 方法 | 作用 |
|---|---|
| `save()` | 保存当前的绘图状态。 |
| `restore()` | 恢复已保存的绘图状态。 |
| `translate(x, y)` | 平移坐标系的原点。 |
| `rotate(radians)` | 按弧度旋转坐标系。 |
| `scale(x, y)` | 缩放坐标系。 |
| `opacity(value)` | 设置绘图的不透明度。 |

例如，让我们创建一个持续旋转的正方形。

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

通过使用 `save()` 和 `restore()`，我们防止了变换操作影响后续的绘图内容。

## 8. 键盘控制

要通过键盘移动游戏中的角色，可以使用 `keyDown()` 方法。

```dart
double playerX = 400;
double playerY = 300;

const speed = 250.0;
```

我们在 `update` 中改变玩家的位置。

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

接着绘制玩家。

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

Tutisella! 通过浏览器的 `KeyboardEvent.code` 值来跟踪键盘输入。

| 按键 | 使用的代码 |
|---|---|
| A | `KeyA` |
| D | `KeyD` |
| W | `KeyW` |
| S | `KeyS` |
| 空格 | `Space` |
| Enter | `Enter` |
| Escape | `Escape` |
| 左方向键 | `ArrowLeft` |
| 右方向键 | `ArrowRight` |
| 上方向键 | `ArrowUp` |
| 下方向键 | `ArrowDown` |

键盘事件绑定在游戏表面上。因此，要使用键盘控制，Canvas 元素必须处于聚焦状态。

点击或触摸游戏表面会自动使其获得焦点。

如果需要，你也可以通过编程方式赋予焦点。

```dart
State('my-game').focus();
```

### 将玩家限制在游戏区域内

为了防止玩家移出屏幕，可以使用 Dart 的 `clamp()` 方法。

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

这样一来，整个玩家对象都会被限制在游戏表面的边界之内。

## 9. 鼠标与触摸屏控制

Tutisella! 通过 Pointer Events 机制来管理鼠标、触摸屏和触控笔等指针设备。

```dart
update: (game, delta) {
  if (game.pointerDown) {
    playerX = game.pointerX;
    playerY = game.pointerY;
  }
},
```

在此示例中，当用户按下鼠标按钮或触摸屏幕时，玩家会移动到对应坐标。

| 属性 | 说明 |
|---|---|
| `pointerX` | 指针在游戏表面上的水平位置 |
| `pointerY` | 指针在游戏表面上的垂直位置 |
| `pointerDown` | 指针是否处于按下状态 |

Tutisella! 会将指针坐标转换为 Canvas 的实际绘图分辨率。

例如，假设一个宽度为 800 像素的游戏表面通过 CSS 以 400 像素的宽度显示。

当用户触摸显示区域的水平中心时，`pointerX` 的值大约会是 `400`。

因此，你无需针对不同屏幕尺寸额外手动执行坐标转换。

[查看源代码 | 键盘与指针管理](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/animation/game_web.dart#L167-L253)

## 10. 物理系统

Tutisella! 提供了一套物理系统，能够在二维游戏对象之间执行运动、重力、摩擦、弹跳和碰撞计算。

该系统的核心包含两个基础类。

- `PhysicsWorld`
- `PhysicsBody`

### PhysicsWorld

`PhysicsWorld` 表示包含物理对象的模拟环境。

```dart
final world = PhysicsWorld(
  gravityX: 0,
  gravityY: 980,
  collisionIterations: 3,
);
```

| 参数 | 默认值 | 说明 |
|---|---|---|
| `gravityX` | `0` | 水平重力加速度 |
| `gravityY` | `980` | 垂直重力加速度 |
| `collisionIterations` | `3` | 碰撞求解迭代次数 |
| `onCollision` | `null` | 发生碰撞时调用的函数 |

### PhysicsBody

`PhysicsBody` 表示参与物理模拟的对象。

让我们创建一个矩形对象。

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

要创建圆形对象，可以使用 `PhysicsBody.circle()` 构造函数。

```dart
final ball = PhysicsBody.circle(
  id: 'ball',
  x: 400,
  y: 100,
  radius: 25,
  bounce: 0.8,
);
```

在物理对象中，`x` 和 `y` 值代表对象的中心点。这一细节在绘制矩形时尤为重要。

### 物理对象的属性

| 属性 | 说明 |
|---|---|
| `x`, `y` | 对象的中心坐标 |
| `width`, `height` | 对象的尺寸 |
| `velocityX`, `velocityY` | 水平与垂直速度 |
| `accelerationX`, `accelerationY` | 水平与垂直加速度 |
| `mass` | 对象的质量 |
| `gravity` | 决定重力对对象影响的乘数 |
| `bounce` | 碰撞后的弹跳系数 |
| `friction` | 接触时的摩擦系数 |
| `drag` | 运动阻力 |
| `fixed` | 阻止物理计算移动该对象。 |
| `solid` | 控制是否对碰撞应用物理响应。 |
| `speed` | 对象的瞬时速度大小 |
| `left`, `right` | 对象的水平边界 |
| `top`, `bottom` | 对象的垂直边界 |

### 向物理世界添加对象

```dart
world.add(player);
world.add(ball);
```

要执行对象的物理更新，你必须在游戏循环中调用 `step()` 方法。

```dart
update: (game, delta) {
  world.step(delta);
},
```

要显示物理对象，可以使用 `GameCanvas.body()` 方法。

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

物理系统负责计算对象的位置，而这些对象以何种颜色和方式呈现则由绘制函数决定。

## 11. 重力与碰撞

让我们创建一个简单的物理模拟。

我们的目标是创建一个在重力作用下向下掉落并在撞击地面时弹跳的球。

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

我们可以在页面启动时调用该函数。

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

`addBounds()` 方法会在物理世界周围添加四个固定边界对象。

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

当球到达地面时，物理系统会检测到碰撞，并根据弹跳系数更新其速度。

### 监听碰撞

```dart
final world = PhysicsWorld(
  onCollision: (collision) {
    print(collision.first.id);
    print(collision.second.id);
  },
);
```

`PhysicsCollision` 对象包含以下信息。

| 属性 | 说明 |
|---|---|
| `first` | 参与碰撞的第一个对象 |
| `second` | 参与碰撞的第二个对象 |
| `normalX` | 接触法线的水平分量 |
| `normalY` | 接触法线的垂直分量 |
| `depth` | 对象彼此穿透的深度 |

Tutisella! 的物理系统支持以下形状组合。

- 矩形 - 矩形
- 圆形 - 圆形
- 圆形 - 矩形

当前的物理系统基于轴对齐矩形工作，不计算旋转多边形的物理碰撞。

### Solid 与 Fixed 之间的区别

```dart
final platform = PhysicsBody(
  x: 400,
  y: 550,
  width: 300,
  height: 30,
  fixed: true,
);
```

`fixed: true` 可以让我们创建一个不会因物理受力而移动的平台。

```dart
final coin = PhysicsBody.circle(
  x: 300,
  y: 200,
  radius: 15,
  gravity: 0,
  solid: false,
);
```

使用 `solid: false` 时，可以检测到接触，但会阻止对象在物理上彼此推开。

该属性非常适合用于创建可收集物品、检查点和触发区域。

> 持续相互接触的对象可能会在多个物理步长中连续触发碰撞通知。在计分操作中，应当防止同一对象被重复计数。

[查看源代码 | 物理系统](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/physics.dart)

[MDN | 二维碰撞检测](https://developer.mozilla.org/en-US/docs/Games/Techniques/2D_collision_detection)

## 12. 控制物理对象

`PhysicsBody` 类提供了多种方法，用于以编程方式管理对象。

### 改变对象的位置

```dart
player.moveTo(400, 300);
```

### 为对象设置速度

```dart
player.setVelocity(200, 0);
```

### 向当前速度叠加增量

```dart
player.push(0, -350);
```

该操作会产生一个向上的瞬时速度变化，例如可用于角色跳跃。

### 施加力

```dart
player.applyForce(500, 0);
```

`applyForce()` 会根据对象的质量将施加的力转换为加速度。

```text
加速度 = 力 / 质量
```

物理系统会在每次 `step()` 操作后重置累积的加速度值。如果你希望施加持续的力，需要在 `update` 中重复执行相应操作。

### 停止对象

```dart
player.stop();
```

该操作会将当前的速度和加速度清零。如果启用了重力，对象在下一个物理步长中仍可能再次开始移动。

### 查找指定点上的对象

```dart
final selected = world.bodyAt(
  game.pointerX,
  game.pointerY,
);
```

你还可以检查某个对象是否包含指定坐标。

```dart
if (player.contains(game.pointerX, game.pointerY)) {
  print('指针在玩家上方。');
}
```

## 13. 使用 ParticleEmitter 制作粒子效果

在游戏中，常使用粒子系统来创建爆炸、火花、彩带等视觉效果。

Tutisella! 为此提供了 `ParticleEmitter` 类。

```dart
final particles = ParticleEmitter(
  capacity: 1000,
);
```

`capacity` 决定了同一时间可以处于活跃状态的最大粒子数量。

### 生成粒子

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

| 参数 | 说明 |
|---|---|
| `x`, `y` | 粒子的初始位置 |
| `count` | 要生成的粒子数量 |
| `speed` | 初始速度上限 |
| `direction` | 发射方向（以度为单位） |
| `spread` | 扩散角度（以度为单位） |
| `gravity` | 垂直加速度 |
| `lifetime` | 粒子生命周期上限（以秒为单位） |
| `size` | 粒子尺寸上限 |
| `colors` | 可用的颜色列表 |

为了使粒子能够移动和显示，你必须分别调用 `update` 和 `draw` 方法。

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

### 预设爆炸效果

```dart
particles.explosion(
  400,
  300,
  count: 100,
);
```

### 预设彩带效果

```dart
particles.confetti(
  400,
  300,
  count: 80,
);
```

### 清除粒子

```dart
particles.clear();
```

Tutisella! 会将生命周期结束的粒子保存在对象池中，以便后续重复使用。

这种方法称为 **Object Pooling**（对象池），有助于减少因持续创建新对象而产生的内存开销。

[查看源代码 | ParticleEmitter](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/particles.dart)

## 14. 暂停与管理游戏

你可以通过 `getGame()` 函数访问已启动的游戏循环。

```dart
final game = getGame('my-game');
```

如果找不到对应标识的游戏，将返回 `null`。

### 暂停

```dart
game?.pause();
```

### 继续

```dart
game?.resume();
```

### 完全停止

```dart
game?.stop();
```

或者，你也可以通过游戏标识将其停止。

```dart
stopGame('my-game');
```

### 停止所有游戏

```dart
stopAllGames();
```

通过 `pause()` 暂停的游戏可以通过 `resume()` 恢复运行。而 `stop()` 会终止游戏循环并移除相关的事件监听器。要重新启动已停止的游戏，必须再次调用 `startGame()`。

我们可以将这些操作绑定到普通的 Block 组件上。

```dart
Block.button(
  text: '暂停',
  onClick: (_) {
    getGame('my-game')?.pause();
  },
)
```

```dart
Block.button(
  text: '继续',
  onClick: (_) {
    getGame('my-game')?.resume();

    State('my-game').focus();
  },
)
```

当使用相同的游戏标识启动新游戏时，Tutisella! 会停止先前的循环。

此外，在应用内切换页面时，它还会自动清理当前的游戏循环。

## 15. 实战示例：捕光

让我们利用目前学到的功能来开发一个小游戏。

我们的游戏规则如下。

- 玩家控制屏幕底部的平台。
- 尝试接住从上方落下的光球。
- 每接住一个光球得 1 分。
- 每漏掉一个光球损失 1 点生命值。
- 随着得分增加，光球的初始下落速度会加快。
- 玩家共有 3 点生命值。
- 每次成功接住时都会生成粒子效果。

你可以直接在 `app.dart` 中使用以下代码。

```dart
import 'dart:math';

import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',

    pageStarted: startRound,

    builder: (_) => [
      Block.h1('捕光'),

      Block.p(
        '使用方向键移动，或在屏幕上拖动手指。',
      ),

      Block.gameSurface(
        id: 'arena',
        width: 640,
        height: 360,
      ),

      Block.button(
        text: '重置',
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
        '得分: $score',
        20,
        28,
      );

      canvas.text(
        '生命: $lives',
        550,
        28,
      );

      if (lives == 0) {
        canvas.text(
          '游戏结束！得分: $score',
          215,
          180,
          font: '22px sans-serif',
        );

        game.pause();

        return;
      }

      if (!started) {
        canvas.text(
          '点击屏幕或按空格键开始。',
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

### 游戏的工作原理

玩家控制的平台被定义为 `fixed: true`。

```dart
final paddle = PhysicsBody(
  x: 320,
  y: 326,
  width: 100,
  height: 16,
  fixed: true,
);
```

这样平台就不会受重力影响。我们根据键盘和指针输入自行更改它的位置。

而光球则使用了 `solid: false`。

```dart
solid: false,
```

此属性让我们能够检测到光球与平台的接触，同时防止产生物理弹跳。

由于物理世界中只有两个对象，因此发生的每次碰撞都代表成功接住光球。

```dart
onCollision: (_) {
  score++;

  drop();
},
```

通过 `drop()` 函数，我们将光球移动到新的起始位置。

```dart
light.moveTo(
  16 + random.nextDouble() * 608,
  56,
);
```

随着玩家得分的增加，我们提高了光球的初始速度。

```dart
light.velocityY = 60.0 + min(score, 10) * 8;
```

通过这一计算，可以得到以下速度值。

| 得分 | 初始速度 |
|---|---|
| 0 | 60 |
| 1 | 68 |
| 5 | 100 |
| 10 | 140 |
| 20 | 140 |

`min()` 函数限制了速度增长。这样可以防止游戏在后期变得过快而无法控制。

最后，当光球完全超出游戏区域底部时，我们会减少玩家的生命值。

```dart
if (light.top > game.canvas.height) {
  lives--;

  drop();
}
```

当生命值降为零时，屏幕上会绘制游戏结束提示信息，并暂停游戏循环。

重置按钮会再次调用 `startRound()` 函数，创建新的游戏状态。

## 16. 游戏开发中的性能

在实时游戏中，每秒可能会执行数百次计算和绘图操作。

因此，在普通网页应用中开销很小的某些操作，在游戏循环中可能会引发严重的性能问题。

### 避免在每一帧创建新对象

以下用法会在每次更新步长中创建一个新对象。

```dart
update: (game, delta) {
  final player = PhysicsBody(
    x: 100,
    y: 100,
  );
},
```

更合理的做法是在游戏循环外部创建对象，并在循环内更新其当前值。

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

### 不要在每一帧调用 setState

```dart
update: (game, delta) {
  setState();
},
```

这种用法会导致整个页面被不必要地重新评估。

游戏内持续变化的对象应当通过 `GameCanvas` 进行绘制。

至于位于普通 Block 组件中的得分或背包等信息，则仅在其数值发生变化时再行更新。

### 限制物理计算量

随着添加到物理世界中的对象数量增加，碰撞计算的开销也会随之上升。

Tutisella! 在确定碰撞候选对象时，会按对象的水平边界进行排序，并在早期阶段剔除不可能发生碰撞的部分对象对。

尽管如此，及时从物理世界中移除不再使用的对象仍然十分重要。

```dart
world.remove(enemy);
```

要移除所有对象，可以使用以下方法。

```dart
world.clear();
```

### 根据需求设定更新频率

```dart
startGame(
  'my-game',
  updatesPerSecond: 60,
  maxStepsPerFrame: 5,

  update: (game, delta) {
    world.step(delta);
  },

  draw: (game) {
    // 绘图
  },
);
```

更高的更新频率可以改善高速移动对象的物理模拟效果，但代价是处理器开销增加。

Tutisella! 当前的 `PhysicsWorld.step()` 实现将单次物理步长上限设为 `1 / 30` 秒。在基于物理的游戏中确定更新频率时，应当考虑这一限制。

### 与服务器共享游戏状态

如果你正在开发联机游戏或排行榜，请记住客户端发送的得分可能会被用户篡改。

```dart
await Client.send(
  '/api/game/score',
  {
    'score': score,
  },
);
```

该请求仅向服务器传递客户端上报的得分，并不能证明该得分确实是按照游戏规则获得的。

在竞技类游戏中，你应当在服务器端构建额外机制，以可靠地验证关键游戏规则、得分和奖励。

## 17. 源代码

Tutisella! 的游戏系统主要位于 `lib/src/utils/animation/` 目录中。

| 源文件 | 职责 |
|---|---|
| [game_surface.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_surface.dart) | 创建 HTML Canvas 元素 |
| [game_types.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_types.dart) | GameLoop、GameCanvas 与事件类型 |
| [game_web.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_web.dart) | 游戏循环、绘图与用户输入 |
| [physics.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/physics.dart) | 物理模拟与碰撞计算 |
| [particles.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/particles.dart) | 粒子系统与对象池 |
| [animation_server.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/animation_server.dart) | 服务器端环境中的游戏与动画对应实现 |

## 总结

使用 Tutisella! 开发游戏时，基本可以遵循以下工作流程。

1. 使用 `Block.gameSurface()` 创建游戏表面。
2. 在 `pageStarted` 中准备游戏对象。
3. 使用 `startGame()` 启动游戏循环。
4. 在 `update` 中处理用户输入和游戏逻辑。
5. 如果使用物理效果，通过 `PhysicsWorld.step()` 推进模拟。
6. 在 `draw` 中通过 `GameCanvas` 绘制游戏世界。
7. 根据需要使用 `ParticleEmitter` 创建视觉效果。
8. 使用 `pause()`、`resume()` 和 `stop()` 方法管理游戏循环。

利用这些机制，你可以开发平台跳跃游戏、反应类游戏、物理益智游戏、教学模拟以及各种二维浏览器游戏。