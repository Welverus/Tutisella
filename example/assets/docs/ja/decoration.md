# スタイルと Decoration

ページやブロックは、何を表示するかだけでなく、画面上でどのように見えるかも重要です。すべての要素に生の CSS テキストを記述すると、タイプミスを招きやすく、型チェックも機能しなくなります。

Tutisella! はこのために、型安全で予測可能な `Decoration` クラスを提供しています。幅や影、色からスクロールバーに至るまで、すべての CSS プロパティを Dart 内で自動補完のサポートを受けながら直接記述できます。

## 1. Decoration の適用方法

`Decoration` は `Page` クラスとすべての `Block` コンポーネントの両方で使用できます。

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

> ドット省略記法（`.px`、`.of`、`.center`）を使用すると、Dart はパラメータから期待される CSS の型を自動的に推論します。

### 基本的なスタイルメソッド

| メソッド | 戻り値 | 説明 |
|---|---|---|
| `copyWith(...)` | `Decoration` | 指定されたフィールドを変更し、新しいコピーを生成します。 |
| `merge(other)` | `Decoration` | 2 つの `Decoration` オブジェクトを、競合する生ルールを更新しながら結合します。 |
| `toMap()` | `Map<String, String>` | 生成された CSS プロパティをキーと値のマップとして返します。 |
| `toCss()` | `String` | インラインの `style` 属性用に結合された CSS テキストを生成します。 |

## 2. サイズと余白の単位

幅、高さ、余白、フォントサイズなどのフィールドはすべて独自の型付き値クラスを持っており、共通のサイズコンストラクタを提供します。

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

### 主な対応単位

| コンストラクタ | CSS での対応表現 | 用途 |
|---|---|---|
| `.px(16)` | `16px` | 固定ピクセルサイズ |
| `.pxResponsive(...)` | `16px` | デバイスに応じて調整されるピクセルサイズ |
| `.percent(50)` | `50%` | コンテナに対するパーセント比率 |
| `.vw(80)` / `.vh(100)` | `80vw` / `100vh` | ビューポートの幅と高さ |
| `.dvw(100)` / `.dvh(100)` | `100dvw` / `100dvh` | 動的モバイルビューポート単位 |
| `.em(1.2)` / `.rem(1)` | `1.2em` / `1rem` | フォントサイズに依存する単位 |
| `.ch(60)` / `.pt(12)` | `60ch` / `12pt` | 文字幅およびポイント単位 |

`Margin` や `Padding` のような 4 方向のフィールドには、`.symmetric(vertical: ..., horizontal: ...)` や `.only(top: ..., right: ..., bottom: ..., left: ...)` のショートカットも用意されています。

## 3. 色（Color と Colors）

`Color` クラスは、背景、テキスト、枠線、影、線など、色を受け取るすべてのプロパティと直接互換性があります。

```dart
Decoration(
  color: Colors.turquoise,
  backgroundColor: Color(0x0A0A0A),
  borderColor: Color.rgba(255, 255, 255, 0.12),
)
```

### Color の生成方法

| 使用例 | 説明 |
|---|---|
| `Color(0x0A0A0A)` | 24 ビット整数の 16 進数値から色を生成します。 |
| `Color.fromHex('#00D2D3')` | 文字列形式の 16 進数コード（3、4、6、または 8 桁）を読み取ります。 |
| `Color.rgb(0, 210, 211)` | 赤、緑、青のチャンネル（0 から 255 まで）で生成します。 |
| `Color.rgba(0, 210, 211, 0.5)` | 不透明度（`0.0` から `1.0`）を指定して色を生成します。 |
| `Color.fromARGB(255, 0, 210, 211)` | アルファチャンネル付きの従来の 0-255 整数形式を使用します。 |
| `Color.hsl(180, 100, 41)` | 色相、彩度、輝度の値で生成します。 |
| `Colors.turquoise` | 標準の名前付き CSS カラー定数から選択します。 |

> 無効な 16 進数コードや範囲外のチャンネル値が渡された場合、Tutisella! はエラーをスローする代わりに警告ログを出力し、安全に `Colors.transparent` を返します。

## 4. グラデーション（Gradient）

背景やテキスト上に多色のグラデーションを作成するには、`gradient` パラメータを使用します。

