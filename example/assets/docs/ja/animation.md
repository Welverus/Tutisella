# アニメーションクラス

ユーザーがインターフェースの変化に気づいたとき、変化が突然起こるのではなく滑らかに進むことで、心地よく分かりやすい体験を提供できます。開くメニュー、消える通知、スライドして移動するカードなどがその例です。

Tutisella! はこのような動きのためにブラウザ自身のアニメーションシステムを使用します。追加のライブラリは不要です。アニメーションシステム全体は2つのレイヤーで構成されています。

| レイヤー | いつ使うか |
|---|---|
| アニメーションブロック | 値が変化したときにインターフェースを滑らかに遷移させたいとき。 |
| `animate()` 関数 | ブロックをフレームごとに自分で動かしたいとき。 |

どちらのレイヤーも `Motion` クラスを使用します。まずはこれを見ていきましょう。

> パーティクルエフェクトと物理演算については、[ゲームプログラミング](/docs/game) のセクションで説明しています。このページではインターフェースのアニメーションに焦点を当てます。

## 1. Motion クラス

`Motion` は、動きの持続時間と、どのように加速・減速するかを決定します。

```dart
const Motion(
  duration: Duration(milliseconds: 300),
  easing: 'ease-in-out',
)
```

| パラメータ | 型 | 説明 |
|---|---|---|
| `duration` | `Duration` | 動きの持続時間。デフォルトは300ミリ秒です。 |
| `easing` | `String` | イージングカーブ。任意のCSSイージングを指定できます。 |

### プリセットモーション

ほとんどの場合、イージングカーブを自分で書く必要はありません。

| モーション | 持続時間 | 説明 |
|---|---|---|
| `Motion()` | 300 ms | 始まりと終わりが滑らかな汎用トランジション。 |
| `Motion.linear()` | 300 ms | 一定の速度で進みます。 |
| `Motion.smooth()` | 300 ms | `Motion()` と同じです。 |
| `Motion.fast()` | 200 ms | 速く始まり、滑らかに終わります。 |
| `Motion.easeIn()` | 300 ms | ゆっくり始まります。 |
| `Motion.easeOut()` | 300 ms | ゆっくり終わります。 |
| `Motion.spring()` | 約 700 ms | バネのように軽く揺れて止まります。 |
| `Motion.elastic()` | 約 700 ms | 強いバネの動きです。 |
| `Motion.bounce()` | 約 750 ms | 跳ねながら止まります。 |

プリセットモーションの持続時間は変更できます。

```dart
Motion.fast(duration: Duration(milliseconds: 120))
```

### スプリング、エラスティック、バウンス

これら3つのモーションは、持続時間の代わりに速度と強さを受け取ります。

```dart
Motion.spring(speed: 1.5, bounce: 0.5)
Motion.elastic(speed: 1)
Motion.bounce(speed: 1, strength: 0.8)
```

| パラメータ | 範囲 | 説明 |
|---|---|---|
| `speed` | 0.1 から 10 | 大きくなるほど動きが短くなります。 |
| `bounce` | 0 から 1 | バネがどれだけ揺れるかを決めます。 |
| `strength` | 0 から 1 | 跳ね返りの強さを決めます。 |

範囲外の値は自動的に制限されます。

### 独自のカーブを書く

CSSカーブを直接指定できます。

```dart
Motion.custom(
  easing: 'cubic-bezier(0.2, 0, 0, 1)',
  duration: Duration(milliseconds: 400),
)
```

カーブをDartの関数として定義することもできます。`Motion.sampled` は関数を一定間隔でサンプリングし、ブラウザが理解できるカーブに変換します。

```dart
Motion.sampled(
  duration: Duration(milliseconds: 500),
  curve: (t) => t * t,
)
```

`t` は動きの進行度です。0から1の間の値をとります。`samples` パラメータはサンプリング数を決めます。デフォルトは48で、2から120の間に制限されます。

## 2. アニメーションブロック

