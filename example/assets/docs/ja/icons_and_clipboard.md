# アイコンとクリップボード

UI上の各アイコンのために外部ファイルやフォントパッケージを追加する必要はありません。Tutisella!には、1500種類以上の組み込みベクターアイコンと、ブラウザのクリップボードへアクセスするためのシンプルな `Clipboard` クラスが用意されています。

| ツール | 用途 |
|---|---|
| `Icons` と `.icon()` | 組み込みのベクターアイコン（`svg`）を表示します。 |
| `Clipboard` | クリップボードへのテキストコピー、読み取り、クリアを行います。 |

## 1. アイコン（Icons）

アイコンを表示するには `Block.icon(...)` または省略形の `.icon(...)` を使用します。

```dart
.icon(
  Icons.user,
  size: 28,
  color: Colors.turquoise,
)
```

| パラメータ | デフォルト | 説明 |
|---|---|---|
| `icon` | 必須 | `Icons` クラスから選択する `IconData` アイコン。 |
| `id` | `null` | ブロックのID。 |
| `weight` | `.regular` | アイコンの太さとスタイル（`IconWeight`）。 |
| `size` | `24` | 幅と高さ（ピクセル）。 |
| `color` | `null` | アイコンの色。空の場合は親ブロックのテキスト色を引き継ぎます。 |
| `label` | `null` | スクリーンリーダー向けのアクセシビリティ説明。 |
| `decoration` | `null` | 追加のCSSプロパティ。 |
| `attributes` | `null` | HTML属性とイベント。 |
| `onClick` | `null` | クリックイベント。 |

> `color` を指定しない場合、アイコンは `currentColor` を使用します。つまり、ボタンやテキストの中に配置すると、その場所の色を自動的に引き継ぎます。

### アイコンのウェイト（IconWeight）

各アイコンには6種類の太さと見た目があります。

| 値 | 説明 |
|---|---|
| `IconWeight.regular` | 標準の線の太さ（デフォルト）。 |
| `IconWeight.thin` | 細い線。 |
| `IconWeight.light` | やや細い線。 |
| `IconWeight.bold` | 太い線。 |
| `IconWeight.fill` | 塗りつぶし。 |
| `IconWeight.duotone` | 2トーン（半透明の塗りつぶし付き）。 |

```dart
.row(
  gap: .px(12),
  contents: [
    .icon(Icons.heart, weight: .thin),
    .icon(Icons.heart, weight: .regular),
    .icon(Icons.heart, weight: .bold),
    .icon(Icons.heart, weight: .fill, color: Color(0xEF4444)),
    .icon(Icons.heart, weight: .duotone, color: Colors.turquoise),
  ],
)
```

### ボタン内でアイコンを使う

`.button(...)` の `contents` を使ってアイコンとテキストを配置できます。

```dart
.button(
  contents: [
    .icon(Icons.trash, size: 18),
    .span('削除'),
  ],
  onClick: (details) {
    print('削除しました。');
  },
)
```

### アクセシビリティ

アイコンが単なる視覚的な装飾である場合は、`label` を空のままにできます（スクリーンリーダーからは非表示になります）。アイコン単独で意味を持つ場合（たとえばアイコンのみのボタン）は、`label` を指定する必要があります。

```dart
.icon(
  Icons.magnifyingGlass,
  size: 20,
  label: '検索',
)
```

## 2. クリップボード（Clipboard）

`Clipboard` クラスを使うと、ユーザーのシステムクリップボードへのテキスト書き込み、クリップボード内のテキスト読み取り、クリップボードのクリアができます。

| メソッド | 戻り値 | 説明 |
|---|---|---|
| `Clipboard.copy(text)` | `Future<bool>` | 指定されたテキストをクリップボードにコピーします。成功すると `true` を返します。 |
| `Clipboard.paste()` | `Future<String?>` | クリップボード内のテキストを読み取ります。失敗すると `null` を返します。 |
| `Clipboard.clear()` | `Future<bool>` | 空文字でクリップボードをクリアします。 |

### クリップボードへのコピー

```dart
bool copied = false;

Page(
  path: '/',
  builder: (data) => [
    .button(
      contents: [
        .icon(copied ? Icons.check : Icons.copy, size: 18),
        .span(copied ? 'コピーしました' : 'リンクをコピー'),
      ],
      onClick: (details) async {
        final ok = await Clipboard.copy('https://welverus.com');
        if (ok) {
          copied = true;
          setState();
          showSuccessToast('クリップボードにコピーしました。');
        } else {
          showErrorToast('コピーの権限がありません。');
        }
      },
    ),
  ],
)
```

### クリップボードからの読み取りとクリア

```dart
.row(
  gap: .px(8),
  contents: [
    .button(
      contents: [
        .icon(Icons.clipboard, size: 18),
        .span('貼り付け'),
      ],
      onClick: (details) async {
        final text = await Clipboard.paste();
        if (text != null) {
          State('code-input').setValue(text);
        }
      },
    ),
    .button(
      text: 'クリップボードをクリア',
      onClick: (details) async {
        await Clipboard.clear();
        showInfoToast('クリップボードをクリアしました。');
      },
    ),
  ],
)
```

### ブラウザの権限とセキュリティルール

ブラウザはクリップボードを保護するために次のルールを適用します。

- クリップボードへのアクセスは安全な接続（`https://` またはローカル開発用の `http://localhost`）でのみ動作します。
- `Clipboard.paste()` が呼び出されると、ブラウザはユーザーにクリップボード読み取りの許可を求めます。ユーザーが拒否すると `null` が返ります。
- クリップボード操作はページ読み込み時ではなく、ユーザーがクリックするボタンのような直接的な操作の中で呼び出してください。

## 3. サーバーとクライアント

- **アイコン** はサーバー側で直接SVGのHTMLコードとして生成され、サーバーとクライアントの両方で動作します。
- **クリップボード（`Clipboard`）** はブラウザでのみ動作します。サーバーで呼び出されると警告ログが出力され、`copy` と `clear` は `false`、`paste` は `null` を返します。

## 4. よくある間違い

**`Clipboard.copy` や `paste` が常に `false` / `null` を返します。**
サイトがローカル以外のドメインで `http://` 経由で開かれているか、ユーザーがクリップボードの権限を拒否している可能性があります。ローカルでは `http://localhost:8884`、本番では `https://` を使用し、呼び出しは直接クリックイベント内で行ってください。

**アイコンの色がボタンや文字と合いません。**
`color` パラメータを手動で指定すると、親ブロックの色を上書きします。親ブロックの色に合わせるには `color` パラメータを空のままにしてください。

**`Icons` の中から探しているアイコンが見つかりません。**
Tutisella!はPhosphorアイコンセットを使用しています。アイコン名は小文字始まりのキャメルケース（`magnifyingGlass`、`house`、`arrowRight`）になっています。

## まとめ

| 用途 | 使用するコード |
|---|---|
| 画面にアイコンを配置する | `.icon(Icons.user, size: 24)` |
| アイコンのスタイルを選ぶ | `weight: .bold`, `.fill`, `.duotone` |
| テキストをクリップボードにコピーする | `await Clipboard.copy('テキスト')` |
| クリップボードからテキストを読み取る | `await Clipboard.paste()` |
| クリップボードを空にする | `await Clipboard.clear()` |
