# アセットとインポート

サイトに含まれるのは Dart コードだけではありません。画像、JSON ドキュメント、Markdown ファイル、フォント、外部 CSS/JS ファイルもアプリケーションの一部です。

Tutisella! は、プロジェクトファイルの読み込みと公開に `Assets`、外部またはローカルリソースをページの `head` セクションへ追加するために `Import` クラスを提供します。

## 1. 静的ファイルの公開（Assets.get）

プロジェクトルートの `assets/` フォルダは、サーバー起動時に `/assets/...` アドレスを通じて自動的に外部へ公開されます。

```dart
Block.image(
  '/assets/images/logo.png',
  alt: 'Logo',
)
```

ファイル名にスペースや特殊文字が含まれている場合は、アドレスを安全にエンコードするために `Assets.get` ヘルパーを使用できます。

```dart
final url = Assets.get('images/kapak görseli.png');
```

この呼び出しは `/assets/images/kapak%20g%C3%B6rseli.png` というアドレスを生成します。

## 2. ファイルと JSON の読み込み（`readFile` と `readJson`）

`Assets` は、`assets/` フォルダ内のテキストファイルと JSON ファイルを読み込むための 2 つの非同期メソッドを提供します。

```dart
final markdown = await Assets.readFile('docs/quick_started.md');
final items = await Assets.readJson('docs.json') as List;
```

| メソッド | 戻り値 | 説明 |
|---|---|---|
| `Assets.get(path)` | `String` | 指定されたファイルパスに対して安全な `/assets/...` アドレスを生成します。 |
| `Assets.readFile(path)` | `Future<String>` | ファイルをテキストとして読み込みます。 |
| `Assets.readJson(path)` | `Future<dynamic>` | ファイルを読み込み、`jsonDecode` でデコードします。 |

> セキュリティ上の理由により、`..`、`.`、`\`、または `:` を含むパスは許可されません。無効なパスが渡された場合は `ArgumentError` がスローされます。

### サーバーとクライアントにおける `Assets` の違い

`Assets.readFile` と `Assets.readJson` はどちらの環境でも動作しますが、背後では異なる方法を使用します。

- **サーバー上:** `assets/` フォルダからファイルシステムを直接読み取って応答します。ページ描画前に `handle` 内でデータを読み込み、`Server.getPage(..., data: ...)` で渡す方が高速であり、検索エンジン向けにも初期 HTML 内に準備済みのコンテンツを提供できます。
- **クライアント（ブラウザ）上:** `/assets/...` アドレスへ `GET` リクエスト（`fetch`）を送信してファイルをダウンロードします。

クライアント側でページが描画されるたびに繰り返し `fetch` を行わないようにするには、読み込み処理を `initState` 内で行って `setState()` を呼び出すか、サーバー側の `handle` から `data` 経由で直接データを渡してください。

## 3. 組み込みパッケージアセット（`getTutisellaAsset`）

Tutisella! パッケージ自体に同梱されているロゴや組み込みアセットへサーバーからアクセスするには、`getTutisellaAsset` を使用します。

```dart
final path = await getTutisellaAsset('images/logo/tutisella-logo-4096x4096.svg');
```

ブラウザ側では、これらの組み込みファイルは `/_tutisella/assets/...` プレフィックス付きで配信されます。たとえば、デフォルトのロゴアドレスには `/_tutisella/assets/images/logo/tutisella-logo-4096x4096.svg` からアクセスできます。

## 4. ページへのリソース追加（`Import`）

ページにカスタムの Google Font、ローカルフォント、外部 CSS、JavaScript、またはアイコンを追加するには、`Page` 内の `imports` リストを使用できます。

```dart
Page(
  path: '/',
  imports: [
    Import.googleFont('Ubuntu Mono', weights: [400, 700]),
    Import.localFont('OzelFont', 'fonts/ozel.woff2', weight: 600),
    Import.css('/assets/styles/custom.css'),
    Import.js('/assets/scripts/analytics.js'),
    Import.favicon('/assets/favicon.ico'),
  ],
  builder: (_) => [
    .h1('Özel Kaynaklar'),
  ],
)
```

| コンストラクタ | 説明 |
|---|---|
| `Import.googleFont(name, {weights})` | Google Fonts 経由で `display=swap` 付きでフォントを読み込みます。 |
| `Import.localFont(name, path, {weight, italic})` | `assets/` 内のローカルフォントファイル用に `@font-face` を生成します。 |
| `Import.css(url)` | 外部またはローカルの CSS スタイルファイルをページにリンクします。 |
| `Import.js(url, {defer = true})` | JavaScript ファイルをリンクします。デフォルトで `defer` が付与されます。 |
| `Import.favicon(url)` | ページにカスタムのタブアイコンを追加します。 |

`Import.localFont` は第 2 引数として `assets/` フォルダからの相対ファイルパス（`fonts/ozel.woff2` など）を受け取り、`Assets.get` を使ってアドレスを自動生成します。

## 5. よくある間違い

**`Assets.readFile('/assets/docs/a.md')` と書いたが見つからない。**
`Assets.readFile` と `Assets.readJson` はすでに `assets/` フォルダの内部を基準としています。先頭に `/assets/` を付けずに `'docs/a.md'` または `'docs.json'` のように記述してください。

**`Assets.readJson` の呼び出しがブラウザでクリックのたびに再実行される。**
読み込み処理を `builder` 本体に直接書くと、`setState()` のたびにネットワークリクエストが再発行されます。読み込みはサーバー側の `handle` 内で行って `data` で渡すか、`initState` 内で一度だけ読み込んでください。

**`Import.localFont` を追加したがフォントが表示されない。**
`Import.localFont` はファイルをページに登録するだけです。テキストでこのフォントを使用するには、`TutisellaTheme` または `Decoration` 内に `fontFamily: .named('OzelFont')` の指定も追加する必要があります。

**`assets/` フォルダに新しい画像を入れたがサーバーが 404 を返す。**
サーバー起動時に `assets/` フォルダが存在している必要があります。新しく追加したフォルダが認識されているか確認し、`assets/` 以降のパスを大文字・小文字を区別して正確に記述してください。

## まとめ

| 目的 | 使用する API |
|---|---|
| 画像やメディアのアドレスを生成する | `Assets.get('images/a.png')` |
| テキストや Markdown ファイルを読み込む | `await Assets.readFile('docs/giris.md')` |
| JSON データを読み込む | `await Assets.readJson('data.json')` |
| パッケージ内の組み込みアセットパスを取得する | `await getTutisellaAsset('...')` |
| Google Fonts を読み込む | `Import.googleFont('...')` |
| ローカルフォントを読み込む | `Import.localFont('Ad', 'fonts/a.woff2')` |
| カスタム CSS や JS を追加する | `Import.css(...)` / `Import.js(...)` |
