# AIのためのTutisella!

こんにちは！Tutisella! を使ってWebアプリケーションを開発するよう依頼されたなら、ここはぴったりの場所です。この概要ガイドは、フレームワークの全機能を1ページで素早く確認できるようにまとめられています。

## 1. Tutisella! とは何かとインストール

Tutisella! は、サーバー側とブラウザ側の両方で動作する、完全にDartで書かれたフルスタックのWebフレームワークです。サーバーでHTML/CSSを生成し、クライアントのDartコードをJavaScriptにコンパイルします。Flutter、Node.js、または別のSDKは不要です（Dart SDK `3.14.2` 以上で十分です）。

```bash
dart create -t console my_app
cd my_app
dart pub add tutisella
dart run bin/my_app.dart
```

推奨されるプロジェクト構成：

```text
my_app/
├── assets/
│   ├── docs/
│   └── lang/
└── bin/
    ├── my_app.dart
    ├── app.dart
    ├── app/
    │   ├── pages/
    │   ├── schemas/
    │   └── constants/
    └── server/
        └── handles/
```

共通のインポート：`import 'package:tutisella/tutisella.dart';`（`src/` 配下を直接インポートしないでください）。`app.dart` はエントリーポイントと同じディレクトリに配置する必要があります。デフォルトのアドレスは `http://localhost:8884` です。

## 2. 開始方法（`Tutisella().init`）

```dart
import 'package:tutisella/tutisella.dart';
import 'app.dart';

Future<void> main() => Tutisella().init(
  pages,
  isDebugMode: true,
  systemLanguage: .trTR,
  defaultLanguage: 'tr',
  languages: ['tr', 'en'],
  sharedFiles: ['app/constants/shared.dart'],
  seo: const Seo(title: 'マイアプリ', description: '説明', language: 'tr'),
  handle: (request) async => null,
);
```

- `init()` には `pages()` の結果ではなく `pages` 関数そのものを渡します。
- `isDebugMode: true`：500 ms間隔のファイル監視、自動再コンパイル、`/_tutisella/version` によるライブリロード、検索エンジン向けの `noindex` が有効になります。
- `isDebugMode: false`（または `TUTISELLA_CONTAINER=1`）：本番モードです。
- その他の重要なパラメータ：`fileUpload`、`generateDocker`、`gzip`、リクエストキュー（`RequestQueue`）、`onClientLOG`、`onClientError`。

## 3. `Page` と `Block`

各ページは `Page` オブジェクト、各UI要素は `Block` オブジェクトです。コンテキストが `Block` の場合、Dartのドットショートハンド（`.h1()`、`.column()`）を使用できます。

```dart
Page homePage() => Page(
  path: '/',
  exportStatic: true,
  cacheEnabled: true,
  preloadEnabled: true,
  cacheDuration: const Duration(minutes: 5),
  pageStarted: () {},
  pageClosed: () {},
  builder: (data) => [
    .column(
      mainAlignment: .center,
      crossAlignment: .center,
      gap: .px(12),
      contents: [
        .h1('ようこそ！'),
        .p('Tutisella Framework'),
        .button(text: '続行', onClick: (_) => Navigator.goPage('/about')),
      ],
    ),
  ],
);
```

主なコンポーネント：

| カテゴリ | コンポーネント |
|---|---|
| レイアウト | `.row`, `.column`, `.stack`, `.positioned`, `.wrap`, `.grid`, `.center`, `.spacer`, `.sizedBox` |
| テキスト | `.h1`–`.h6`, `.p`, `.span`, `.strong`, `.code`, `.pre`, `.rich`, `.markdown` |
| メディア | `.image`, `.video`, `.audio`, `.icon`, `.svg`, `.canvas`, `.iframe` |
| フォーム | `.form`, `.inputText`, `.password`, `.email`, `.checkbox`, `.select`, `.textarea` |
| ボタン | `.button`, `.submit`, `.reset` |
| リストとテーブル | `.ordered`, `.unordered`, `.item`, `.listView`, `.table`, `.tableRow`, `.tableCell`, `.tableHeader` |
| ナビゲーション | `.link`, `.nav`, `.download` |

カスタムタグには `Block(tag: 'section', id: 'hero', contents: [...])` を使用し、再利用可能なパーツには `Block` または `List<Block>` を返すDart関数を作成します。

## 4. `Decoration`、`TutisellaTheme`、レスポンシブデザイン

`Decoration` を使ってCSSルールをDartオブジェクトとして定義します：

