# 动画类

当用户注意到界面发生变化时，平滑过渡而非突然切换会带来既美观又清晰的体验。展开的菜单、淡出的提示框或滑入的卡片都是很好的例子。

Tutisella! 使用浏览器自身的动画系统来实现这类动态效果，无需任何额外的库。整个动画系统由两层构成。

| 层级 | 何时使用？ |
|---|---|
| 动画块 | 当某个值发生变化时，希望界面平滑过渡。 |
| `animate()` 函数 | 当你希望亲自逐帧移动某个块时。 |

这两层都使用 `Motion` 类。我们先来认识它。

> 粒子效果和物理效果将在[游戏开发](/docs/game)章节中介绍。本页专注于界面动画。

## 1. Motion 类

`Motion` 决定了动画持续的时间以及如何加速和减速。

```dart
const Motion(
  duration: Duration(milliseconds: 300),
  easing: 'ease-in-out',
)
```

| 参数 | 类型 | 说明 |
|---|---|---|
| `duration` | `Duration` | 动画的持续时间。默认为 300 毫秒。 |
| `easing` | `String` | 缓动曲线。可以是任意 CSS 曲线。 |

### 预设动画

在大多数情况下，你无需自己编写曲线。

| 动画 | 持续时间 | 说明 |
|---|---|---|
| `Motion()` | 300 ms | 开头和结尾都平滑的通用过渡。 |
| `Motion.linear()` | 300 ms | 以恒定速度进行。 |
| `Motion.smooth()` | 300 ms | 与 `Motion()` 相同。 |
| `Motion.fast()` | 200 ms | 快速开始，平滑结束。 |
| `Motion.easeIn()` | 300 ms | 缓慢开始。 |
| `Motion.easeOut()` | 300 ms | 缓慢结束。 |
| `Motion.spring()` | 约 700 ms | 像弹簧一样轻微晃动后停止。 |
| `Motion.elastic()` | 约 700 ms | 强烈的弹簧效果。 |
| `Motion.bounce()` | 约 750 ms | 弹跳后停止。 |

你可以修改预设动画的持续时间。

```dart
Motion.fast(duration: Duration(milliseconds: 120))
```

### 弹簧、弹性与弹跳

这三种动画接收速度和力度，而不是持续时间。

```dart
Motion.spring(speed: 1.5, bounce: 0.5)
Motion.elastic(speed: 1)
Motion.bounce(speed: 1, strength: 0.8)
```

| 参数 | 范围 | 说明 |
|---|---|---|
| `speed` | 0.1 到 10 | 数值越大，动画时间越短。 |
| `bounce` | 0 到 1 | 决定弹簧晃动的幅度。 |
| `strength` | 0 到 1 | 决定弹跳的强度。 |

超出范围的值会自动被限制在有效区间内。

### 自定义曲线

你可以直接传入 CSS 曲线。

```dart
Motion.custom(
  easing: 'cubic-bezier(0.2, 0, 0, 1)',
  duration: Duration(milliseconds: 400),
)
```

你也可以将曲线定义为 Dart 函数。`Motion.sampled` 会按一定间隔采样你的函数，并将其转换为浏览器可识别的曲线。

```dart
Motion.sampled(
  duration: Duration(milliseconds: 500),
  curve: (t) => t * t,
)
```

`t` 表示动画的进度，取值在 0 到 1 之间。`samples` 参数决定采样点数，默认为 48，并限制在 2 到 120 之间。

## 2. 动画块

