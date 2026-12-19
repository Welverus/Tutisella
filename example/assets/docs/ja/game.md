# ゲームプログラミング

Tutisella! では、Webサイトやユーザーインターフェースに加えて、2次元のブラウザゲームも開発できます。

Tutisella! は、ゲーム開発プロセスで必要となる描画サーフェス、ゲームループ、キーボード操作、タッチスクリーン対応、物理演算、衝突判定、パーティクルエフェクトなどのさまざまな仕組みを提供します。

この章では、これらの仕組みがどのように動作するかを確認し、学んだ内容を使って実際にプレイできるゲームを開発します。

## 1. Tutisella! のゲームアーキテクチャ

Webゲームを開発する際には、ユーザーインターフェースとは異なる動作モデルが必要になります。

通常のWebアプリケーションでは、インターフェースは通常、ユーザー操作やデータの変更に応じて更新されます。一方、ゲームではオブジェクトの位置、物理状態、表示が継続的に評価されます。

Tutisella! のゲームシステムは、これらの処理を行うために以下の構造を提供します。

| クラスまたは関数 | 役割 |
|---|---|
| `Block.gameSurface()` | ゲームサーフェスを作成します。 |
| `startGame()` | ゲームループを開始します。 |
| `GameLoop` | ゲームループとユーザー入力を管理します。 |
| `GameCanvas` | 2次元描画処理を実行します。 |
| `PhysicsWorld` | 物理シミュレーションを管理します。 |
| `PhysicsBody` | 物理ゲームオブジェクトを表します。 |
| `PhysicsCollision` | 衝突情報を保持します。 |
| `ParticleEmitter` | パーティクルエフェクトを作成します。 |
| `getGame()` | 開始されたゲームループにアクセスします。 |
| `stopGame()` | 指定されたゲームを停止します。 |
| `stopAllGames()` | すべてのゲームループを停止します。 |

これらの構造は Tutisella! パッケージ内に含まれています。基本的な2次元ゲームを開発するために、追加のゲームライブラリをインストールする必要はありません。

## 2. ゲームサーフェスの作成

最初に、ゲームを表示する領域を作成する必要があります。

```dart
Block.gameSurface(
  id: 'my-game',
  width: 800,
  height: 600,
)
```

`gameSurface()` メソッドは、ブラウザ内に HTML の `canvas` 要素を作成します。

Canvas は、JavaScript を通じてプログラム的に描画できる HTML 要素です。

| パラメータ | 型 | デフォルト | 説明 |
|---|---|---|---|
| `id` | `String` | 必須 | ゲームサーフェスの識別子を指定します。 |
| `width` | `int` | `800` | 描画領域の幅を指定します。 |
| `height` | `int` | `600` | 描画領域の高さを指定します。 |
| `decoration` | `Decoration?` | `null` | ゲームサーフェスの CSS の見た目を設定します。 |

他の Block 構造と同様に、ゲームサーフェスの見た目もカスタマイズできます。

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

Tutisella! はゲームサーフェスにデフォルトで以下の CSS プロパティを適用します。

```css
display: block;
max-width: 100%;
height: auto;
touch-action: none;
```

これらのプロパティは、ゲームサーフェスが狭い画面に適応し、タッチ操作を管理するのに役立ちます。

### 座標系

Canvas 上の座標系の原点は左上隅です。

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

- `x` の値が増えると、オブジェクトは右に移動します。
- `x` の値が減ると、オブジェクトは左に移動します。
- `y` の値が増えると、オブジェクトは下に移動します。
- `y` の値が減ると、オブジェクトは上に移動します。

800 × 600 サイズのゲームサーフェスの中心は `(400, 300)` 座標です。

[ソースコードを見る | GameSurface](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_surface.dart)

