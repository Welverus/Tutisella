# Game Programming

In addition to websites and user interfaces, you can also build two-dimensional browser games in Tutisella!.

Tutisella! provides various mechanisms you may need during game development, such as a drawing surface, game loop, keyboard controls, touch screen support, physics calculations, collision detection, and particle effects.

In this section, we will examine how these mechanisms work and build a playable game using what we have learned.

## 1. Tutisella!'s game architecture

When developing a web game, we need a different execution model compared to user interfaces.

In a typical web application, the interface is usually updated as a result of a user interaction or data change. In a game, however, the positions, physical states, and visuals of objects are evaluated continuously.

Tutisella!'s game system provides the following structures to perform these operations.

| Class or function | Purpose |
|---|---|
| `Block.gameSurface()` | Creates the game surface. |
| `startGame()` | Starts the game loop. |
| `GameLoop` | Manages the game loop and user input. |
| `GameCanvas` | Performs two-dimensional drawing operations. |
| `PhysicsWorld` | Manages the physics simulation. |
| `PhysicsBody` | Represents physical game objects. |
| `PhysicsCollision` | Holds collision information. |
| `ParticleEmitter` | Creates particle effects. |
| `getGame()` | Accesses a started game loop. |
| `stopGame()` | Stops the specified game. |
| `stopAllGames()` | Stops all game loops. |

These structures are included within the Tutisella! package. You do not need to install an additional game library to build a basic two-dimensional game.

## 2. Creating a game surface

First, we need to create an area where our game will be displayed.

```dart
Block.gameSurface(
  id: 'my-game',
  width: 800,
  height: 600,
)
```

The `gameSurface()` method creates an HTML `canvas` element in the browser.

Canvas is an HTML element that allows us to draw programmatically via JavaScript.

| Parameter | Type | Default | Description |
|---|---|---|---|
| `id` | `String` | Required | Sets the identifier of the game surface. |
| `width` | `int` | `800` | Sets the width of the drawing area. |
| `height` | `int` | `600` | Sets the height of the drawing area. |
| `decoration` | `Decoration?` | `null` | Configures the CSS appearance of the game surface. |

Just like with other Block structures, you can also customize the appearance of the game surface.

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

Tutisella! applies the following CSS properties to the game surface by default.

```css
display: block;
max-width: 100%;
height: auto;
touch-action: none;
```

These properties help the game surface adapt to narrow screens and manage touch interactions.

### Coordinate system

On a Canvas, the origin of the coordinate system is the top-left corner.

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

- As the `x` value increases, the object moves to the right.
- As the `x` value decreases, the object moves to the left.
- As the `y` value increases, the object moves down.
- As the `y` value decreases, the object moves up.

The center of an 800 × 600 game surface is at coordinate `(400, 300)`.

[View source code | GameSurface](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_surface.dart)