这是最简单的方法。你只需修改一个值，Tutisella! 会自动完成过渡。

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
              content: .h1('你好！'),
            ),
            .button(
              text: '显示 / 隐藏',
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

点击按钮时，`visible` 的值会改变，`setState()` 会重新计算界面。标题不会突然消失，而是在 300 毫秒内逐渐淡出。

动画块会用一个 `div` 包裹其内容，并为对应的 CSS 属性定义过渡效果。因此，你可以在这些块中放入任意其他块。

### 通用参数

所有动画块都有一些通用参数。

| 参数 | 说明 |
|---|---|
| `id` | 块的标识符。可选。 |
| `content` | 需要应用动画的内容。必填。 |
| `motion` | 过渡的持续时间和曲线。默认值为 `Motion()`。 |

### 块列表

| 块 | 修改的属性 | 专属参数 |
|---|---|---|
| `animatedOpacity` | 不透明度 | `opacity`（0 到 1 之间） |
| `animatedScale` | 缩放 | `scale`、`origin` |
| `animatedRotation` | 旋转 | `turns`（完整圈数）、`origin` |
| `animatedSlide` | 位移 | `x`、`y`（像素） |
| `animatedPadding` | 内边距 | `padding`、`top`、`right`、`bottom`、`left` |
| `animatedContainer` | 多种 CSS 属性 | `decoration`、`properties` |
| `animatedPositioned` | 位置与尺寸 | `left`、`right`、`top`、`bottom`、`width`、`height` |
| `animatedAlign` | 对齐方式 | `x`、`y`（-1 到 1 之间）、`decoration` |
| `animatedSwitcher` | 内容切换 | `switchKey` |
| `animatedSize` | 尺寸 | `animateWidth` |
| `animatedCrossFade` | 两个内容之间的切换 | `showSecond`、`first`、`second` |

以下是一些示例。

```dart
.animatedScale(
  scale: hovered ? 1.2 : 1,
  motion: Motion.spring(),
  content: .p('放大我'),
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
  content: .p('从下方滑入'),
)
```

`turns` 的值表示完整旋转的圈数。0.5 表示半圈，即 180 度。

### animatedContainer

该块接收一个 `Decoration`，并平滑过渡发生变化的 CSS 属性。

```dart
.animatedContainer(
  decoration: Decoration(
    width: .px(selected ? 200 : 100),
    height: .px(100),
    backgroundColor: selected ? Colors.turquoise : Color(0x444444),
  ),
  motion: Motion.smooth(),
  content: .p('方块'),
)
```

默认情况下，会监听宽度、高度、颜色、边框、阴影、间距、不透明度和变换属性。如果你只想监听特定属性，请使用 `properties` 参数。

```dart
.animatedContainer(
  properties: ['background-color'],
  decoration: Decoration(
    backgroundColor: active ? Colors.turquoise : Color(0x444444),
  ),
  content: .p('仅颜色过渡'),
)
```

### animatedAlign

`x` 和 `y` 的值在 -1 到 1 之间。`(-1, -1)` 表示左上角，`(0, 0)` 表示中心，`(1, 1)` 表示右下角。

```dart
.animatedAlign(
  x: right ? 1 : -1,
  y: 0,
  decoration: Decoration(
    width: .px(300),
    height: .px(80),
  ),
  content: .p('圆点'),
)
```

## 3. 为内容切换添加动画

有些过渡不仅仅涉及单个数值。为此，系统提供了三个专用块。

### animatedSwitcher

当 `switchKey` 发生变化时，内容会平滑更新。

```dart
.animatedSwitcher(
  switchKey: 'sayfa-$pageIndex',
  motion: Motion.fast(),
  content: .p('第 $pageIndex 页'),
)
```

只要键保持不变，即使内容发生变化，动画也不会播放。请使用能够标识内容的值来生成键。

### animatedSize

当内容变长或变短时，尺寸不会突然跳变，而是平滑适应。默认情况下仅对高度进行动画过渡。

```dart
.animatedSize(
  motion: Motion.smooth(),
  animateWidth: false,
  content: .column(
    contents: [
      .p('标题'),
      if (expanded) .p('详细说明将在此处显示。'),
    ],
  ),
)
```

### animatedCrossFade

两个内容中一个淡出，另一个淡入。两者共享同一区域。

```dart
.animatedCrossFade(
  showSecond: loggedIn,
  first: .p('登录'),
  second: .p('欢迎！'),
  motion: Motion.smooth(),
)
```

隐藏的内容不可点击，也会对屏幕阅读器隐藏。

## 4. 使用 animate() 实现逐帧动画

动画块在两个状态之间过渡。对于更复杂的运动，请使用 `animate()` 函数。例如晃动的方块或滑入屏幕的卡片。

`animate()` 通过标识符（`id`）查找块。因此，你必须为要移动的块指定一个 `id`。

```dart
.column(
  contents: [
    .p('晃动我', id: 'kutu'),
    .button(
      text: '晃动',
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

这里无需调用 `setState()`。`animate()` 不会重建界面，而是直接驱动浏览器中已有的元素。

### MotionFrame

每一帧定义了该时刻的 CSS 属性值。

| 参数 | 类型 | 说明 |
|---|---|---|
| `styles` | `Map<String, String>` | CSS 属性及其值。必填。 |
| `offset` | `double?` | 该帧在动画中的位置。0 表示开始，1 表示结束。 |
| `easing` | `String?` | 从该帧到下一帧之间片段的缓动曲线。 |

如果未提供 `offset`，各帧将均匀分布。你至少需要提供两帧；如果少于两帧，动画将不会启动。

```dart
frames: [
  MotionFrame(offset: 0, styles: {'opacity': '0'}),
  MotionFrame(offset: 0.8, styles: {'opacity': '1'}),
  MotionFrame(offset: 1, styles: {'opacity': '1'}),
]
```

### animate() 参数

| 参数 | 默认值 | 说明 |
|---|---|---|
| `id` | 必填 | 要执行动画的块的标识符。 |
| `frames` | 必填 | `MotionFrame` 列表。 |
| `motion` | `Motion()` | 持续时间与缓动曲线。 |
| `delay` | 零 | 开始前的等待时间。 |
| `repeat` | `1` | 重复次数。`0` 表示无限重复。 |
| `direction` | `normal` | 动画方向。 |
| `keepEnd` | `false` | 若为 `true`，动画结束后停留在最后一帧。 |
| `respectReducedMotion` | `true` | 如果用户开启了减少动态效果偏好，则跳过动画。 |

### 方向

| 值 | 含义 |
|---|---|
| `MotionDirection.normal` | 从头到尾。 |
| `MotionDirection.reverse` | 从尾到头。 |
| `MotionDirection.alternate` | 正向和反向交替进行。 |
| `MotionDirection.alternateReverse` | 先反向，再正向。 |

一个持续呼吸缩放的方块可以这样编写。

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

### 动画结束后停留在最后一帧

默认情况下，动画结束后元素会恢复原状。如果希望保持在最终状态，请使用 `keepEnd: true`。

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

### 对同一个块启动新动画

当对一个块发起新的 `animate()` 调用时，该块上之前的动画会被取消。两个动画不会同时冲突。

## 5. 使用 MotionPlayer 进行控制

`animate()` 会返回一个 `MotionPlayer`。你可以将其保存下来以控制动画。由于该函数返回 `Future`，可以使用 `await` 等待。

```dart
MotionPlayer? oyuncu;

.button(
  text: '开始',
  onClick: (details) async {
    oyuncu = await animate('kutu', frames: kareler, repeat: 0);
  },
),
.button(
  text: '暂停',
  onClick: (details) => oyuncu?.pause(),
),
```

| 成员 | 说明 |
|---|---|
| `finished` | 动画结束时完成的 `Future<bool>`。正常结束返回 `true`，取消时返回 `false`。 |
| `isPlaying` | 动画当前是否正在播放。 |
| `pause()` | 暂停动画。 |
| `resume()` | 从暂停处继续播放。 |
| `reverse()` | 反转播放方向。 |
| `cancel()` | 取消动画。元素恢复原状。 |
| `finish()` | 立即跳到最后一帧。 |
| `seek(zaman)` | 跳转到指定时间。 |
| `setSpeed(hız)` | 更改播放速度。1 为正常速度，2 为两倍速度。 |

如果你想在动画结束后执行操作，只需等待 `finished` 的值即可。

```dart
final oyuncu = await animate('kutu', frames: kareler);
final bitti = await oyuncu?.finished ?? false;
if (bitti) {
  print('动画已完成。');
}
```

### 停止单个块

```dart
stopAnimation('kutu');
stopAllAnimations();
```

`stopAnimation` 会取消单个块的动画，`stopAllAnimations` 会取消页面上的所有动画。

## 6. 使用 MotionPath 沿曲线运动

`MotionPath.quadratic` 会为起点和终点之间的弧形路径生成预设帧。控制点决定曲线向哪个方向弯曲。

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

坐标以像素为单位，并相对于块当前所在的位置进行计算。你可以使用 `samples` 指定曲线的帧数，默认为 32，并限制在 2 到 120 之间。

## 7. 使用 MotionTimeline 实现顺序和并行动画

要有序地运行多个动画，可以使用 `MotionTimeline`。每个步骤都是一个用于启动动画的函数。

### 顺序执行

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

`a` 结束后 `b` 才会开始。

### 并行执行

```dart
await zaman.play(parallel: true);
```

所有步骤同时开始。

`play()` 返回一个 `Future<bool>`。如果所有步骤顺利完成，则返回 `true`；如果其中任何一个被取消或未找到目标，则返回 `false`。如果时间线已经在运行中再次调用 `play()`，会立即返回 `false`。

| 成员 | 说明 |
|---|---|
| `play({parallel})` | 启动时间线。 |
| `pause()` | 暂停正在运行的步骤。 |
| `resume()` | 继续已暂停的步骤。 |
| `cancel()` | 取消时间线及正在运行的步骤。 |

## 8. 减少动态效果偏好

部分用户由于对动态内容感到不适，会在操作系统中开启“减少动态效果”设置。Tutisella! 会尊重这一偏好。

- 开启该设置后，`animate()` 调用会无持续时间且无延迟地一次性直接应用。
- `animatedSwitcher` 和 `animatedSize` 的过渡会被跳过。

如果某个动画承载着重要信息且在任何情况下都必须可见，可以传入 `respectReducedMotion: false`。但请仅在真正必要时这样做。

## 9. 服务端与客户端

动画在浏览器中运行。

- 动画块的初始值会在服务端生成为 HTML。
- `animate()`、`stopAnimation()` 和 `stopAllAnimations()` 在服务端不会执行任何操作。`animate()` 在服务端返回 `null`。

因此，请在事件回调或 `pageStarted` 中调用 `animate()` 函数。如果在构建页面时（即在 `builder` 中）调用它，由于元素尚未存在于浏览器中，将不会产生任何效果。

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
    .h1('欢迎', id: 'baslik'),
  ],
)
```

## 10. 常见错误

**动画完全没有播放。**
请确认传递给 `animate()` 的 `id` 与块上的 `id` 一致。找不到对应标识符时不会报错，只会返回 `null`。

**动画块上看不到过渡效果。**
请确保在修改值之后调用了 `setState()`。同时检查是否修改了正确的参数，例如 `animatedOpacity` 对应 `opacity`，`animatedScale` 对应 `scale`。

**动画结束后又变回原样。**
请使用 `keepEnd: true`。

**只传了一帧，动画没有启动。**
至少需要两个 `MotionFrame`。

**运动过于生硬。**
可以尝试用 `Motion.smooth()` 或 `Motion.easeOut()` 替代 `Motion.spring()`。对于大多数界面来说，将持续时间保持在 200 到 400 毫秒之间就足够了。

**部分用户完全看不到动画。**
用户的操作系统中可能开启了减少动态效果设置。这是预期行为。