```dart
Decoration(
  width: .pxResponsive(isDesktop: 960, isTablet: 680, isMobile: 340),
  padding: .pxResponsive(isDesktop: 24, isMobile: 12),
  backgroundColor: Color(0x171717),
  color: Colors.white,
  borderRadius: .px(12),
  cursor: .pointer,
  raw: {'user-select': 'none'},
)
```

- 単位：`.px()`、`.percent()`、`.vw()`、`.vh()`、およびピクセルベースのクラスでは `.pxResponsive(isDesktop: ..., isTablet: ..., isMobile: ...)` が使えます。
- 豊富なスタイルツール：`Colors`、`Gradient`、`ScrollBar`、`boxShadow`、`backdropFilter`、`transition`、`transform`、`copyWith()`、`merge()`。
- ページ全体のテーマ：`TutisellaTheme(background: ..., primary: ..., surface: ..., textColor: ..., colorScheme: .dark)` オブジェクトを `Page.theme` パラメータに渡します。
- `Page.info` のブレークポイント：`isMobile`（`<768`）、`isTablet`（`768..1023`）、`isDesktop`（`>=1024`）。その他に `width`、`height`、`isPortrait`、`isBrowser`、`isDebugMode`、`isStatic`、`path`、`queryParameters`、`prefersDarkMode`、`seo` があります。サーバーのデフォルトは `1024x768` とみなされます。

## 5. `Attributes` とイベント

HTML属性とイベントは `attributes: Attributes(...)` で指定するか、対応するブロックの直接パラメータ（`onClick`、`onInput` など）で指定します：

```dart
Block.inputText(
  id: 'username',
  placeholder: 'ユーザー名',
  attributes: Attributes(
    onMouseEnter: HtmlOnMouseEnter((_) => print('マウスオーバー')),
  ),
  onInput: (details) => print(details.value),
)
```

`EventDetails` を通じて `value`、`checked`、`key`、`clientX`、`clientY`、`target`、`currentTarget`、および `preventDefault()` を使用できます。

## 6. 状態管理（`setState` と `State`）

- `setState()`：引数なしで呼び出します。Dartの変数が変更された後、ページツリーを再評価して変更されたDOMノードのみを更新します。
- `State(id)`：固定IDが設定された単一のコンポーネントを直接管理します：`setText()`、`setValue()`、`getValue()`、`getText()`、`setVisible()`、`setDecoration()`、`setAttributes()`、`setContents()`、`setBlock()`、`setChecked()`、`setEnabled()`、`addContent()`、`removeContent()`、`getWidth()`、`getHeight()`、`focus()`、`blur()`、`remove()`、`reset()`。

## 7. ルーティングと `handle`

ページを `pages()` リストに追加します。動的ルート（`/product/:id` -> `data['routeParams']['id']`）は静的ルートの後に評価されます。

- ナビゲーション：`Navigator.goPage()`、`replacePage()`、`backPage()`、`forwardPage()`、`reloadPage()`、`preloadPage()`、`clearPageCache()`、および `.link()`。
- `handle(request)`：サーバーでカスタムAPIや動的ページレスポンスを返すために使用します。通常の処理を続行する場合は `null` を返します。
- `Server.getPage('/product/123', data: {...})`：`handle` 内でのみ使用でき、指定するアドレスはリクエストのアドレスと一致している必要があります。`data` はブラウザに送信されるため、機密情報を含めないでください。

## 8. サーバー・クライアント間通信とセキュリティ

```dart
final result = await Client.send('/api/hello', {'name': 'JeaFriday'});
```

サーバー側では `Server.read(request)`（メソッド、オリジン、Content-Type、サイズ、タイムアウトを検証）および `Server.reply({...})` を使用します。データ転送エラーには `TransferException` が用意されています。

セキュリティと分離：

