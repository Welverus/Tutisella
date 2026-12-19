# レスポンシブデザイン

Webアプリケーションを広いPC画面だけに合わせて設計すると、スマートフォンやタブレットのユーザーは文字のはみ出しやメニューの崩れに直面します。

Tutisella!は、追加のCSSメディアクエリを書かずにデバイスサイズを管理できるよう、`pxResponsive` 単位とリアクティブな `Page.info` 構造を合わせて提供します。

## 1. 画面ブレークポイントの決まり方

Tutisella!は、ブラウザの幅（`window.innerWidth`）を見てデバイス種別を3つのグループに分けます。

| プロパティ | 条件（ブラウザ） | サーバーのデフォルト |
|---|---|---|
| `Page.info.isMobile` | `width < 768` | `false` |
| `Page.info.isTablet` | `width >= 768` かつ `width < 1024` | `false` |
| `Page.info.isDesktop` | `width >= 1024` | `true` |

これに加えて、画面の向きやタッチ操作の情報も読み取ることができます。

```dart
final info = Page.info;
if (info.isPortrait) {
  print('縦画面: ${info.width}x${info.height}');
}
```

## 2. pxResponsive で1行のレスポンシブ寸法を指定する

`Margin`、`Padding`、`Width`、`Height`、`FontSize`、`Gap` などのピクセルベースのCSSクラスはすべて `.pxResponsive(...)` コンストラクタに対応しています。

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
      'レスポンシブ見出し',
      decoration: Decoration(
        fontSize: .pxResponsive(isDesktop: 48, isTablet: 36, isMobile: 26),
      ),
    ),
    .p('画面サイズが変わると寸法が自動的に更新されます。'),
  ],
)
```

### 値のフォールバック順序

3つのパラメータすべてを指定する必要はありません。あるデバイス用の値が指定されていない場合、Tutisella!は定められた優先順位に従って別の値を使用し、どれも指定されていなければ `0` を返します。

| アクティブなデバイス | 検索順序 |
|---|---|
| モバイル（`isMobile`） | `isMobile` -> `isTablet` -> `isDesktop` -> `0` |
| タブレット（`isTablet`） | `isTablet` -> `isMobile` -> `isDesktop` -> `0` |
| デスクトップ（`isDesktop`） | `isDesktop` -> `isTablet` -> `isMobile` -> `0` |

たとえば `isDesktop: 32` と `isMobile: 16` だけを指定した場合、タブレットではまず `isTablet` が探され、空であるため `isMobile`（`16`）の値が使われます。`isMobile: 12` だけを指定すると、すべてのデバイスで `12` が使われます。

## 3. Page.info でレイアウトを切り替える

寸法だけでなく、画面幅に応じてコンポーネント構造そのものを切り替えることもできます。デスクトップでは横並び（`row`）に配置されたカードをモバイルでは縦並び（`column`）にするのが最も一般的な例です。

```dart
Page(
  path: '/',
  builder: (data) {
    final info = Page.info;
    final items = [
      _kart('高速セットアップ'),
      _kart('単一言語 Dart'),
      _kart('自動 SEO'),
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

> `builder` 内で `Page.info` が読み取られた時点で、Tutisella!はこの依存関係を記録します。ブラウザウィンドウのサイズが変更される（`resize` または `orientationchange`）と、ページは自動的に再描画されます。

## 4. 利用可能なすべての Page.info プロパティ

| プロパティ | 型 | 説明 |
|---|---|---|
| `width` / `height` | `int` | ビューポートの幅と高さ（ピクセル単位）。 |
| `screenWidth` / `screenHeight` | `int` | 物理デバイスの画面の幅と高さ。 |
| `devicePixelRatio` | `double` | 画面のピクセル密度比。 |
| `isMobile` / `isTablet` / `isDesktop` | `bool` | 画面幅に基づくデバイスクラス。 |
| `isLandscape` / `isPortrait` | `bool` | 横向きまたは縦向きの画面方向。 |
| `isTouch` | `bool` | デバイスがタッチ入力に対応しているかどうか。 |
| `prefersDarkMode` | `bool` | ユーザーのダークモード設定。 |
| `prefersReducedMotion` | `bool` | 視差効果やアニメーションを減らす設定。 |
| `isOnline` / `isVisible` / `isFocused` | `bool` | ネットワーク接続、タブの表示状態、フォーカス状態。 |

## 5. サーバーとクライアントの動作

最初のHTMLレスポンスがサーバーで生成される時点では、ブラウザの実際の画面幅はまだわかりません。そのため、サーバー側では `Page.info` はデフォルト値（`width: 1024`、`height: 768`、`isDesktop: true`）で動作します。

ページがブラウザで開かれると、クライアントが実際の画面幅を計測します。初回レンダリングとブラウザのサイズが異なる場合、UIはすばやく更新されます。

> サーバー側で大きな固定ピクセル計算を行う代わりに、`.percent(90)`、`maxWidth: .px(500)`、または `.pxResponsive(...)` のような柔軟な寸法を使用すると、初回表示時のレイアウトの飛びを最小限に抑えられます。

## 6. よくある間違い

**ウィンドウを小さくしたのに `Page.info.isMobile` が変わりません。**
`Page.info` の値をページ外のグローバル変数に保存するのではなく、`builder` または `schema` 関数の中で毎回新しく読み取ってください。

**サーバー側でモバイル向けのUIが描画されません。**
サーバーリクエストの時点では画面幅が不明なため、最初のHTMLは常にデスクトップのデフォルトで生成されます。クライアントが読み込まれると実際のデバイスサイズに切り替わります。

**`pxResponsive` にパーセント値を指定できませんでした。**
`pxResponsive` はピクセル値専用に設計されています。パーセントやビューポート単位を使う場合は、`.percent(...)`、`.vw(...)`、または `Page.info.isMobile ? .percent(90) : .px(500)` のような書き方を使用してください。

## まとめ

| 用途 | 使用する機能 |
|---|---|
| デバイスごとにピクセル寸法を指定する | `.pxResponsive(isDesktop:, isTablet:, isMobile:)` |
| モバイルで別のブロックツリーを描画する | `if (Page.info.isMobile)` |
| リアルタイムの幅を取得する | `Page.info.width` |
| システムのダークモードを確認する | `Page.info.prefersDarkMode` |
| モーション軽減の設定を確認する | `Page.info.prefersReducedMotion` |
