# Animation Class

When users notice an interface changing, having the transition progress smoothly rather than happen abruptly provides both a pleasant and clear experience. An opening menu, a fading alert, or a sliding card are good examples of this.

Tutisella! uses the browser's built-in animation system for these kinds of motions. No external library is required. The entire animation system consists of two layers.

| Layer | When to use? |
|---|---|
| Animated blocks | When you want the interface to transition smoothly when a value changes. |
| The `animate()` function | When you want to animate a block frame by frame yourself. |

Both layers use the `Motion` class. Let's get to know it first.

> Particle effects and physics are covered in the [Game Development](/docs/game) section. This page focuses on interface animations.

## 1. The Motion class

`Motion` defines how long an animation will last and how it will accelerate and decelerate.

```dart
const Motion(
  duration: Duration(milliseconds: 300),
  easing: 'ease-in-out',
)
```

| Parameter | Type | Description |
|---|---|---|
| `duration` | `Duration` | Duration of the motion. Defaults to 300 milliseconds. |
| `easing` | `String` | Acceleration curve. Can be any CSS easing curve. |

### Built-in motions

In most cases, you do not need to write the curve yourself.

| Motion | Duration | Description |
|---|---|---|
| `Motion()` | 300 ms | General-purpose transition with a smooth start and end. |
| `Motion.linear()` | 300 ms | Progresses at a constant speed. |
| `Motion.smooth()` | 300 ms | Same as `Motion()`. |
| `Motion.fast()` | 200 ms | Starts fast, ends smoothly. |
| `Motion.easeIn()` | 300 ms | Starts slowly. |
| `Motion.easeOut()` | 300 ms | Ends slowly. |
| `Motion.spring()` | about 700 ms | Settles with a gentle spring-like oscillation. |
| `Motion.elastic()` | about 700 ms | A strong elastic spring motion. |
| `Motion.bounce()` | about 750 ms | Settles with a bounce. |

You can customize the duration of built-in motions.

```dart
Motion.fast(duration: Duration(milliseconds: 120))
```

### Spring, elastic, and bounce

These three motions take speed and strength instead of duration.

```dart
Motion.spring(speed: 1.5, bounce: 0.5)
Motion.elastic(speed: 1)
Motion.bounce(speed: 1, strength: 0.8)
```

| Parameter | Range | Description |
|---|---|---|
| `speed` | 0.1 to 10 | Higher values make the motion shorter. |
| `bounce` | 0 to 1 | Determines how much the spring oscillates. |
| `strength` | 0 to 1 | Determines the intensity of the bounce. |

Values outside the range are automatically clamped.

### Writing your own curve

You can pass a CSS easing curve directly.

```dart
Motion.custom(
  easing: 'cubic-bezier(0.2, 0, 0, 1)',
  duration: Duration(milliseconds: 400),
)
```

You can also define the curve as a Dart function. `Motion.sampled` samples your function at regular intervals and converts it into a curve the browser understands.

```dart
Motion.sampled(
  duration: Duration(milliseconds: 500),
  curve: (t) => t * t,
)
```

`t` is the progress of the motion, taking values between 0 and 1. The `samples` parameter sets the number of samples. The default is 48 and is clamped between 2 and 120.

## 2. Animated blocks