これが最も簡単な方法です。値を変更すると、Tutisella! が自動的にトランジションを行います。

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
              content: .h1('Merhaba!'),
            ),
            .button(
              text: 'Göster / Gizle',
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

ボタンを押すと `visible` の値が変わり、`setState()` がインターフェースを再評価します。見出しは突然消えるのではなく、300ミリ秒かけてフェードアウトします。

アニメーションブロックはコンテンツを `div` で囲み、対象のCSSプロパティにトランジションを定義します。そのため、ブロックの中に任意の別ブロックを配置できます。

### 共通パラメータ

すべてのアニメーションブロックには共通のパラメータがあります。

| パラメータ | 説明 |
|---|---|
| `id` | ブロックのID。任意です。 |
| `content` | 動かすコンテンツ。必須です。 |
| `motion` | トランジションの持続時間とカーブ。デフォルトは `Motion()` です。 |

### ブロック一覧

| ブロック | 変更するプロパティ | 専用パラメータ |
|---|---|---|
| `animatedOpacity` | 不透明度 | `opacity` (0 から 1 の間) |
| `animatedScale` | スケール | `scale`, `origin` |
| `animatedRotation` | 回転 | `turns` (回転数), `origin` |
| `animatedSlide` | スライド | `x`, `y` (ピクセル) |
| `animatedPadding` | 内側の余白 | `padding`, `top`, `right`, `bottom`, `left` |
| `animatedContainer` | 複数のCSSプロパティ | `decoration`, `properties` |
| `animatedPositioned` | 位置とサイズ | `left`, `right`, `top`, `bottom`, `width`, `height` |
| `animatedAlign` | 配置 | `x`, `y` (-1 から 1 の間), `decoration` |
| `animatedSwitcher` | コンテンツの切り替え | `switchKey` |
| `animatedSize` | サイズ | `animateWidth` |
| `animatedCrossFade` | 2つのコンテンツ間の遷移 | `showSecond`, `first`, `second` |

いくつかの例です。

```dart
.animatedScale(
  scale: hovered ? 1.2 : 1,
  motion: Motion.spring(),
  content: .p('Beni büyüt'),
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
  content: .p('Aşağıdan gelir'),
)
```

`turns` の値は回転数です。0.5 は半回転、つまり180度を意味します。

### animatedContainer

このブロックは `Decoration` を受け取り、変化したCSSプロパティを滑らかに遷移させます。

```dart
.animatedContainer(
  decoration: Decoration(
    width: .px(selected ? 200 : 100),
    height: .px(100),
    backgroundColor: selected ? Colors.turquoise : Color(0x444444),
  ),
  motion: Motion.smooth(),
  content: .p('Kutu'),
)
```

デフォルトでは、幅、高さ、色、枠線、影、余白、不透明度、変形プロパティが監視されます。特定のプロパティだけを監視したい場合は `properties` パラメータを使用します。

```dart
.animatedContainer(
  properties: ['background-color'],
  decoration: Decoration(
    backgroundColor: active ? Colors.turquoise : Color(0x444444),
  ),
  content: .p('Sadece renk geçişi'),
)
```

### animatedAlign

`x` と `y` の値は -1 から 1 の間です。`(-1, -1)` が左上、`(0, 0)` が中央、`(1, 1)` が右下になります。

```dart
.animatedAlign(
  x: right ? 1 : -1,
  y: 0,
  decoration: Decoration(
    width: .px(300),
    height: .px(80),
  ),
  content: .p('Nokta'),
)
```

## 3. コンテンツの変化をアニメーション化する

トランジションの中には、単一の値の変化だけでは表現できないものもあります。そのために3つの専用ブロックがあります。

### animatedSwitcher

`switchKey` が変化したとき、コンテンツが滑らかに切り替わります。

```dart
.animatedSwitcher(
  switchKey: 'sayfa-$pageIndex',
  motion: Motion.fast(),
  content: .p('Sayfa $pageIndex'),
)
```

キーが同じままである限り、コンテンツが変わってもアニメーションは再生されません。キーはコンテンツを識別する値から生成してください。

### animatedSize

コンテンツが伸縮したときにサイズが急激に変化せず、滑らかに適応します。デフォルトでは高さのみがアニメーション化されます。

```dart
.animatedSize(
  motion: Motion.smooth(),
  animateWidth: false,
  content: .column(
    contents: [
      .p('Başlık'),
      if (expanded) .p('Ayrıntılı açıklama burada görünür.'),
    ],
  ),
)
```

### animatedCrossFade

2つのコンテンツのうち一方がフェードアウトし、もう一方がフェードインします。両者は同じ領域を共有します。

```dart
.animatedCrossFade(
  showSecond: loggedIn,
  first: .p('Giriş yap'),
  second: .p('Hoş geldin!'),
  motion: Motion.smooth(),
)
```

非表示のコンテンツはクリックできず、スクリーンリーダーからも隠されます。

## 4. animate() によるフレームごとの動き

アニメーションブロックは2つの状態間を遷移します。より複雑な動きには `animate()` 関数を使用します。例えば、揺れるボックスや画面に滑り込むカードなどです。

`animate()` はID (`id`) を使ってブロックを見つけます。そのため、動かしたいブロックに `id` を指定する必要があります。

```dart
.column(
  contents: [
    .p('Beni salla', id: 'kutu'),
    .button(
      text: 'Salla',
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

ここでは `setState()` を呼び出す必要はありません。`animate()` はインターフェースを再構築せず、ブラウザ上の既存の要素を直接動かします。

### MotionFrame

各フレームは、その時点でのCSSの値を定義します。

| パラメータ | 型 | 説明 |
|---|---|---|
| `styles` | `Map<String, String>` | CSSプロパティと値。必須です。 |
| `offset` | `double?` | 動きの中でのフレームの位置。0が開始、1が終了です。 |
| `easing` | `String?` | このフレームから次の区間へのイージングカーブ。 |

`offset` を指定しない場合、フレームは均等な間隔で配置されます。少なくとも2つのフレームを指定する必要があります。それより少ない場合、アニメーションは開始されません。

```dart
frames: [
  MotionFrame(offset: 0, styles: {'opacity': '0'}),
  MotionFrame(offset: 0.8, styles: {'opacity': '1'}),
  MotionFrame(offset: 1, styles: {'opacity': '1'}),
]
```

### animate() のパラメータ

| パラメータ | デフォルト | 説明 |
|---|---|---|
| `id` | 必須 | 動かすブロックのID。 |
| `frames` | 必須 | `MotionFrame` のリスト。 |
| `motion` | `Motion()` | 持続時間とカーブ。 |
| `delay` | ゼロ | 開始前の待機時間。 |
| `repeat` | `1` | 繰り返し回数。`0` は無限ループを意味します。 |
| `direction` | `normal` | 動きの方向。 |
| `keepEnd` | `false` | `true` の場合、動きの終了後に最後のフレームで停止します。 |
| `respectReducedMotion` | `true` | ユーザーが視差効果を減らす設定にしている場合、アニメーションをスキップします。 |

### 方向

| 値 | 意味 |
|---|---|
| `MotionDirection.normal` | 最初から最後まで。 |
| `MotionDirection.reverse` | 最後から最初まで。 |
| `MotionDirection.alternate` | 往路と復路を交互に。 |
| `MotionDirection.alternateReverse` | 最初に復路、次に往路。 |

無限に呼吸するように伸縮するボックスは次のように書きます。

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

### 終了後に最後のフレームを維持する

デフォルトでは、動きが終わると要素は元の状態に戻ります。最後の状態を維持したい場合は `keepEnd: true` を使用します。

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

### 同じブロックへの新しいアニメーション

あるブロックに対して新しく `animate()` を呼び出すと、そのブロックで実行中だった前のアニメーションはキャンセルされます。同時に2つのアニメーションが衝突することはありません。

## 5. MotionPlayer による制御

`animate()` は `MotionPlayer` を返します。これを保持してアニメーションを管理できます。この関数は `Future` を返すため、`await` で待機します。

```dart
MotionPlayer? oyuncu;

.button(
  text: 'Başlat',
  onClick: (details) async {
    oyuncu = await animate('kutu', frames: kareler, repeat: 0);
  },
),
.button(
  text: 'Duraklat',
  onClick: (details) => oyuncu?.pause(),
),
```

| メンバー | 説明 |
|---|---|
| `finished` | アニメーション終了時に完了する `Future<bool>`。正常終了で `true`、キャンセルで `false` を返します。 |
| `isPlaying` | アニメーションが現在再生中かどうか。 |
| `pause()` | 一時停止します。 |
| `resume()` | 停止した位置から再開します。 |
| `reverse()` | 方向を反転させます。 |
| `cancel()` | キャンセルします。要素は元の状態に戻ります。 |
| `finish()` | 即座に最後のフレームへ移動します。 |
| `seek(zaman)` | 指定した時点へ移動します。 |
| `setSpeed(hız)` | 再生速度を変更します。1が通常、2が2倍速です。 |

アニメーションの終了後に何か処理を行いたい場合は、`finished` の値を待つだけで済みます。

```dart
final oyuncu = await animate('kutu', frames: kareler);
final bitti = await oyuncu?.finished ?? false;
if (bitti) {
  print('Animasyon tamamlandı.');
}
```

### 単一ブロックの停止

```dart
stopAnimation('kutu');
stopAllAnimations();
```

`stopAnimation` は1つのブロックのアニメーションを、`stopAllAnimations` はページ上のすべてのアニメーションをキャンセルします。

## 6. MotionPath による曲線上の移動

`MotionPath.quadratic` は、開始点と終了点の間の曲線パス用のフレームを自動生成します。制御点によって、曲線がどの方向に曲がるかが決まります。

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

座標はピクセル単位で、ブロックの現在位置を基準に計算されます。`samples` で曲線のフレーム数を指定できます。デフォルトは32で、2から120の間に制限されます。

## 7. MotionTimeline による順次および同時再生

複数のアニメーションを順序立てて実行するには `MotionTimeline` を使用します。各ステップは、アニメーションを開始する関数です。

### 順次再生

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

`a` が終わると `b` が始まります。

### 同時再生

```dart
await zaman.play(parallel: true);
```

すべてのステップが同時に開始されます。

`play()` は `Future<bool>` を返します。すべてのステップが中断されずに完了すると `true` を返します。いずれかがキャンセルされたり見つからなかったりすると `false` を返します。タイムラインがすでに実行中のときに再度 `play()` を呼び出すと、即座に `false` を返します。

| メンバー | 説明 |
|---|---|
| `play({parallel})` | タイムラインを開始します。 |
| `pause()` | 実行中のステップを一時停止します。 |
| `resume()` | 一時停止中のステップを再開します。 |
| `cancel()` | タイムラインと実行中のステップをキャンセルします。 |

## 8. 視差効果を減らす設定の尊重

一部のユーザーは、動くコンテンツによる不快感を避けるため、OSで「視差効果を減らす（モーションを減らす）」設定を有効にしています。Tutisella! はこの設定を尊重します。

- 設定が有効な場合、`animate()` の呼び出しは持続時間や遅延なしで一度に適用されます。
- `animatedSwitcher` と `animatedSize` のトランジションはスキップされます。

アニメーションが情報を伝えており、どのような状況でも表示される必要がある場合は `respectReducedMotion: false` を指定できます。ただし、本当に必要な場合にのみ使用してください。

## 9. サーバーとクライアント

アニメーションはブラウザ上で動作します。

- アニメーションブロックの初期値はサーバー側でHTMLとして生成されます。
- `animate()`、`stopAnimation()`、`stopAllAnimations()` はサーバー上では何も行いません。`animate()` はサーバー上で `null` を返します。

そのため、`animate()` 関数はイベントハンドラ内または `pageStarted` の中で呼び出してください。ページ構築時、つまり `builder` の中で呼び出すと、要素がまだブラウザ上に存在しないため何も起こりません。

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
    .h1('Hoş geldin', id: 'baslik'),
  ],
)
```

## 10. よくある間違い

**アニメーションがまったく再生されない。**
`animate()` に渡した `id` の値が、ブロックの `id` と一致しているか確認してください。見つからないIDを指定してもエラーにはならず、`null` が返されるだけです。

**アニメーションブロックでトランジションが見えない。**
値を変更した後に `setState()` を呼び出しているか確認してください。また、`animatedOpacity` なら `opacity`、`animatedScale` なら `scale` のように、正しいパラメータが変更されているかも確認してください。

**アニメーション終了後に元の状態に戻ってしまう。**
`keepEnd: true` を使用してください。

**フレームを1つだけ渡したらアニメーションが始まらなかった。**
少なくとも2つの `MotionFrame` が必要です。

**動きが硬すぎる。**
`Motion.spring()` の代わりに `Motion.smooth()` や `Motion.easeOut()` を試してください。ほとんどのインターフェースでは、持続時間を200から400ミリ秒の間に保つと十分です。

**一部のユーザーでアニメーションがまったく表示されない。**
ユーザーのOSで視差効果を減らす設定が有効になっている可能性があります。これは想定通りの動作です。