[MDN | Canvas API](https://developer.mozilla.org/en-US/docs/Web/API/Canvas_API)

## 3. 最初のゲームを開始する

ゲームサーフェスを作成したら、`startGame()` 関数でゲームループを開始できます。

以下の例を `app.dart` 内で使用できます。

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

この例を実行すると、暗い背景の中央にターコイズ色の円が表示されます。

ここで `startGame()` 関数を `pageStarted` 内で呼び出している点に注意してください。

ゲームシステムはブラウザ内の Canvas 要素を必要とします。`pageStarted` はクライアント側でページの準備が整った後に実行されるため、ゲームループを開始するのに適した場所です。

`builder` 関数は複数回実行される可能性があるため、ゲームループを直接 `builder` 内で開始しないでください。

## 4. ゲームループはどのように動作するか

ゲームプログラミングの基本概念の1つが **Game Loop**（日本語で**ゲームループ**）です。

ゲームが動作している間、通常は以下の処理が繰り返されます。

```text
ゲームが開始される
       │
       ▼
ユーザー入力を読み取る
       │
       ▼
ゲームロジックを更新する
       │
       ▼
物理演算を実行する
       │
       ▼
衝突を評価する
       │
       ▼
画像を描画する
       │
       └──────► ループを繰り返す
```

Tutisella! はこれらの処理を2つの基本関数で整理します。

```dart
startGame(
  'my-game',
  update: (game, delta) {},
  draw: (game) {},
);
```

### Update

`update` 関数はゲームの状態を更新する役割を担います。

この関数内で以下の処理を実行できます。

- プレイヤーの移動。
- キーボードおよびタッチ入力の評価。
- 敵の位置の更新。
- 物理シミュレーションの進行。
- スコアとライフの計算。
- ゲームの勝利条件または敗北条件の確認。

### Draw

`draw` 関数はゲームの現在の状態を描画する役割を担います。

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

毎回の描画前に Canvas をクリアしないと、前のフレームで描画されたオブジェクトがサーフェス上に残ることがあります。

一部の視覚効果では、この挙動を意図的に利用することもあります。

### StartGame のパラメータ

```dart
GameLoop? startGame(
  String id, {
  required GameUpdate update,
  required GameDraw draw,
  int updatesPerSecond = 120,
  int maxStepsPerFrame = 8,
})
```

| パラメータ | 説明 |
|---|---|
| `id` | ゲームサーフェスの識別子。 |
| `update` | ゲームロジックを更新する関数。 |
| `draw` | ゲーム画面を生成する関数。 |
| `updatesPerSecond` | 1秒あたりの目標論理更新回数。 |
| `maxStepsPerFrame` | 1描画フレームで実行できる最大更新回数。 |

`updatesPerSecond` の値は 1 から 240、`maxStepsPerFrame` の値は 1 から 30 の間である必要があります。

無効な設定が使用された場合や Canvas 要素が見つからない場合、`startGame()` は `null` を返すことがあります。

[ソースコードを見る | ゲームループ](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_web.dart)

## 5. デルタタイムと FPS

ゲームプログラミングでよくある誤りの1つは、移動量を直接描画フレーム数に結びつけてしまうことです。

次のコードを見てみましょう。

```dart
double playerX = 0;

draw: (game) {
  playerX += 5;
},
```

プレイヤーは描画フレームごとに 5 単位移動します。

| FPS | 1秒間に移動する距離 |
|---|---|
| 30 FPS | 150 単位 |
| 60 FPS | 300 単位 |
| 120 FPS | 600 単位 |

この場合、描画速度が異なるデバイス上でゲームが異なる速度で動作してしまいます。

この問題を解決するために、時間ベースの移動計算を使用できます。

```dart
double playerX = 0;
double speed = 300;

update: (game, delta) {
  playerX += speed * delta;
},
```

ここで使用している数学的関係は非常に単純です。

```text
距離 = 速度 × 時間
```

`speed` 変数は1秒間に移動させたい距離を表し、`delta` は更新ステップの秒単位の経過時間を表します。

### Tutisella! における固定タイムステップ

Tutisella! はゲームループにおいて **Fixed Timestep**、つまり固定タイムステップ方式を採用しています。

デフォルト設定では、1秒間に 120 回の論理更新を目標とします。

```text
delta = 1 / 120

delta ≈ 0.008333 秒
```

1つの描画フレーム内で複数回の `update` 処理が実行されることがあります。

```text
60 FPS 表示
120 更新/秒

フレーム 1 → Update → Update → Draw
フレーム 2 → Update → Update → Draw
フレーム 3 → Update → Update → Draw
```

この図は理想的なタイミング条件を表しています。実際の更新回数はブラウザのタイミングとシステム性能に依存します。

Tutisella! は、長時間の遅延時に蓄積した更新が制御不能な形で実行されるのを防ぐため、1フレームで処理する時間と更新回数を制限します。

描画フレームのスケジューリングは、ブラウザの `requestAnimationFrame()` メカニズムによって行われます。

[ソースコードを見る | 固定タイムステップアルゴリズム](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/animation/game_web.dart#L255-L283)

[MDN | requestAnimationFrame](https://developer.mozilla.org/en-US/docs/Web/API/Window/requestAnimationFrame)

## 6. GameLoop クラス

`update` と `draw` 関数で使用する `game` パラメータは `GameLoop` オブジェクトです。

```dart
update: (GameLoop game, double delta) {
  // ...
},
```

このオブジェクトを通じて、ゲームの実行状態、時間情報、ユーザー入力にアクセスできます。

| プロパティ | 型 | 説明 |
|---|---|---|
| `canvas` | `GameCanvas` | ゲームの描画サーフェス。 |
| `isRunning` | `bool` | ゲームループの実行状態。 |
| `fps` | `double` | 平滑化された描画速度の推定値。 |
| `elapsed` | `double` | シミュレーションの総経過時間。 |
| `delta` | `double` | 直近の描画フレーム間の経過時間。 |
| `pointerX` | `double` | ポインタの水平座標。 |
| `pointerY` | `double` | ポインタの垂直座標。 |
| `pointerDown` | `bool` | ポインタが押されているかどうか。 |
| `keyDown()` | `bool` | 指定されたキーが押されているかどうか。 |

例えば、ゲームの FPS や経過時間情報を画面に表示できます。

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

> `update` 関数に渡される `delta` と `game.delta` は異なる値を表します。移動や物理演算には `update` 関数に渡される固定タイムステップを使用してください。

[ソースコードを見る | GameLoop と GameCanvas](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_types.dart)

## 7. GameCanvas での描画

`GameCanvas` は Tutisella! の2次元描画処理を行うクラスです。

```dart
final canvas = game.canvas;
```

### 背景をクリアする

```dart
canvas.clear('#171717');
```

色を指定せずにサーフェスをクリアすることもできます。

```dart
canvas.clear();
```

### 長方形を描画する

```dart
canvas.rectangle(
  100,
  150,
  200,
  80,
  color: '#2196F3',
);
```

パラメータは順に `x`、`y`、幅、高さを表します。

長方形の描画では、座標は左上隅を指定します。

### 円を描画する

```dart
canvas.circle(
  400,
  300,
  50,
  color: '#FF9800',
);
```

パラメータは順に中心座標と半径を表します。

### 線を描画する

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

最初の2つの値は始点を、残りの2つの値は終点を指定します。

### テキストを描画する

```dart
canvas.text(
  'Puan: 150',
  20,
  40,
  color: '#FFFFFF',
  font: 'bold 24px Arial',
);
```

### 描画サーフェスのサイズを取得する

```dart
final width = canvas.width;
final height = canvas.height;
```

これにより、特定の解像度に依存せずに描画位置を決めることができます。

```dart
canvas.circle(
  canvas.width / 2,
  canvas.height / 2,
  30,
  color: '#40E0D0',
);
```

### 変換処理

GameCanvas は以下の変換メソッドもサポートしています。

| メソッド | 役割 |
|---|---|
| `save()` | 現在の描画状態を保存します。 |
| `restore()` | 保存された描画状態を復元します。 |
| `translate(x, y)` | 座標系の原点を移動します。 |
| `rotate(radians)` | 座標系をラジアン単位で回転します。 |
| `scale(x, y)` | 座標系をスケーリングします。 |
| `opacity(value)` | 描画の不透明度を設定します。 |

例えば、回転し続ける正方形を作成してみましょう。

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

`save()` と `restore()` を使うことで、変換処理がその後の描画に影響するのを防ぎました。

## 8. キーボード操作

ゲーム内のキャラクターをキーボードで移動させるには、`keyDown()` メソッドを利用できます。

```dart
double playerX = 400;
double playerY = 300;

const speed = 250.0;
```

プレイヤーの位置を `update` 内で変更します。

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

続いてプレイヤーを描画します。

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

Tutisella! はブラウザの `KeyboardEvent.code` の値を通じてキーボード入力を追跡します。

| キー | 使用されるコード |
|---|---|
| A | `KeyA` |
| D | `KeyD` |
| W | `KeyW` |
| S | `KeyS` |
| スペース | `Space` |
| Enter | `Enter` |
| Escape | `Escape` |
| 左矢印 | `ArrowLeft` |
| 右矢印 | `ArrowRight` |
| 上矢印 | `ArrowUp` |
| 下矢印 | `ArrowDown` |

キーボードイベントはゲームサーフェスに紐づけられます。そのため、キーボード操作を使用するには Canvas 要素にフォーカスが当たっている必要があります。

ゲームサーフェスをクリックまたはタップすると、自動的にフォーカスが当たります。

必要であれば、プログラムからフォーカスを与えることもできます。

```dart
State('my-game').focus();
```

### プレイヤーをゲーム領域内に保つ

プレイヤーが画面外に出ないようにするには、Dart の `clamp()` メソッドを使用できます。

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

これにより、プレイヤー全体がゲームサーフェスの境界内に保たれます。

## 9. マウスおよびタッチスクリーン操作

Tutisella! はマウス、タッチスクリーン、ペンなどのポインタデバイスを Pointer Events メカニズムを通じて管理します。

```dart
update: (game, delta) {
  if (game.pointerDown) {
    playerX = game.pointerX;
    playerY = game.pointerY;
  }
},
```

この例では、ユーザーがマウスボタンを押すか画面に触れると、プレイヤーが該当する座標に移動します。

| プロパティ | 説明 |
|---|---|
| `pointerX` | ゲームサーフェス上のポインタの水平位置 |
| `pointerY` | ゲームサーフェス上のポインタの垂直位置 |
| `pointerDown` | ポインタが押されているかどうか |

Tutisella! はポインタ座標を Canvas の実際の描画解像度に変換します。

例えば、幅 800 ピクセルのゲームサーフェスが CSS によって幅 400 ピクセルで表示されているとします。

ユーザーが表示領域の水平方向の中央に触れると、`pointerX` の値はおよそ `400` になります。

そのため、異なる画面サイズで座標変換を別途実装する必要はありません。

[ソースコードを見る | キーボードとポインタ管理](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/animation/game_web.dart#L167-L253)

## 10. 物理システム

Tutisella! は、2次元ゲームオブジェクト間の移動、重力、摩擦、跳ね返り、衝突計算を実行できる物理システムを提供します。

このシステムの中心には2つの基本クラスがあります。

- `PhysicsWorld`
- `PhysicsBody`

### PhysicsWorld

`PhysicsWorld` は物理オブジェクトが存在するシミュレーション環境を表します。

```dart
final world = PhysicsWorld(
  gravityX: 0,
  gravityY: 980,
  collisionIterations: 3,
);
```

| パラメータ | デフォルト | 説明 |
|---|---|---|
| `gravityX` | `0` | 水平方向の重力加速度 |
| `gravityY` | `980` | 垂直方向の重力加速度 |
| `collisionIterations` | `3` | 衝突解決の反復回数 |
| `onCollision` | `null` | 衝突が発生したときに呼び出される関数 |

### PhysicsBody

`PhysicsBody` は物理シミュレーションに参加するオブジェクトを表します。

長方形のオブジェクトを作成してみましょう。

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

円形のオブジェクトを作成するには `PhysicsBody.circle()` コンストラクタを使用できます。

```dart
final ball = PhysicsBody.circle(
  id: 'ball',
  x: 400,
  y: 100,
  radius: 25,
  bounce: 0.8,
);
```

物理オブジェクトでは、`x` と `y` の値はオブジェクトの中心を表します。この点は特に長方形の描画において重要です。

### 物理オブジェクトのプロパティ

| プロパティ | 説明 |
|---|---|
| `x`, `y` | オブジェクトの中心座標 |
| `width`, `height` | オブジェクトのサイズ |
| `velocityX`, `velocityY` | 水平および垂直速度 |
| `accelerationX`, `accelerationY` | 水平および垂直加速度 |
| `mass` | オブジェクトの質量 |
| `gravity` | オブジェクトに対する重力の影響を決定する倍率 |
| `bounce` | 衝突後の反発係数 |
| `friction` | 接触時の摩擦係数 |
| `drag` | 移動抵抗 |
| `fixed` | 物理演算によってオブジェクトが移動しないようにします。 |
| `solid` | 衝突に対する物理的な反発を適用するかどうかを制御します。 |
| `speed` | オブジェクトの現在の速さの大きさ |
| `left`, `right` | オブジェクトの水平方向の境界 |
| `top`, `bottom` | オブジェクトの垂直方向の境界 |

### 物理ワールドにオブジェクトを追加する

```dart
world.add(player);
world.add(ball);
```

オブジェクトの物理的な更新を行うには、ゲームループ内で `step()` メソッドを呼び出す必要があります。

```dart
update: (game, delta) {
  world.step(delta);
},
```

物理オブジェクトを表示するには、`GameCanvas.body()` メソッドを利用できます。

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

物理システムはオブジェクトの位置を計算します。これらのオブジェクトをどの色でどのように表示するかは描画関数が決定します。

## 11. 重力と衝突

簡単な物理シミュレーションを作成してみましょう。

目的は、重力の影響で下に落ち、地面に当たると跳ね返るボールを作ることです。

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

この関数はページ開始時に呼び出すことができます。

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

`addBounds()` メソッドは、物理ワールドの周囲に4つの固定境界オブジェクトを追加します。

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

ボールが地面に到達すると、物理システムが衝突を検知し、反発係数に応じて速度を更新します。

### 衝突を監視する

```dart
final world = PhysicsWorld(
  onCollision: (collision) {
    print(collision.first.id);
    print(collision.second.id);
  },
);
```

`PhysicsCollision` オブジェクトは以下の情報を保持します。

| プロパティ | 説明 |
|---|---|
| `first` | 衝突に関与した最初のオブジェクト |
| `second` | 衝突に関与した2番目のオブジェクト |
| `normalX` | 接触法線の水平成分 |
| `normalY` | 接触法線の垂直成分 |
| `depth` | オブジェクト同士のめり込み量 |

Tutisella! の物理システムは以下の形状の組み合わせをサポートしています。

- 長方形 - 長方形
- 円 - 円
- 円 - 長方形

現在の物理システムは軸に平行な長方形で動作します。回転した多角形の物理的衝突は計算しません。

### Solid と Fixed の違い

```dart
final platform = PhysicsBody(
  x: 400,
  y: 550,
  width: 300,
  height: 30,
  fixed: true,
);
```

`fixed: true` により、物理的な力によって動かないプラットフォームを作成できます。

```dart
final coin = PhysicsBody.circle(
  x: 300,
  y: 200,
  radius: 15,
  gravity: 0,
  solid: false,
);
```

`solid: false` を使用すると、接触は検知されますが、オブジェクト同士が物理的に押し合うことは防がれます。

このプロパティは、収集可能なアイテム、チェックポイント、トリガー領域を作成するのに便利です。

> 互いに接触し続けているオブジェクトは、複数の物理ステップにわたって衝突通知を生成する場合があります。スコア計算では、同じオブジェクトが繰り返しカウントされないようにする必要があります。

[ソースコードを見る | 物理システム](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/physics.dart)

[MDN | 2D衝突判定](https://developer.mozilla.org/en-US/docs/Games/Techniques/2D_collision_detection)

## 12. 物理オブジェクトの制御

`PhysicsBody` クラスは、オブジェクトをプログラムから制御するためのさまざまなメソッドを提供します。

### オブジェクトの位置を変更する

```dart
player.moveTo(400, 300);
```

### オブジェクトに速度を与える

```dart
player.setVelocity(200, 0);
```

### 現在の速度に加算する

```dart
player.push(0, -350);
```

この処理は上向きの急激な速度変化を生み出します。例えばキャラクターのジャンプに使用できます。

### 力を加える

```dart
player.applyForce(500, 0);
```

`applyForce()` は加えられた力をオブジェクトの質量に応じて加速度に変換します。

```text
加速度 = 力 / 質量
```

物理システムは毎回の `step()` 処理の後に蓄積された加速度の値をリセットします。継続的な力を加えたい場合は、該当する処理を `update` 内で繰り返す必要があります。

### オブジェクトを停止する

```dart
player.stop();
```

この処理は現在の速度と加速度をリセットします。重力が有効な場合、オブジェクトは次の物理ステップで再び動き出すことがあります。

### 特定の位置にあるオブジェクトを探す

```dart
final selected = world.bodyAt(
  game.pointerX,
  game.pointerY,
);
```

オブジェクトが特定の座標を含んでいるかどうかを確認することもできます。

```dart
if (player.contains(game.pointerX, game.pointerY)) {
  print('İşaretçi oyuncunun üzerinde.');
}
```

## 13. ParticleEmitter によるパーティクルエフェクト

ゲームでは爆発、火花、紙吹雪などの視覚効果を作成するためにパーティクルシステムが利用されます。

Tutisella! はこの目的のために `ParticleEmitter` クラスを提供します。

```dart
final particles = ParticleEmitter(
  capacity: 1000,
);
```

`capacity` は同時にアクティブにできるパーティクルの最大数を指定します。

### パーティクルを生成する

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

| パラメータ | 説明 |
|---|---|
| `x`, `y` | パーティクルの初期位置 |
| `count` | 生成するパーティクル数 |
| `speed` | 初速度の上限値 |
| `direction` | 拡散方向（度単位） |
| `spread` | 拡散角度（度単位） |
| `gravity` | 垂直加速度 |
| `lifetime` | パーティクル寿命の秒単位の上限値 |
| `size` | パーティクルサイズの上限値 |
| `colors` | 使用できる色 |

パーティクルが移動できるように `update` を、表示できるように `draw` メソッドを呼び出す必要があります。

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

### 組み込みの爆発エフェクト

```dart
particles.explosion(
  400,
  300,
  count: 100,
);
```

### 組み込みの紙吹雪エフェクト

```dart
particles.confetti(
  400,
  300,
  count: 80,
);
```

### パーティクルをクリアする

```dart
particles.clear();
```

Tutisella! は寿命が尽きたパーティクルを後で再利用できるようにオブジェクトプールに保存します。

この手法は **Object Pooling** と呼ばれ、新しいオブジェクトを継続的に生成することによるメモリコストの削減に役立ちます。

[ソースコードを見る | ParticleEmitter](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/particles.dart)

## 14. ゲームの一時停止と管理

開始されたゲームループには `getGame()` 関数でアクセスできます。

```dart
final game = getGame('my-game');
```

該当する識別子を持つゲームが見つからない場合は `null` が返されます。

### 一時停止する

```dart
game?.pause();
```

### 再開する

```dart
game?.resume();
```

### 完全に停止する

```dart
game?.stop();
```

あるいはゲーム識別子を指定して停止することもできます。

```dart
stopGame('my-game');
```

### すべてのゲームを停止する

```dart
stopAllGames();
```

`pause()` で一時停止されたゲームは `resume()` で再開できます。`stop()` はゲームループを終了し、関連するイベントリスナーを削除します。停止されたゲームを再度開始するには `startGame()` を呼び出す必要があります。

これらの処理は通常の Block コンポーネントに結びつけることができます。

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

Tutisella! は、同じゲーム識別子で新しいゲームが開始されたときに前のループを停止します。

また、アプリ内のページ遷移時には現在のゲームループを自動的にクリーンアップします。

## 15. 実践例: 光キャッチ

これまでに学んだ機能を使って小さなゲームを開発してみましょう。

ゲームのルールは以下のようになります。

- プレイヤーは画面下部のプラットフォームを操作します。
- 上から落ちてくる光の球をキャッチしようとします。
- キャッチした球ごとに1ポイント獲得します。
- 逃した球ごとにライフを1つ失います。
- スコアが上がるにつれて球の初速度が上がります。
- プレイヤーのライフは3つです。
- キャッチに成功するたびにパーティクルエフェクトが生成されます。

以下のコードをそのまま `app.dart` 内で使用できます。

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

### ゲームの動作原理

プレイヤーが操作するプラットフォームは `fixed: true` として定義されています。

```dart
final paddle = PhysicsBody(
  x: 320,
  y: 326,
  width: 100,
  height: 16,
  fixed: true,
);
```

これにより、プラットフォームは重力の影響を受けません。位置はキーボードとポインタ入力に応じて自前で変更します。

光の球には `solid: false` が使用されています。

```dart
solid: false,
```

このプロパティにより、球とプラットフォームの接触を検知しつつ、物理的な跳ね返りが発生するのを防ぎます。

物理ワールドには2つのオブジェクトしか存在しないため、発生するすべての衝突がキャッチ成功を意味します。

```dart
onCollision: (_) {
  score++;

  drop();
},
```

`drop()` 関数で球を新しい開始位置に移動させます。

```dart
light.moveTo(
  16 + random.nextDouble() * 608,
  56,
);
```

プレイヤーがスコアを獲得するにつれて、球の初速度を上げます。

```dart
light.velocityY = 60.0 + min(score, 10) * 8;
```

この計算の結果、以下の速度値が得られます。

| スコア | 初速度 |
|---|---|
| 0 | 60 |
| 1 | 68 |
| 5 | 100 |
| 10 | 140 |
| 20 | 140 |

`min()` 関数が速度の上昇を制限します。これにより、ゲームが後半で制御できないほど速くなるのを防ぎます。

最後に、球の全体がゲーム領域の下端を通過したときにプレイヤーのライフを減らします。

```dart
if (light.top > game.canvas.height) {
  lives--;

  drop();
}
```

ライフ数がゼロに達すると、ゲームオーバーメッセージが描画され、ゲームループが一時停止されます。

リセットボタンは `startRound()` 関数を再度呼び出して新しいゲーム状態を作成します。

## 16. ゲーム開発時のパフォーマンス

リアルタイムゲームでは、1秒間に何百回もの計算と描画処理が実行されることがあります。

そのため、通常のWebアプリケーションでは小さなコストで済む一部の処理が、ゲームループ内では重大なパフォーマンス問題を引き起こす可能性があります。

### 毎フレーム新しいオブジェクトを作成しない

以下の使い方は、更新ステップごとに新しいオブジェクトを作成します。

```dart
update: (game, delta) {
  final player = PhysicsBody(
    x: 100,
    y: 100,
  );
},
```

オブジェクトはゲームループの外側で作成し、既存の値を更新する方が適切です。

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

### 毎フレーム setState を呼び出さない

```dart
update: (game, delta) {
  setState();
},
```

この使い方は、ページ全体が不要に再評価される原因となる可能性があります。

ゲーム内の継続的に変化するオブジェクトは `GameCanvas` を通じて描画してください。

通常の Block コンポーネントにあるスコアやインベントリなどの情報は、値が変化したときにのみ更新できます。

### 物理演算を制限する

物理ワールドに追加されるオブジェクト数が増えるにつれて、衝突計算のコストも増加する可能性があります。

Tutisella! は衝突候補を特定する際、オブジェクトを水平方向の境界でソートし、互いに衝突する可能性のないオブジェクトのペアを早い段階で除外します。

それに加えて、不要になったオブジェクトを物理ワールドから削除することが重要です。

```dart
world.remove(enemy);
```

すべてのオブジェクトを削除するには、以下のメソッドを使用できます。

```dart
world.clear();
```

### 必要に応じて更新頻度を設定する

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

更新頻度を高くすると、高速で移動するオブジェクトの物理シミュレーションを改善できます。その一方で、CPUコストは増加します。

Tutisella! の現在の `PhysicsWorld.step()` 実装では、1回の物理ステップを最大 `1 / 30` 秒として評価します。物理ベースのゲームで更新頻度を決める際には、この上限を考慮してください。

### ゲーム状態をサーバーと共有する

オンラインゲームやスコアボードを開発している場合は、クライアントから送信されるスコアがユーザーによって改ざんされる可能性があることを忘れないでください。

```dart
await Client.send(
  '/api/game/score',
  {
    'score': score,
  },
);
```

このリクエストは、クライアントが報告したスコアをサーバーに送信するだけです。そのスコアが本当にゲームのルールに従って獲得されたことを証明するものではありません。

対戦型ゲームで重要なゲームルール、スコア、報酬を確実に検証するには、サーバー側で追加の仕組みを構築する必要があります。

## 17. ソースコード

Tutisella! のゲームシステムは主に `lib/src/utils/animation/` ディレクトリにあります。

| ソースファイル | 役割 |
|---|---|
| [game_surface.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_surface.dart) | HTML Canvas 要素の作成 |
| [game_types.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_types.dart) | GameLoop、GameCanvas およびイベント型 |
| [game_web.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_web.dart) | ゲームループ、描画およびユーザー入力 |
| [physics.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/physics.dart) | 物理シミュレーションと衝突計算 |
| [particles.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/particles.dart) | パーティクルシステムとオブジェクトプール |
| [animation_server.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/animation_server.dart) | サーバー環境におけるゲームおよびアニメーション対応 |

## まとめ

Tutisella! でゲームを開発する際には、基本的に以下のワークフローを適用できます。

1. `Block.gameSurface()` でゲームサーフェスを作成する。
2. `pageStarted` 内でゲームオブジェクトを準備する。
3. `startGame()` でゲームループを開始する。
4. `update` 内でユーザー入力とゲームロジックを評価する。
5. 物理を使用する場合は `PhysicsWorld.step()` でシミュレーションを進める。
6. `draw` 内で `GameCanvas` を通じてゲームワールドを描画する。
7. 必要に応じて `ParticleEmitter` で視覚効果を作成する。
8. `pause()`、`resume()`、`stop()` メソッドでゲームループを管理する。

これらの仕組みを使って、プラットフォームゲーム、反射神経ゲーム、物理ベースのパズル、教育用シミュレーション、さまざまな2次元ブラウザゲームを開発できます。
