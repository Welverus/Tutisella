# よくあるエラー

開発中に遭遇する多くのエラーは、Tutisella! のサーバーとクライアントの分離、およびリアクティブな動作仕組みに起因しています。このページでは、最もよく見られるエラーメッセージとその解決方法をトピック別に確認できます。

## 1. ビルドおよびセキュリティエラー

### `Sayfalarınızı app.dart içerisinde tanımlamalısınız.`

コンパイラは、エントリーファイル（`bin/example.dart` など）と同じ場所にある `app.dart` ファイルとその中の `pages()` 関数を探します。`app.dart` ファイルをエントリーファイルと同じフォルダに配置し、`List<Page> pages()` 関数を公開してください。

### `[SECURITY] Çakışan dosya` および `Güvenlik denetimi başarısız`

同じファイルがサーバー（`main`）とクライアント（`app.dart`）の両方からインポートされていることを意味します。Tutisella! は、機密のサーバー情報がブラウザに漏洩するのを防ぐためにビルドを停止します。

- ファイルがサーバーでのみ使用される場合は、`app.dart` または各ページからのインポートを削除してください。
- ファイルが両方で使用されるデータモデルやヘルパーである場合は、`sharedFiles` リストに追加してください。

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'app/shared/models.dart',
  ],
);
```

パスはエントリーファイルがあるディレクトリを基準に解決されます。エントリーファイルが `bin/my_app.dart` の場合、`bin/app/shared/models.dart` ファイルに対して `app/shared/models.dart` と記述します。

### クライアント側での `dart:io` または `shelf` エラー

`app.dart` と各ページは JavaScript にコンパイルされます。これらのファイルでは `dart:io`、`shelf`、`File`、または `FileUpload` を使用できません。サーバー処理は `handle` 内に移動し、ブラウザから `Client.send(...)` で呼び出してください。

## 2. 状態および UI エラー

### カウンターが増えない、または変数が更新されない

状態変数を `builder` 関数の中で定義している可能性があります。`setState()` が呼ばれるたびに `builder` は最初から再実行され、変数がリセットされます。変数を `builder` の外に移動してください。

### 変数は変わったが画面が変わらない

変更後に `setState()` を呼び出すのを忘れている可能性があります。変数を更新するだけでは画面は再描画されません。

### `State('id')` が何もしない

- ブロックに `id` パラメータを指定していない可能性があります。
- 指定した `id` にタイプミスがあるか、その時点でブロックがページ上に存在しない可能性があります。`State('id').exists()` で確認してください。

### `setState()` を呼んだのに `State` で変更したテキストが元に戻らない

`State` 経由で行われた変更は永続的であり、`builder` の出力よりも優先されます。ブロックを初期状態に戻すには `State('id').reset()` を呼び出してください。

### ページがフリーズする、またはブラウザが固まる

`builder` 内で直接 `setState()` を呼び出している可能性があります。これにより無限の再描画ループが発生します。`setState()` は、ボタンのクリック、入力イベント、または `pageStarted` 内の非同期処理の後にのみ呼び出す必要があります。

### フォームを送信するとページ全体がリロードされる

`.form` 内の `onSubmit` ハンドラの最初の行に `details.preventDefault()` を追加し忘れている可能性があります。

## 3. サーバー、リクエスト、およびナビゲーションエラー

### `getPage yalnızca handle içerisinde kullanılabilir.`

`Server.getPage(...)` は、`Tutisella().init(..., handle: (request) { ... })` の中からのみ呼び出すことができます。

### `İstek ve sayfa adresi uyuşmuyor.` (`400`)

`handle` 内で `Server.getPage('/baska-yol')` を呼び出す場合、そのパスは受信したリクエストのアドレスと一致している必要があります。別のアドレスへ移動するには、ブラウザ側で `Navigator.goPage('/baska-yol')` を使用するか、HTTP リダイレクト（`Response.found(...)`）を使用してください。

### `[NAVIGATOR] Navigator yalnızca tarayıcıda kullanılabilir.`

`Navigator.goPage` や `Navigator.backPage` などのメソッドをサーバーコード内や `builder` の実行中に呼び出している可能性があります。これらはクリックイベントまたは `pageStarted` 内でのみ使用してください。

### `Sayfa ve JavaScript sürümleri uyuşmuyor.`

ブラウザで開いたままの古い HTML ページが、新しくコンパイルされた `main.js` と競合していることを意味します。ブラウザでページをハードリロード（`Ctrl + Shift + R`）してください。

## 4. セッションおよびストレージエラー

### `Session.setSession` がブラウザに書き込まない

`Session.setSession` および `Session.removeSession` はセキュリティ上の理由から、`POST`、`PUT`、`PATCH`、`DELETE` リクエストでのみ動作します。`GET` でページを開く際にはセッションは書き込まれません。クライアントから `Client.send(...)` で `POST` リクエストを送信し、`handle` 内で書き込んでください。

### ブラウザで `Session.getSession` が常に `null` を返す

`Session` の Cookie は `HttpOnly` としてマークされるため、ブラウザ上のコードからは読み取れません。サーバー側の `handle` 内で値を読み取り、`Server.getPage(..., data: ...)` でページに渡してください。

### `TutisellaDB` がサーバーで空を返し、警告が出る

`TutisellaDB` はブラウザの `IndexedDB` データベースを使用するため、サーバーでは動作しません。`pageStarted` 内でデータを読み取り、`setState()` で画面に反映してください。

## 5. ファイルアップロードとアセット

### アップロードしたファイルにアクセスすると `403` が返る

`UploadApproval()` はデフォルトで `FileAccess.conditional` を使用します。ファイルを公開する場合は `UploadApproval(access: .public)` を指定し、条件付きで公開する場合は `FileUpload` に `onAccess` 関数を追加してください。

### `pickFile()` または `showFilePicker()` が `null` を返した

- ユーザーがダイアログをキャンセルした可能性があります。
- ファイル拡張子が `allowedExtensions` の範囲外、または `FileRules.defaultBlocked` に含まれています。
- ファイルサイズが `maxFileSize` の上限を超えています。
- `FileUpload` がサーバーで定義されていないか、`onAuthorize` / `onApprove` によって拒否されました。

### `Yükleme dizini açık dosya dizinleriyle çakışıyor.`

`FileUpload.directory` に `assets` または `assets` 内のフォルダを指定している可能性があります。`.uploads` のような別のフォルダ名を使用してください。

### `Assets.read` または画像ファイルが見つからない

プロジェクト内の静的ファイルは、プロジェクトルートにある `assets/` フォルダに配置する必要があります。ページ内で使用する際は、`Assets.get('images/logo.png')` のように `assets/` プレフィックスなしで指定するか、`/assets/...` のアドレスを直接指定してください。

## 6. SEO、静的エクスポート、および公開

### `/sitemap.xml` が `404` を返す

`isDebugMode: true` が有効になっているか、グローバルな `Seo` に有効な `siteUrl`（`https://...`）が定義されていません。

### `robots.txt` に常に `Disallow: /` と書かれている

`isDebugMode: true` の間は、検索エンジンをブロックするために自動的に無効化されます。本番環境では `isDebugMode: false` に設定してください。

### `build/static` が生成されない

`isDebugMode: false` に設定し、エクスポート対象のページで `exportStatic: true` を定義する必要があります。動的パス（`/docs/:id`）は静的にエクスポートできません。

### ネットワークや別のデバイスからサーバーにアクセスできない

`isDebugMode: true` の場合、サーバーは `127.0.0.1` のみでリッスンします。外部からアクセスするには `isDebugMode: false` を使用してください。

## まとめ

| 症状 | 最初に確認する箇所 |
|---|---|
| ビルドが停止した（`SECURITY`） | サーバーファイルのクライアントへの漏洩と `sharedFiles` |
| UI が更新されない | `builder` 外の変数と `setState()` |
| `Session` が書き込まれない | `POST` リクエストと `Client.send()` |
| ファイルアクセスで `403` | `FileAccess.public` または `onAccess` |
| サイトマップおよび公開の問題 | `isDebugMode: false` と `Seo.siteUrl` |