```dart
Decoration(
  gradient: Gradient.linear(
    [Colors.turquoise, Color(0x3B82F6)],
    angle: 135,
  ),
)
```

| コンストラクタ | 説明 |
|---|---|
| `Gradient.linear(colors, {angle = 180})` | 指定された角度で線形グラデーションを作成します。 |
| `Gradient.radial(colors)` | 中心から外側へ向かう円形グラデーションを作成します。 |
| `Gradient.conic(colors, {angle = 0})` | 時計回りの角度による扇形グラデーションを作成します。 |

`Gradient` は少なくとも 2 色を必要とします。1 色のみが渡された場合やリストが空の場合は警告を出し、グラデーションを無効にします。画像（`img`）に適用した場合はフィルターレイヤーとして機能し、`imageOpacity` で濃さを調整できます。

## 5. 枠線、影、ぼかし、および動き

カード、ポップアップウィンドウ、インタラクティブなボタンでよく使われる複合プロパティも型付けされています。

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

| プロパティ | よく使われるヘルパー | 説明 |
|---|---|---|
| `border` | `Border.of(width:, style:, color:)` | 1 行で太さ、線の種類、色を指定します。 |
| `boxShadow` | `BoxShadow.offset(...)` / `.combine([...])` | 単一または複数のボックスシャドウを定義します。 |
| `backdropFilter` | `BackdropFilter.blur(10)` | 背景をぼかしたり、明るさを調整したりします。 |
| `transform` | `Transform.rotate`, `.translateX`, `.translateY` | 要素を回転または移動させます。 |
| `transition` | `Transition.seconds(0.2)` / `.easeInOut` | 状態変化時に滑らかなトランジションを提供します。 |

## 6. カスタムスクロールバー（ScrollBar）

ページやスクロール可能なブロックのスクロールバーを `scrollBar` で非表示にしたり、テーマに合わせて色を変更したりできます。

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

スクロールバーを完全に非表示にするには、`ScrollBar(visible: false)` を指定するだけで十分です。

## 7. 生の CSS ルール（raw）

まだ専用コンストラクタで書きたくない場合や、ブラウザ固有の新しい CSS ルールを追加する必要がある場合は、`raw` マップを使用できます。

```dart
Decoration(
  padding: .px(16),
  raw: {
    'aspect-ratio': '16 / 9',
    'scroll-snap-align': 'start',
  },
)
```

`raw` 内に記述したルールは最終的なインラインスタイルに追加されます。ただし、頻繁に使用するスタイルは可能な限り型付きパラメータで記述することで、エラーを早期に発見できます。

## 8. よくある間違い

**数値のサイズを直接渡したが受け入れられなかった。**
`width: 100` の代わりに `width: .px(100)` や `width: .percent(100)` のように単位を示すコンストラクタを使用する必要があります。

**`margin` には負の値を指定できたが、`padding` では受け付けられない。**
CSS 標準の仕様により `margin` は負の値を取ることができますが、`padding`、`width`、`height` などのフィールドでは最小値が `0` に制限されます。負の値を指定すると Tutisella! は警告を出し、`0` を使用します。

**グラデーションや影が表示されない。**
`Gradient` には少なくとも 2 色を指定していること、`BoxShadow` にはぼかし（`blur`）または位置（`x`、`y`）の値に `0` 以外の意味のある値が設定されていることを確認してください。

**`copyWith` で `raw` フィールドを追加したら古いルールが消えた。**
`copyWith` は渡された新しい `raw` マップで古いものを置き換えます。2 つの `Decoration` オブジェクトの生のルールを失わずに結合するには `merge()` メソッドを使用してください。

## まとめ

| 目的 | 使用する機能 |
|---|---|
| サイズと余白を定義する | `.px()`, `.percent()`, `.vw()`, `.vh()`, `.symmetric()`, `.only()` |
| 画面に応じてピクセルを指定する | `.pxResponsive(isDesktop:, isTablet:, isMobile:)` |
| 色を定義する | `Color(...)`, `Color.rgba(...)`, `Colors` |
| 多色の背景を追加する | `Gradient.linear`, `Gradient.radial`, `Gradient.conic` |
| 枠線と影を指定する | `Border.of(...)`, `BoxShadow.offset(...)` |
| スクロールバーを非表示にする | `ScrollBar(visible: false)` |
| 未対応の生 CSS を記述する | `Decoration(raw: {...})` |