[MDN | Canvas API](https://developer.mozilla.org/en-US/docs/Web/API/Canvas_API)

## 3. Starting our first game

After creating the game surface, we can start the game loop with the `startGame()` function.

You can use the following example inside `app.dart`.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',

    pageStarted: () {
      startGame(
        'my-game',

        update: (game, delta) {
          // Game logic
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

When you run this example, you will see a turquoise circle in the center of a dark background.

Notice that we call `startGame()` inside `pageStarted` here.

The game system requires the Canvas element in the browser. Since `pageStarted` runs after the page is prepared on the client side, it is an appropriate place to start the game loop.

Because the `builder` function may be executed multiple times, you should not start the game loop directly inside `builder`.

## 4. How does the game loop work?

One of the fundamental concepts in game programming is the **Game Loop**.

As long as a game is running, the following steps are typically repeated.

```text
Game starts
       │
       ▼
Read user input
       │
       ▼
Update game logic
       │
       ▼
Run physics calculations
       │
       ▼
Evaluate collisions
       │
       ▼
Draw frame
       │
       └──────► Repeat loop
```

Tutisella! organizes these operations through two main functions.

```dart
startGame(
  'my-game',
  update: (game, delta) {},
  draw: (game) {},
);
```

### Update

The `update` function is responsible for updating the game state.

Inside this function, you can perform the following operations:

- Moving the player.
- Evaluating keyboard and touch input.
- Updating enemy positions.
- Stepping the physics simulation.
- Score and health calculations.
- Checking win or loss conditions of the game.

### Draw

The `draw` function is responsible for drawing the current state of the game.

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

If the Canvas is not cleared before each draw, objects drawn in previous frames may remain on the surface.

In some visual effects, this behavior can be used intentionally.

### StartGame parameters

```dart
GameLoop? startGame(
  String id, {
  required GameUpdate update,
  required GameDraw draw,
  int updatesPerSecond = 120,
  int maxStepsPerFrame = 8,
})
```

| Parameter | Description |
|---|---|
| `id` | Identifier of the game surface. |
| `update` | Function that updates the game logic. |
| `draw` | Function that renders the game visuals. |
| `updatesPerSecond` | Target number of logical updates per second. |
| `maxStepsPerFrame` | Maximum number of updates that can be executed in a single frame. |

The `updatesPerSecond` value must be between 1 and 240, and `maxStepsPerFrame` must be between 1 and 30.

When an invalid configuration is used or the Canvas element cannot be found, `startGame()` may return `null`.

[View source code | Game loop](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_web.dart)

## 5. Delta Time and FPS

A common mistake in game programming is tying the amount of movement directly to the number of rendered frames.

Let's examine the following code.

```dart
double playerX = 0;

draw: (game) {
  playerX += 5;
},
```

The player will move 5 units in every drawn frame.

| FPS | Distance moved in one second |
|---|---|
| 30 FPS | 150 units |
| 60 FPS | 300 units |
| 120 FPS | 600 units |

In this case, the game will run at different speeds on devices with different refresh rates.

To solve this problem, we can use time-based movement calculations.

```dart
double playerX = 0;
double speed = 300;

update: (game, delta) {
  playerX += speed * delta;
},
```

The mathematical relationship we use here is quite simple.

```text
Distance = Speed × Time
```

The `speed` variable represents the distance we want to move per second, and `delta` represents the duration of the update step in seconds.

### Fixed timestep in Tutisella!

Tutisella! uses the **Fixed Timestep** approach in its game loop.

In the default configuration, 120 logical updates per second are targeted.

```text
delta = 1 / 120

delta ≈ 0.008333 seconds
```

Multiple `update` calls can be executed within a single display frame.

```text
60 FPS display
120 updates/second

Frame 1 → Update → Update → Draw
Frame 2 → Update → Update → Draw
Frame 3 → Update → Update → Draw
```

This diagram represents ideal timing conditions. The actual number of updates depends on browser scheduling and system performance.

Tutisella! limits the elapsed time and the number of updates processed in a single frame to prevent accumulated updates from running uncontrollably during long delays.

Frame scheduling is handled through the browser's `requestAnimationFrame()` mechanism.

[View source code | Fixed timestep algorithm](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/animation/game_web.dart#L255-L283)

[MDN | requestAnimationFrame](https://developer.mozilla.org/en-US/docs/Web/API/Window/requestAnimationFrame)

## 6. The GameLoop class

The `game` parameter we use in the `update` and `draw` functions is a `GameLoop` object.

```dart
update: (GameLoop game, double delta) {
  // ...
},
```

Through this object, we can access the game's execution state, timing information, and user input.

| Property | Type | Description |
|---|---|---|
| `canvas` | `GameCanvas` | The drawing surface of the game. |
| `isRunning` | `bool` | Running state of the game loop. |
| `fps` | `double` | Smoothed frame rate estimate. |
| `elapsed` | `double` | Total time elapsed in the simulation. |
| `delta` | `double` | Time elapsed between the last display frames. |
| `pointerX` | `double` | Horizontal coordinate of the pointer. |
| `pointerY` | `double` | Vertical coordinate of the pointer. |
| `pointerDown` | `bool` | Whether the pointer is currently pressed. |
| `keyDown()` | `bool` | Whether the specified key is currently pressed. |

For example, we can display the game's FPS and elapsed time on screen.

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
    'Time: ${game.elapsed.toStringAsFixed(1)}',
    20,
    60,
  );
},
```

> The `delta` passed to the `update` function and `game.delta` represent different values. For movement and physics calculations, you should use the fixed timestep passed to the `update` function.

[View source code | GameLoop and GameCanvas](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_types.dart)

## 7. Drawing with GameCanvas

`GameCanvas` is Tutisella!'s class that performs two-dimensional drawing operations.

```dart
final canvas = game.canvas;
```

### Clearing the background

```dart
canvas.clear('#171717');
```

You can also clear the surface without specifying any color.

```dart
canvas.clear();
```

### Drawing a rectangle

```dart
canvas.rectangle(
  100,
  150,
  200,
  80,
  color: '#2196F3',
);
```

The parameters represent `x`, `y`, width, and height in order.

When drawing a rectangle, the coordinates specify the top-left corner.

### Drawing a circle

```dart
canvas.circle(
  400,
  300,
  50,
  color: '#FF9800',
);
```

The parameters represent the center coordinates and the radius in order.

### Drawing a line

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

The first two values specify the start point, and the other two values specify the end point.

### Drawing text

```dart
canvas.text(
  'Score: 150',
  20,
  40,
  color: '#FFFFFF',
  font: 'bold 24px Arial',
);
```

### Reading the dimensions of the drawing surface

```dart
final width = canvas.width;
final height = canvas.height;
```

This allows you to position your drawings without depending on a specific resolution.

```dart
canvas.circle(
  canvas.width / 2,
  canvas.height / 2,
  30,
  color: '#40E0D0',
);
```

### Transform operations

GameCanvas also supports the following transform methods.

| Method | Purpose |
|---|---|
| `save()` | Saves the current drawing state. |
| `restore()` | Restores the saved drawing state. |
| `translate(x, y)` | Moves the origin of the coordinate system. |
| `rotate(radians)` | Rotates the coordinate system in radians. |
| `scale(x, y)` | Scales the coordinate system. |
| `opacity(value)` | Sets the opacity of drawings. |

For example, let's create a continuously rotating square.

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

By using `save()` and `restore()`, we prevented the transform operations from affecting subsequent drawings.

## 8. Keyboard controls

To move a character in a game using the keyboard, we can use the `keyDown()` method.

```dart
double playerX = 400;
double playerY = 300;

const speed = 250.0;
```

Let's change the player's position inside `update`.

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

Then let's draw the player.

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

Tutisella! tracks keyboard input via the browser's `KeyboardEvent.code` values.

| Key | Code used |
|---|---|
| A | `KeyA` |
| D | `KeyD` |
| W | `KeyW` |
| S | `KeyS` |
| Space | `Space` |
| Enter | `Enter` |
| Escape | `Escape` |
| Left arrow | `ArrowLeft` |
| Right arrow | `ArrowRight` |
| Up arrow | `ArrowUp` |
| Down arrow | `ArrowDown` |

Keyboard events are bound to the game surface. Therefore, the Canvas element must be focused in order to use keyboard controls.

Clicking or tapping on the game surface automatically gives it focus.

If you prefer, you can also grant focus programmatically.

```dart
State('my-game').focus();
```

### Keeping the player within the play area

To prevent the player from leaving the screen, we can use Dart's `clamp()` method.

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

This keeps the entire player within the boundaries of the game surface.

## 9. Mouse and touch screen controls

Tutisella! handles pointing devices such as mice, touch screens, and styluses through the Pointer Events mechanism.

```dart
update: (game, delta) {
  if (game.pointerDown) {
    playerX = game.pointerX;
    playerY = game.pointerY;
  }
},
```

In this example, the player moves to the corresponding coordinate when the user presses the mouse button or touches the screen.

| Property | Description |
|---|---|
| `pointerX` | Horizontal position of the pointer on the game surface |
| `pointerY` | Vertical position of the pointer on the game surface |
| `pointerDown` | Whether the pointer is pressed |

Tutisella! converts pointer coordinates to the actual drawing resolution of the Canvas.

For example, suppose an 800-pixel-wide game surface is displayed at 400 pixels wide via CSS.

When the user touches the horizontal center of the displayed area, the `pointerX` value will be approximately `400`.

Thus, you do not need to perform coordinate conversion separately across different screen sizes.

[View source code | Keyboard and pointer handling](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/animation/game_web.dart#L167-L253)

## 10. Physics system

Tutisella! provides a physics system capable of performing movement, gravity, friction, bounce, and collision calculations between two-dimensional game objects.

At the core of this system are two main classes.

- `PhysicsWorld`
- `PhysicsBody`

### PhysicsWorld

`PhysicsWorld` represents the simulation environment where physical objects exist.

```dart
final world = PhysicsWorld(
  gravityX: 0,
  gravityY: 980,
  collisionIterations: 3,
);
```

| Parameter | Default | Description |
|---|---|---|
| `gravityX` | `0` | Horizontal gravitational acceleration |
| `gravityY` | `980` | Vertical gravitational acceleration |
| `collisionIterations` | `3` | Number of collision resolution iterations |
| `onCollision` | `null` | Function called when a collision occurs |

### PhysicsBody

`PhysicsBody` represents an object participating in the physics simulation.

Let's create a rectangular object.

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

To create a circular object, we can use the `PhysicsBody.circle()` constructor.

```dart
final ball = PhysicsBody.circle(
  id: 'ball',
  x: 400,
  y: 100,
  radius: 25,
  bounce: 0.8,
);
```

In physics bodies, `x` and `y` values represent the center of the object. This detail is especially important when drawing rectangles.

### Properties of a physics body

| Property | Description |
|---|---|
| `x`, `y` | Center coordinates of the object |
| `width`, `height` | Dimensions of the object |
| `velocityX`, `velocityY` | Horizontal and vertical velocity |
| `accelerationX`, `accelerationY` | Horizontal and vertical acceleration |
| `mass` | Mass of the object |
| `gravity` | Multiplier that determines the effect of gravity on the object |
| `bounce` | Restitution coefficient after collision |
| `friction` | Friction coefficient during contact |
| `drag` | Movement resistance |
| `fixed` | Prevents the object from being moved by physics calculations. |
| `solid` | Controls whether physical response is applied to collisions. |
| `speed` | Instantaneous speed magnitude of the object |
| `left`, `right` | Horizontal bounds of the object |
| `top`, `bottom` | Vertical bounds of the object |

### Adding objects to the physics world

```dart
world.add(player);
world.add(ball);
```

To perform physical updates on objects, you must call the `step()` method in the game loop.

```dart
update: (game, delta) {
  world.step(delta);
},
```

To render physics bodies, we can use the `GameCanvas.body()` method.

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

The physics system calculates the positions of the objects. The draw function determines the colors and manner in which these objects are displayed.

## 11. Gravity and collision

Let's create a simple physics simulation.

Our goal is to create a ball that falls downward under the influence of gravity and bounces when it hits the ground.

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

We can call this function when the page starts.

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

The `addBounds()` method adds four fixed boundary objects around the perimeter of the physics world.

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

When the ball reaches the ground, the physics system detects the collision and updates its velocity according to the bounce coefficient.

### Listening for collisions

```dart
final world = PhysicsWorld(
  onCollision: (collision) {
    print(collision.first.id);
    print(collision.second.id);
  },
);
```

The `PhysicsCollision` object carries the following information.

| Property | Description |
|---|---|
| `first` | First object involved in the collision |
| `second` | Second object involved in the collision |
| `normalX` | Horizontal component of the contact normal |
| `normalY` | Vertical component of the contact normal |
| `depth` | Penetration depth between the objects |

Tutisella!'s physics system supports the following shape pairs.

- Rectangle - Rectangle
- Circle - Circle
- Circle - Rectangle

The current physics system works with axis-aligned rectangles. It does not calculate physical collisions for rotated polygons.

### Difference between Solid and Fixed

```dart
final platform = PhysicsBody(
  x: 400,
  y: 550,
  width: 300,
  height: 30,
  fixed: true,
);
```

`fixed: true` allows us to create a platform that does not move as a result of physical forces.

```dart
final coin = PhysicsBody.circle(
  x: 300,
  y: 200,
  radius: 15,
  gravity: 0,
  solid: false,
);
```

When `solid: false` is used, contact can be detected, but the objects are prevented from physically pushing each other apart.

This property is useful for creating collectibles, checkpoints, and trigger zones.

> Objects that remain in contact with each other may generate collision notifications across multiple physics steps. In scoring logic, you should prevent the same object from being counted repeatedly.

[View source code | Physics system](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/physics.dart)

[MDN | 2D collision detection](https://developer.mozilla.org/en-US/docs/Games/Techniques/2D_collision_detection)

## 12. Controlling physics bodies

The `PhysicsBody` class provides various methods to manage objects programmatically.

### Changing the object's position

```dart
player.moveTo(400, 300);
```

### Setting the object's velocity

```dart
player.setVelocity(200, 0);
```

### Adding to the current velocity

```dart
player.push(0, -350);
```

This creates a sudden upward change in velocity. For example, it can be used for a character's jump.

### Applying force

```dart
player.applyForce(500, 0);
```

`applyForce()` converts the applied force into acceleration based on the object's mass.

```text
Acceleration = Force / Mass
```

The physics system resets accumulated acceleration values after each `step()` call. If you want to apply a continuous force, you must repeat the operation inside `update`.

### Stopping the object

```dart
player.stop();
```

This resets the current velocities and accelerations to zero. If gravity is enabled, the object can start moving again in the next physics step.

### Finding an object at a specific point

```dart
final selected = world.bodyAt(
  game.pointerX,
  game.pointerY,
);
```

You can also check whether an object contains a specific coordinate.

```dart
if (player.contains(game.pointerX, game.pointerY)) {
  print('Pointer is over the player.');
}
```

## 13. Particle effects with ParticleEmitter

Particle systems are used to create visual effects such as explosions, sparks, confetti, and similar effects in games.

Tutisella! provides the `ParticleEmitter` class for this purpose.

```dart
final particles = ParticleEmitter(
  capacity: 1000,
);
```

`capacity` specifies the maximum number of particles that can be active at the same time.

### Emitting particles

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

| Parameter | Description |
|---|---|
| `x`, `y` | Starting position of the particles |
| `count` | Number of particles to emit |
| `speed` | Maximum initial speed |
| `direction` | Emission direction, in degrees |
| `spread` | Spread angle, in degrees |
| `gravity` | Vertical acceleration |
| `lifetime` | Maximum particle lifetime, in seconds |
| `size` | Maximum particle size |
| `colors` | Colors that can be used |

You must call `update` so the particles can move, and `draw` so they can be rendered.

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

### Built-in explosion effect

```dart
particles.explosion(
  400,
  300,
  count: 100,
);
```

### Built-in confetti effect

```dart
particles.confetti(
  400,
  300,
  count: 80,
);
```

### Clearing particles

```dart
particles.clear();
```

Tutisella! stores expired particles in an object pool so they can be reused later.

This approach is called **Object Pooling** and helps reduce the memory cost caused by continuously creating new objects.

[View source code | ParticleEmitter](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/particles.dart)

## 14. Pausing and managing the game

You can access a started game loop using the `getGame()` function.

```dart
final game = getGame('my-game');
```

If no game with the specified identifier is found, `null` is returned.

### Pausing

```dart
game?.pause();
```

### Resuming

```dart
game?.resume();
```

### Stopping completely

```dart
game?.stop();
```

Alternatively, you can also stop it by the game identifier.

```dart
stopGame('my-game');
```

### Stopping all games

```dart
stopAllGames();
```

A game paused with `pause()` can be resumed with `resume()`. `stop()`, on the other hand, terminates the game loop and removes its event listeners. To start a stopped game again, `startGame()` must be called.

We can connect these actions to regular Block components.

```dart
Block.button(
  text: 'Pause',
  onClick: (_) {
    getGame('my-game')?.pause();
  },
)
```

```dart
Block.button(
  text: 'Resume',
  onClick: (_) {
    getGame('my-game')?.resume();

    State('my-game').focus();
  },
)
```

Tutisella! stops the previous loop when a new game is started with the same game identifier.

It also automatically cleans up active game loops during in-app page transitions.

## 15. Hands-on example: Light Hunt

Let's build a small game using the features we have learned so far.

The rules of our game will be as follows.

- The player controls the platform at the bottom of the screen.
- They try to catch the light orbs falling from above.
- Each caught orb awards one point.
- Each missed orb costs one life.
- As the score increases, the initial speed of the orbs increases.
- The player has three lives.
- A particle effect is created on each successful catch.

You can use the following code directly inside `app.dart`.

```dart
import 'dart:math';

import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',

    pageStarted: startRound,

    builder: (_) => [
      Block.h1('Light Hunt'),

      Block.p(
        'Move with the arrow keys or drag your '
        'finger on the screen.',
      ),

      Block.gameSurface(
        id: 'arena',
        width: 640,
        height: 360,
      ),

      Block.button(
        text: 'Reset',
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
        'Score: $score',
        20,
        28,
      );

      canvas.text(
        'Lives: $lives',
        550,
        28,
      );

      if (lives == 0) {
        canvas.text(
          'Game over! Score: $score',
          215,
          180,
          font: '22px sans-serif',
        );

        game.pause();

        return;
      }

      if (!started) {
        canvas.text(
          'Tap or press Space to start.',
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

### How the game works

The platform controlled by the player is defined with `fixed: true`.

```dart
final paddle = PhysicsBody(
  x: 320,
  y: 326,
  width: 100,
  height: 16,
  fixed: true,
);
```

This keeps the platform unaffected by gravity. We update its position ourselves based on keyboard and pointer input.

For the light orb, `solid: false` is used.

```dart
solid: false,
```

This property allows us to detect contact between the orb and the platform while preventing a physical bounce.

Because there are only two objects in the physics world, every collision that occurs means a successful catch.

```dart
onCollision: (_) {
  score++;

  drop();
},
```

With the `drop()` function, we move the orb to a new starting position.

```dart
light.moveTo(
  16 + random.nextDouble() * 608,
  56,
);
```

As the player scores points, we increase the orb's initial velocity.

```dart
light.velocityY = 60.0 + min(score, 10) * 8;
```

As a result of this calculation, the following speed values are obtained.

| Score | Initial speed |
|---|---|
| 0 | 60 |
| 1 | 68 |
| 5 | 100 |
| 10 | 140 |
| 20 | 140 |

The `min()` function caps the speed increase. This prevents the game from becoming uncontrollably fast in later stages.

Finally, when the entire orb passes below the play area, we reduce the player's lives.

```dart
if (light.top > game.canvas.height) {
  lives--;

  drop();
}
```

When the number of lives reaches zero, the game over message is drawn and the game loop is paused.

The Reset button calls the `startRound()` function again to create a new game state.

## 16. Performance when developing games

In real-time games, hundreds of calculations and drawing operations can be performed within a single second.

For this reason, certain operations that have small costs in regular web applications can cause significant performance issues inside the game loop.

### Avoid creating new objects every frame

The following usage creates a new object on every update step.

```dart
update: (game, delta) {
  final player = PhysicsBody(
    x: 100,
    y: 100,
  );
},
```

It is better to create the object outside the game loop and update its existing values.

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

### Do not call setState every frame

```dart
update: (game, delta) {
  setState();
},
```

This usage can cause the entire page to be re-evaluated unnecessarily.

You should draw continuously changing objects in the game using `GameCanvas`.

Information in regular Block components, such as scores or inventory, can be updated only when their values change.

### Limit physics calculations

As the number of objects added to the physics world increases, the cost of collision calculations can also increase.

When determining collision candidates, Tutisella! sorts objects by their horizontal bounds and filters out certain pairs of objects that cannot collide at an early stage.

Even so, it is important to remove objects that are no longer used from the physics world.

```dart
world.remove(enemy);
```

To remove all objects, you can use the following method.

```dart
world.clear();
```

### Set the update rate according to your needs

```dart
startGame(
  'my-game',
  updatesPerSecond: 60,
  maxStepsPerFrame: 5,

  update: (game, delta) {
    world.step(delta);
  },

  draw: (game) {
    // Drawing code
  },
);
```

A higher update rate can improve the physics simulation of fast-moving objects. In return, CPU cost increases.

Tutisella!'s current `PhysicsWorld.step()` implementation evaluates a single physics step as at most `1 / 30` seconds. You should keep this limit in mind when choosing the update rate in physics-based games.

### Sharing game state with the server

If you are building an online game or leaderboard, keep in mind that scores sent from the client can be modified by the user.

```dart
await Client.send(
  '/api/game/score',
  {
    'score': score,
  },
);
```

This request only sends the score reported by the client to the server. It does not prove that the score was genuinely achieved according to the game rules.

In competitive games, you should implement additional server-side mechanisms to reliably validate critical game rules, scores, and rewards.

## 17. Source code

Tutisella!'s game system is mainly located in the `lib/src/utils/animation/` directory.

| Source file | Responsibility |
|---|---|
| [game_surface.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_surface.dart) | Creation of the HTML Canvas element |
| [game_types.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_types.dart) | GameLoop, GameCanvas, and event types |
| [game_web.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_web.dart) | Game loop, drawing, and user input |
| [physics.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/physics.dart) | Physics simulation and collision calculations |
| [particles.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/particles.dart) | Particle system and object pool |
| [animation_server.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/animation_server.dart) | Server-side game and animation counterparts |

## Summary

When developing a game with Tutisella!, you can basically follow the workflow below.

1. Create a game surface with `Block.gameSurface()`.
2. Prepare game objects inside `pageStarted`.
3. Start the game loop with `startGame()`.
4. Evaluate user input and game logic inside `update`.
5. If using physics, advance the simulation with `PhysicsWorld.step()`.
6. Draw the game world via `GameCanvas` inside `draw`.
7. Create visual effects with `ParticleEmitter` when needed.
8. Manage the game loop with the `pause()`, `resume()`, and `stop()` methods.

Using these mechanisms, you can build platformers, reflex games, physics-based puzzles, educational simulations, and various two-dimensional browser games.