- `DependencyCheck`：サーバーとクライアントの依存関係ツリーをASTでスキャンし、`app.dart` 内に `dart:io`、`dart:isolate`、`dart:ffi`、`shelf`、またはサーバーモジュールが検出された場合、コンパイルを中止します。
- 共通の純粋な定数・モデルファイルは `sharedFiles` で指定します。
- `Assets.readFile` / `Assets.readJson` は `assets/` 配下のみを読み込み、`..`、`.`、`\`、`:` を含むパスを拒否します。

## 9. 多言語対応（`Lang`）

- `assets/lang/<lang>.json` ファイル（`tr.json`、`en.json` など）はキーと値の辞書を保持します（`{name}` プレースホルダに対応しています）。
- `init()` で `languages` と `defaultLanguage` を指定すると、アドレスに自動で `/<lang>/...` プレフィックスが付与され、ルート `/` はデフォルト言語にリダイレクトされ、`sitemap.xml` は各言語ごとに生成されます。
- クライアントとサーバーの両方で利用可能：`Lang.current`、`Lang.defaultCode`、`Lang.supported`、`Lang.get('key')`、`Lang.set('en')`。
- コンソール言語（`systemLanguage`）：`.trTR`、`.enEN`、`.deDE`、`.frFR`、`.zhCN`、`.ptPT`、`.arSA`、`.hiIN`、`.azAZ`、`.koKR`、`.jaJP`。

## 10. アセット、インポート、Markdown、コード

- `Assets.get('logo.png')`、`await Assets.readFile('...')`、`await Assets.readJson('...')`。
- `Page.imports`：`Import.googleFont('Ubuntu Mono')`、`Import.css('/assets/style.css')`、`Import.js('/assets/script.js')`。
- `Block.markdown(text)` および `Block.code(source, decoration: Decoration(highlightLanguage: 'dart'))`。

## 11. セッションとストレージ

- サーバー上のCookieベース `Session`：`Session.setSession()`、`Session.getSession()`、`Session.removeSession()`（認可処理では必ずサーバー側で検証を行ってください）。
- ブラウザ上のIndexedDBベース `TutisellaDB('my_app')`：`add()`、`get()`、`getBox()`、`contains()`、`remove()`、`removeBox()`、`clear()`。

## 12. 組み込みシステム、ファイルアップロード、アイコン

| 用途 | API |
|---|---|
| 通知 | `showToast`, `showSuccessToast`, `showErrorToast`, `showWarningToast`, `showInfoToast` |
| ダイアログとモーダル | `showDialog`, `closeDialog`, `showModal`, `modalButton`, `closeModal` |
| クリップボード | `Clipboard.copy`, `Clipboard.paste`, `Clipboard.clear` |
| ピッカー | `showColorPicker`, `showDatePicker`, `showTimePicker`, `showDateTimePicker`, `showDateRangePicker`, `showNumberPicker`, `showItemPicker`, `showMultiItemPicker`, `showDurationPicker`, `showFilePicker`, `showFilesPicker`, `showImagePicker` |
| ファイルアップロード | `pickFile`, `FileUpload` (`onAuthorize`, `onApprove`, `onAccess`), `FileRules` |
| アイコン | `Block.icon`, `Icons`, `IconWeight` |

## 13. アニメーションとゲームエンジン

- トランジションブロック：`animatedOpacity`、`animatedScale`、`animatedRotation`、`animatedSlide`、`animatedContainer`、動作設定には `Motion`。
- タイムライン：`animate()`、`MotionFrame`、`MotionTimeline`。
- 2Dゲーム：`gameSurface()`、`startGame()`、`GameLoop`、`PhysicsWorld`、`PhysicsBody`、`ParticleEmitter`。

## 14. SEO、デプロイ、デバッグ

- `Seo`：タイトル、説明、canonical URL、ファビコン、Open Graph、Twitterカード、robots、JSON-LD（`Tutisella().init()` で全体設定、`Page` でページ別設定）。
- 出力：`robots.txt`、`sitemap.xml`、`manifest.json`、静的エクスポート（`exportStatic: true` -> `build/static/`、静的ルートのみ）、Docker（`generateDocker`）、ヘルスチェック（`/_tutisella/health`）。
- デバッグ：ブラウザ内の `print()` およびエラーは `/_tutisella/log` 経由でサーバーのターミナル（`[CLIENT]`）に転送され、`onClientLOG` および `onClientError` で捕捉できます。

## 15. 内部アーキテクチャとAI向けの重要ルール

- **処理フロー：** サーバー（`Shelf` -> `RequestQueue` -> `SessionMiddleware` -> `Server.dispatch` -> `Page.find` -> `Block.toHTML`、リクエスト分離のためDartの `Zone` を使用）およびクライアント（`DependencyCheck` -> `Dart->JS` -> `initClient` -> `initReactiveClient` -> DOM差分更新）。
- Flutterのウィジェット（`BuildContext`、`StatelessWidget`、`StatefulWidget`）は使用しないでください。
- `app.dart` 内に `dart:io` やサーバー専用のコードを追加しないでください。
- `Page.builder` は同期処理です。内部で `await`、継続的なHTTPリクエスト、またはタイマーを使用しないでください（データ読み込みは `handle`、`pageStarted`、またはイベント内で行ってください）。
- `setState()` は引数なしです。`State` には一意の固定IDを指定してください。
- ユーザー固有のデータをサーバーのグローバル変数に保存しないでください。
- `/_tutisella/` パスおよび生成された `main.js` ファイルには触れないでください。
- 知らないAPIを捏造しないでください。シグネチャを確認し、`dart analyze` でコードを検証してください。