This is the easiest method. You change a value, and Tutisella! handles the transition automatically.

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
              content: .h1('Hello!'),
            ),
            .button(
              text: 'Show / Hide',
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

When the button is clicked, the `visible` value changes and `setState()` re-evaluates the interface. The heading does not disappear abruptly; it fades out over 300 milliseconds.

Animated blocks wrap their content in a `div` and define a transition on the corresponding CSS property. Because of this, you can place any other block you want inside them.

### Common parameters

All animated blocks share common parameters.

| Parameter | Description |
|---|---|
| `id` | The block's identifier. Optional. |
| `content` | The content to animate. Required. |
| `motion` | The duration and curve of the transition. Defaults to `Motion()`. |

### Block list

| Block | Property animated | Specific parameters |
|---|---|---|
| `animatedOpacity` | Opacity | `opacity` (between 0 and 1) |
| `animatedScale` | Scale | `scale`, `origin` |
| `animatedRotation` | Rotation | `turns` (number of full turns), `origin` |
| `animatedSlide` | Slide | `x`, `y` (pixels) |
| `animatedPadding` | Padding | `padding`, `top`, `right`, `bottom`, `left` |
| `animatedContainer` | Multiple CSS properties | `decoration`, `properties` |
| `animatedPositioned` | Position and size | `left`, `right`, `top`, `bottom`, `width`, `height` |
| `animatedAlign` | Alignment | `x`, `y` (between -1 and 1), `decoration` |
| `animatedSwitcher` | Content swap | `switchKey` |
| `animatedSize` | Size | `animateWidth` |
| `animatedCrossFade` | Transition between two contents | `showSecond`, `first`, `second` |

Here are some examples.

```dart
.animatedScale(
  scale: hovered ? 1.2 : 1,
  motion: Motion.spring(),
  content: .p('Scale me up'),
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
  content: .p('Slides in from below'),
)
```

The `turns` value represents the number of full rotations. 0.5 means a half turn, or 180 degrees.

### animatedContainer

This block takes a `Decoration` and smoothly transitions changing CSS properties.

```dart
.animatedContainer(
  decoration: Decoration(
    width: .px(selected ? 200 : 100),
    height: .px(100),
    backgroundColor: selected ? Colors.turquoise : Color(0x444444),
  ),
  motion: Motion.smooth(),
  content: .p('Box'),
)
```

By default, width, height, colors, border, shadow, spacing, opacity, and transform properties are tracked. If you want to track only specific properties, use the `properties` parameter.

```dart
.animatedContainer(
  properties: ['background-color'],
  decoration: Decoration(
    backgroundColor: active ? Colors.turquoise : Color(0x444444),
  ),
  content: .p('Color transition only'),
)
```

### animatedAlign

The `x` and `y` values range from -1 to 1. `(-1, -1)` is the top-left corner, `(0, 0)` is the center, and `(1, 1)` is the bottom-right corner.

```dart
.animatedAlign(
  x: right ? 1 : -1,
  y: 0,
  decoration: Decoration(
    width: .px(300),
    height: .px(80),
  ),
  content: .p('Dot'),
)
```

## 3. Animating content changes

Some transitions involve more than a single value. There are three specialized blocks for this.

### animatedSwitcher

The content updates smoothly whenever `switchKey` changes.

```dart
.animatedSwitcher(
  switchKey: 'page-$pageIndex',
  motion: Motion.fast(),
  content: .p('Page $pageIndex'),
)
```

As long as the key remains the same, no animation plays even if the content changes. Generate the key from a value that identifies the content.

### animatedSize

When content grows or shrinks, the size adjusts smoothly instead of jumping abruptly. By default, only the height is animated.

```dart
.animatedSize(
  motion: Motion.smooth(),
  animateWidth: false,
  content: .column(
    contents: [
      .p('Title'),
      if (expanded) .p('Detailed description appears here.'),
    ],
  ),
)
```

### animatedCrossFade

One content fades out while the other fades in. Both share the same space.

```dart
.animatedCrossFade(
  showSecond: loggedIn,
  first: .p('Sign in'),
  second: .p('Welcome!'),
  motion: Motion.smooth(),
)
```

The hidden content cannot be clicked and is also hidden from screen readers.

## 4. Frame-by-frame motion with animate()

Animated blocks transition between two states. For more complex motions, use the `animate()` function, such as a shaking box or a card gliding onto the screen.

`animate()` locates a block by its identifier (`id`). Therefore, you must assign an `id` to the block you want to animate.

```dart
.column(
  contents: [
    .p('Shake me', id: 'kutu'),
    .button(
      text: 'Shake',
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

You do not need to call `setState()` here. `animate()` does not rebuild the interface; it animates the existing element directly in the browser.

### MotionFrame

Each frame defines the CSS values at that point in time.

| Parameter | Type | Description |
|---|---|---|
| `styles` | `Map<String, String>` | CSS properties and values. Required. |
| `offset` | `double?` | Position of the frame within the motion. 0 is the start, 1 is the end. |
| `easing` | `String?` | Easing curve for the segment following this frame. |

If `offset` is omitted, the frames are distributed evenly. You must provide at least two frames; if you provide fewer, the animation will not start.

```dart
frames: [
  MotionFrame(offset: 0, styles: {'opacity': '0'}),
  MotionFrame(offset: 0.8, styles: {'opacity': '1'}),
  MotionFrame(offset: 1, styles: {'opacity': '1'}),
]
```

### animate() parameters

| Parameter | Default | Description |
|---|---|---|
| `id` | required | Identifier of the block to animate. |
| `frames` | required | List of `MotionFrame` objects. |
| `motion` | `Motion()` | Duration and easing curve. |
| `delay` | zero | Wait time before starting. |
| `repeat` | `1` | Repeat count. `0` means infinite repeats. |
| `direction` | `normal` | Direction of the motion. |
| `keepEnd` | `false` | If `true`, stays on the final frame when the motion ends. |
| `respectReducedMotion` | `true` | Skips the animation if the user prefers reduced motion. |

### Direction

| Value | Meaning |
|---|---|
| `MotionDirection.normal` | From start to end. |
| `MotionDirection.reverse` | From end to start. |
| `MotionDirection.alternate` | Forward and backward alternately. |
| `MotionDirection.alternateReverse` | Backward first, then forward. |

A box that breathes infinitely is written like this.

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

### Staying on the final frame when finished

By default, the element returns to its original state when the motion finishes. If you want it to remain in its final state, use `keepEnd: true`.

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

### New animation on the same block

When a new `animate()` call is made on a block, the previous animation on that block is cancelled. Two animations will not conflict at the same time.

## 5. Controlling with MotionPlayer

`animate()` returns a `MotionPlayer`. You can store it to control the animation. Since the function returns a `Future`, await it with `await`.

```dart
MotionPlayer? oyuncu;

.button(
  text: 'Start',
  onClick: (details) async {
    oyuncu = await animate('kutu', frames: kareler, repeat: 0);
  },
),
.button(
  text: 'Pause',
  onClick: (details) => oyuncu?.pause(),
),
```

| Member | Description |
|---|---|
| `finished` | A `Future<bool>` that completes when the animation ends. Returns `true` on normal completion, `false` if cancelled. |
| `isPlaying` | Whether the animation is currently playing. |
| `pause()` | Pauses playback. |
| `resume()` | Resumes from where it left off. |
| `reverse()` | Reverses the direction. |
| `cancel()` | Cancels the animation. The element returns to its original state. |
| `finish()` | Jumps immediately to the final frame. |
| `seek(time)` | Jumps to the specified point in time. |
| `setSpeed(speed)` | Changes the playback speed. 1 is normal, 2 is double speed. |

If you want to run something when an animation finishes, simply await the `finished` value.

```dart
final oyuncu = await animate('kutu', frames: kareler);
final bitti = await oyuncu?.finished ?? false;
if (bitti) {
  print('Animation completed.');
}
```

### Stopping a single block

```dart
stopAnimation('kutu');
stopAllAnimations();
```

`stopAnimation` cancels the animation on a single block, while `stopAllAnimations` cancels all animations on the page.

## 6. Moving along a curve with MotionPath

`MotionPath.quadratic` generates ready-made frames for a curved path between a start point and an end point. The control point determines which way the curve bends.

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

Coordinates are in pixels and are calculated relative to the block's current position. You can set the number of frames along the curve with `samples`. The default is 32 and is clamped between 2 and 120.

## 7. Sequential and parallel motion with MotionTimeline

Use `MotionTimeline` to coordinate multiple animations cleanly. Each step is a function that starts an animation.

### Sequential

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

`b` starts once `a` finishes.

### Parallel

```dart
await zaman.play(parallel: true);
```

All steps start at the same time.

`play()` returns a `Future<bool>`. It returns `true` if all steps complete uninterrupted, and `false` if any step is cancelled or cannot be found. If you call `play()` again while the timeline is already running, it immediately returns `false`.

| Member | Description |
|---|---|
| `play({parallel})` | Starts the timeline. |
| `pause()` | Pauses running steps. |
| `resume()` | Resumes paused steps. |
| `cancel()` | Cancels the timeline and any running steps. |

## 8. Reduced motion preference

Some users enable the "reduce motion" setting in their operating system because animated content causes them discomfort. Tutisella! respects this preference.

- When enabled, `animate()` calls are applied immediately in a single step with zero duration and zero delay.
- `animatedSwitcher` and `animatedSize` transitions are skipped.

If an animation conveys essential information and must be visible in all cases, you can pass `respectReducedMotion: false`. Only do this when truly necessary.

## 9. Server and client

Animations run in the browser.

- The initial values of animated blocks are rendered as HTML on the server.
- `animate()`, `stopAnimation()`, and `stopAllAnimations()` do nothing on the server. `animate()` returns `null` on the server.

For this reason, call `animate()` inside event handlers or within `pageStarted`. If you call it while the page is being constructed (inside `builder`), nothing will happen because the element does not exist in the browser yet.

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
    .h1('Welcome', id: 'baslik'),
  ],
)
```

## 10. Common mistakes

**The animation does not play at all.**
Make sure the `id` you pass to `animate()` matches the `id` on the block. An unmatched identifier does not throw an error; it simply returns `null`.

**No transition is visible on an animated block.**
Make sure you call `setState()` after changing the value. Also check that the right parameter is changing, such as `opacity` for `animatedOpacity` or `scale` for `animatedScale`.

**The animation reverts to its initial state when finished.**
Use `keepEnd: true`.

**I provided a single frame and the animation did not start.**
At least two `MotionFrame` entries are required.

**The motion feels too stiff.**
Try `Motion.smooth()` or `Motion.easeOut()` instead of `Motion.spring()`. Keeping the duration between 200 and 400 milliseconds works well for most interfaces.

**Animations do not appear at all for some users.**
The user may have the reduced motion setting enabled in their operating system. This is the expected behavior.
