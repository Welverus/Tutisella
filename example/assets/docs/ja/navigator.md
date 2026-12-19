# Navigatorでのナビゲーション！

Webアプリケーションでは、ユーザーがさまざまなページ間を移動できる必要があります。商品の詳細を表示する、ログイン後にユーザーパネルへ移動する、以前に訪れたページに戻るといった操作がその例です。

Tutisella!では、`Navigator`クラスを使ってページ間の遷移を管理できます。

`Navigator`は、ページ遷移だけでなく、ブラウザ履歴の管理、ページのプリロード、キャッシュ、スクロール位置の保持などの処理も担当します。

## 1. Navigatorとは？

`Navigator`は、Tutisella!のクライアント側で動作するナビゲーションクラスです。

すべてのメソッドが静的（static）に定義されているため、`Navigator`のインスタンスを作成する必要はありません。

```dart
Navigator.goPage('/about');
```

この記述により、ユーザーは`/about`のアドレスへ移動します。

たとえば、ボタンがクリックされたときにプロフィールページを開くことができます。

```dart
Block.button(
  text: 'プロフィールを表示',
  onClick: (details) {
    Navigator.goPage('/profile');
  },
)
```

Tutisella!は、適切な条件下で現在のHTMLドキュメントを完全に再読み込みすることなく、目的のページを構築できます。これにより、独立したアドレスを持つページ間でSPA（Single Page Application）のようなナビゲーション体験を提供します。

> `Navigator`はブラウザ環境で動作します。サーバー側でHTTPリダイレクトを行う場合は、`handle`および`Response`クラスを利用してください。

[ソースコードを見る | Navigatorクラス](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigator_web.dart)

## 2. Navigatorのメソッドとプロパティ

`Navigator`クラスが提供するすべてのパブリックメソッドとプロパティは以下の表のとおりです。

| メソッドまたはプロパティ | 戻り値の型 | 役割 |
|---|---|---|
| `goPage(path)` | `Future<bool>` | 指定されたアドレスへ移動します。 |
| `replacePage(path)` | `Future<bool>` | 現在の履歴エントリを置き換えて別のページへ移動します。 |
| `backPage()` | `void` | ブラウザ履歴で前に戻ります。 |
| `forwardPage()` | `void` | ブラウザ履歴で次に進みます。 |
| `reloadPage()` | `Future<bool>` | 現在のページを最新の内容で再読み込みします。 |
| `preloadPage(path)` | `Future<bool>` | 目的のページのプリロードを試みます。 |
| `clearPageCache()` | `void` | ページキャッシュをクリアします。 |
| `isNavigating` | `bool` | 進行中のアプリ内ナビゲーションリクエストがあるかどうかを通知します。 |
| `cacheCount` | `int` | キャッシュに保存されている有効なページ数を返します。 |

## 3. GoPageでページを切り替える

`goPage()`メソッドは、指定されたアドレスへ遷移するために使用されます。

2つの異なるページで構成されるシンプルなアプリケーションを作成してみましょう。

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      Block.h1('ホームページ'),

      Block.button(
        text: '私たちについて',
        onClick: (details) {
          Navigator.goPage('/about');
        },
      ),
    ],
  ),

  Page(
    path: '/about',
    builder: (data) => [
      Block.h1('私たちについて'),

      Block.button(
        text: 'ホームページに戻る',
        onClick: (details) {
          Navigator.goPage('/');
        },
      ),
    ],
  ),
];
```

ユーザーが「私たちについて」ボタンをクリックすると、ブラウザのアドレスが`/about`に変わり、該当ページの内容が表示されます。

### 非同期での使用

`goPage()`メソッドは`Future<bool>`を返します。

```dart
Block.button(
  text: 'プロフィールへ移動',
  onClick: (details) async {
    final result = await Navigator.goPage('/profile');

    if (!result) {
      print('ページ遷移を実行できませんでした。');
    }
  },
)
```

遷移リクエストがキャンセルされた場合や処理できなかった場合は`false`が返されることがあります。

`true`の値は、ナビゲーション処理が実行されたか、ブラウザの標準的なナビゲーション機構に委譲されたことを示します。ターゲットサーバーが必ず成功したHTTPレスポンスを返したことを保証するものではありません。

### 外部アドレスへの移動

`goPage()`は別のWebサイトへ移動するためにも使用できます。

```dart
Navigator.goPage(
  'https://github.com/Welverus/Tutisella',
);
```

外部のHTTPおよびHTTPSアドレスでは、ブラウザの標準的なナビゲーション機構が使用されます。

## 4. ReplacePageとブラウザ履歴

`goPage()`と`replacePage()`メソッドの主な違いは、ブラウザ履歴をどのように管理するかという点にあります。

ユーザーが順番に以下のページを訪れたと想定しましょう。

```text
ホームページ → ログイン → ユーザーパネル
```

ユーザーが正常にログインした後、以下の処理を実行したとします。

```dart
Navigator.goPage('/dashboard');
```

ブラウザの履歴は次のようになります。

```text
/
└── /login
    └── /dashboard
```

ユーザーがブラウザの戻るボタンを押すと、`/login`アドレスに戻ります。

しかし、ログイン処理の後に次のメソッドを使用することもできます。

```dart
Navigator.replacePage('/dashboard');
```

この場合、現在の`/login`履歴エントリが`/dashboard`に置き換えられます。

```text
/
└── /dashboard
```

ユーザーが戻るボタンを押すと、ホームページに戻ります。

| 使用方法 | ブラウザ履歴での動作 |
|---|---|
| `goPage('/profile')` | 別のアドレスへ移動する際に新しい履歴エントリを作成します。 |
| `replacePage('/profile')` | 現在の履歴エントリを置き換えます。 |

`replacePage()`は特に次のような状況で便利です。

- ログイン成功後にユーザーパネルへ移動するとき。
- 登録完了後にプロフィールページを開くとき。
- 一時的なローディング画面から離れるとき。
- 検索フィルターが変更された際に不要な履歴エントリが作成されるのを防ぐとき。

これらの処理はブラウザのHistory API機構を通じて実行されます。

- [MDN | History.pushState](https://developer.mozilla.org/en-US/docs/Web/API/History/pushState)
- [MDN | History.replaceState](https://developer.mozilla.org/en-US/docs/Web/API/History/replaceState)

## 5. ブラウザ履歴内を移動する

### BackPage

ブラウザ履歴の前のエントリに戻るために使用します。

```dart
Block.button(
  text: '戻る',
  onClick: (details) {
    Navigator.backPage();
  },
)
```

### ForwardPage

ブラウザ履歴の次のエントリに進むために使用します。

```dart
Block.button(
  text: '進む',
  onClick: (details) {
    Navigator.forwardPage();
  },
)
```

次のようなナビゲーション履歴があると想定しましょう。

```text
ホームページ → 書籍一覧 → 書籍の詳細
```

書籍の詳細ページにいるときに`backPage()`を呼び出すと、書籍一覧ページに戻ります。

```text
ホームページ → [書籍一覧] → 書籍の詳細
```

続いて`forwardPage()`を呼び出すと、再び書籍の詳細ページへ移動します。

```text
ホームページ → 書籍一覧 → [書籍の詳細]
```

これらのメソッドはブラウザ自身の履歴を使用します。そのため、ユーザーの履歴にはアプリケーション外のWebサイトが含まれている場合もあります。

ユーザーを確実に特定のページへ移動させたい場合は、`goPage()`または`replacePage()`を使って該当アドレスを明示的に指定する必要があります。

## 6. ReloadPageでページを再読み込みする

現在のページの最新の内容を取得するには、`reloadPage()`メソッドを使用できます。

```dart
Block.button(
  text: '更新',
  onClick: (details) async {
    await Navigator.reloadPage();
  },
)
```

このメソッドは現在のアドレスを再読み込みする際、Tutisella!のページキャッシュにある既存のコピーを使用せず、ブラウザ履歴にも新しいエントリを追加しません。

特にサーバー側で変更されたデータを再取得する必要がある場合に便利です。

### ReloadPageとsetStateの違い

どちらの方法も表示内容の変更を引き起こすことができますが、動作原理が異なります。

| 特徴 | `setState()` | `Navigator.reloadPage()` |
|---|---|---|
| 現在のUIを再評価する | はい | はい |
| サーバーから最新のページ内容を要求する | いいえ | はい |
| 現在のアドレスを保持する | はい | はい |
| 新しい履歴エントリを作成する | いいえ | いいえ |
| ページ遷移のライフサイクルを実行する | いいえ | アプリ内更新でははい |

たとえば、カウンターの値を変更するときは`setState()`を使用し、サーバーで更新された商品リストを再取得したいときは`reloadPage()`を使用できます。

## 7. 動的ページ間のナビゲーション

Tutisella!の動的ページアドレスは`Navigator`によってサポートされています。

書籍の詳細ページを定義してみましょう。

```dart
Page(
  path: '/books/:id',
  builder: (data) {
    final id = data['routeParams']['id'] as String;

    return [
      Block.h1('書籍の詳細'),
      Block.p('書籍番号: $id'),
    ];
  },
)
```

その後、任意の書籍のページへ移動できます。

```dart
Navigator.goPage('/books/42');
```

この場合、`routeParams`には以下のデータが含まれます。

```json
{
  "id": "42"
}
```

実際のアプリケーションでは、変数からアドレスを生成できます。

```dart
Block bookButton(String id, String title) {
  return Block.button(
    text: title,
    onClick: (details) {
      Navigator.goPage('/books/${Uri.encodeComponent(id)}');
    },
  );
}
```

作成した関数をさまざまな書籍に対して使用できます。

```dart
Page(
  path: '/books',
  builder: (data) => [
    bookButton('42', 'みそさざい'),
    bookButton('43', 'やせたメメド'),
    bookButton('44', '毛皮のコートのマドンナ'),
  ],
)
```

このように、1つの動的な`Page`定義だけで異なる書籍のページ間を遷移させることができます。

### クエリパラメータ

ナビゲーション時にURLを通じて追加のパラメータを送信することも可能です。

```dart
Navigator.goPage('/search?q=dart&page=2');
```

ユーザーから受け取った値を使ってアドレスを作成する際は、Dartの`Uri`クラスを利用できます。

```dart
final url = Uri(
  path: '/search',
  queryParameters: {
    'q': 'Dartプログラミング',
    'page': '2',
  },
);

Navigator.goPage(url.toString());
```

`Uri`クラスは、スペースや特殊文字に対して必要なURLエンコード処理を実行します。

サーバー側では、`handle`内の`request.url.queryParameters`を通じてこれらのパラメータにアクセスできます。

## 8. ページ内の特定セクションへ移動する

URL内の`#`文字の後ろにある部分は**フラグメント（fragment）**と呼ばれます。

フラグメントを使用することで、ページ内の特定のHTML要素へ移動できます。

```dart
Page(
  path: '/article',
  builder: (data) => [
    Block.h1('Dartプログラミング'),

    Block.button(
      text: 'コメントへ移動',
      onClick: (details) {
        Navigator.goPage('/article#comments');
      },
    ),

    Block.p('記事の内容...'),

    Block.h2(
      'コメント',
      id: 'comments',
    ),
  ],
)
```

ユーザーがボタンをクリックすると、Tutisella!は`comments`というIDを持つ要素を見つけ、表示領域までスクロールします。

現在のアドレスと目的のアドレスの唯一の違いがフラグメントである場合、Tutisella!はページのHTML内容を再要求することなくこの処理を実行できます。

```dart
Navigator.goPage('#comments');
```

この機能は、特に長いドキュメントページ、記事、目次セクションなどで便利です。

## 9. Block.linkとNavigatorの関係

ページ遷移を行うために、毎回ボタンと`onClick`関数を定義する必要はありません。

Tutisella!には、そのための既製のリンクコンポーネントが用意されています。

```dart
Block.link(
  '/about',
  text: '私たちについて',
)
```

このコンポーネントはHTML側で`a`要素を生成します。

```html
<a href="/about" data-tutisella-navigate="1">
  私たちについて
</a>
```

`data-tutisella-navigate`属性は、適切な条件下でそのリンクがTutisella!のナビゲーションシステムによって管理され得ることを示します。

ユーザーがリンクをクリックすると、Tutisella!はターゲットアドレスを評価し、適切なアプリ内ページが存在する場合は`Navigator.goPage()`を通じて遷移を実行します。

### 標準のブラウザ動作を使用する

リンクをブラウザに直接処理させたい場合は、`native`パラメータを使用できます。

```dart
Block.link(
  '/about',
  text: '私たちについて',
  native: true,
)
```

### 新しいタブで開く

```dart
Block.link(
  'https://github.com/Welverus/Tutisella',
  text: 'GitHubで見る',
  target: '_blank',
)
```

`target: '_blank'`が使用されると、Tutisella!はデフォルトで`rel="noopener noreferrer"`属性も追加します。

### ナビゲーションメニューを作成する

複数のリンクを`Block.nav()`内にグループ化できます。

```dart
Block.nav(
  label: 'メインメニュー',
  contents: [
    Block.link('/', text: 'ホームページ'),
    Block.link('/books', text: '書籍一覧'),
    Block.link('/about', text: '私たちについて'),
    Block.link('/contact', text: 'お問い合わせ'),
  ],
)
```

通常のページリンクに`Block.link()`を使用すると、リンクのコピーや新しいタブで開くといったブラウザの組み込み機能が維持されます。

処理の結果としてプログラムからページを切り替えたい場合は、`Navigator`のメソッドを利用できます。

[ソースコードを見る | NavigationとBlock.link](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/navigation.dart)

## 10. ページキャッシュ

ユーザーが同じページを繰り返し訪れるアプリケーションを想定してみましょう。

遷移のたびに同じHTML内容を再転送すると、ネットワークトラフィックが増加する可能性があります。Tutisella!は、適切なページ内容をクライアントのメモリに保存することでこのコストを削減できるキャッシュ機構を提供しています。

キャッシュの動作はページごとに個別に設定できます。

```dart
Page(
  path: '/about',
  cacheEnabled: true,
  cacheDuration: const Duration(minutes: 10),
  builder: (data) => [
    Block.h1('私たちについて'),
    Block.p('企業情報。'),
  ],
)
```

| パラメータ | デフォルト値 | 役割 |
|---|---|---|
| `cacheEnabled` | `false` | ページのキャッシュを許可します。 |
| `cacheDuration` | 5分 | ページをキャッシュに保持できる期間を指定します。 |
| `preloadEnabled` | `false` | ページのプリロードを許可します。 |

### キャッシュはどのように機能しますか？

サーバーによって生成され、キャッシュが許可されたページでは、Tutisella!はHTTPの`ETag`機構を利用します。

サーバーは生成したHTML内容のSHA-256ダイジェストから`ETag`値を生成します。

ユーザーが同じページを再度訪れると、クライアントはキャッシュ内のコンテンツの検証情報をサーバーに送信します。

```http
If-None-Match: "abc123"
```

内容が変更されていなければ、サーバーは以下のステータスコードで応答できます。

```http
304 Not Modified
```

この場合、クライアントは以前に保存したHTML内容を使用します。

内容が変更されている場合は、サーバーが最新のHTMLドキュメントを送信し、キャッシュが更新されます。

```text
ページリクエスト
     │
     ▼
キャッシュにレコードがあるか？
     │
     ├── いいえ → HTML内容を取得
     │
     └── はい → サーバーで検証
                    │
                    ├── 304 → キャッシュ内の内容を使用
                    │
                    └── 200 → 新しい内容を使用
```

したがって、キャッシュが有効であっても、必ずしもHTTPリクエストがなくなるわけではありません。コンテンツの最新性を検証しながら、同じHTMLドキュメントの再転送を防ぐことができます。

### キャッシュ内のページ数を取得する

```dart
final count = Navigator.cacheCount;

print('キャッシュに$countページ保存されています。');
```

### キャッシュをクリアする

```dart
Navigator.clearPageCache();
```

この操作により、Tutisella!のナビゲーションキャッシュがクリアされ、進行中のプリロード処理がキャンセルされます。

ブラウザ履歴、IndexedDBデータ、およびその他のストレージ領域はこの操作の影響を受けません。

### キャッシュの制限

現在のNavigator実装では、メモリ消費量を制限するためにいくつかの上限が設けられています。

| 項目 | 上限 |
|---|---|
| キャッシュ内のページ数 | 12 |
| 合計HTML長 | 2,097,152文字 |
| 単一ページのHTML長 | 524,288文字 |
| キャッシュ期間 | 30分 |
| 同時プリロード数 | 2 |

セッション情報を使用するサーバーレスポンスや、`Cache-Control: no-store`ヘッダーを持つレスポンスはナビゲーションキャッシュに保存されません。

- [ソースコードを見る | Navigatorキャッシュ機構](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigator_web.dart)
- [ソースコードを見る | NavigationResponse](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigation_response.dart)
- [MDN | ETag](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/ETag)

## 11. PreloadPageでページを事前読み込みする

事前読み込み、または英語で**プリロード（preloading）**とは、ユーザーが訪れる可能性が高いページの内容を、実際にそのページへ移動する前に準備しておく処理です。

書籍一覧を見ているユーザーが書籍の詳細ページへ移動する可能性が高いと想定しましょう。

まず、ターゲットページで必要な機能を有効にします。

```dart
Page(
  path: '/books/:id',
  cacheEnabled: true,
  preloadEnabled: true,
  cacheDuration: const Duration(minutes: 5),
  builder: (data) {
    final id = data['routeParams']['id'];

    return [
      Block.h1('書籍の詳細'),
      Block.p('書籍番号: $id'),
    ];
  },
)
```

これで、該当ページのプリロードを試みることができます。

```dart
final result = await Navigator.preloadPage('/books/42');

if (result) {
  print('書籍ページのキャッシュ準備が完了しました。');
}
```

この処理は、ユーザーが現在いるページやブラウザ履歴を変更しません。

### マウス操作による自動プリロード

Tutisella!は、適切な`Block.link()`リンクで自動プリロードをサポートしています。

```dart
Block.link(
  '/books/42',
  text: 'みそさざい',
)
```

ユーザーがマウスカーソルをリンクの上に置くと、Tutisella!はターゲットページのプリロード設定を確認します。

マウスがリンクの上に約100ミリ秒とどまると、プリロード処理が開始されます。

この動作により、ユーザーがリンクをクリックする前からターゲットページの内容の準備が始まります。

プリロードが機能するためには、ターゲットページで以下の条件が満たされている必要があります。

```dart
cacheEnabled: true,
preloadEnabled: true,
```

さらに、キャッシュ期間が0より大きく、サーバーレスポンスがキャッシュに適している必要があります。

すべてのリンクをプリロードすると不要なネットワークトラフィックが発生する可能性があります。この機能は、訪問される可能性が高いページで使用する方が効率的です。

[ソースコードを見る | プリロードアルゴリズム](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/navigator/navigator_web.dart#L423-L470)

## 12. IsNavigatingで遷移状態を確認する

ページ遷移が進行中の間に、ユーザーが新しい遷移を開始するのを防ぎたい場合があります。

`isNavigating`プロパティはこの目的で使用できます。

```dart
Block.button(
  text: '書籍を表示',
  onClick: (details) async {
    if (Navigator.isNavigating) return;

    await Navigator.goPage('/books');
  },
)
```

この例では、進行中のナビゲーションリクエストがある場合、新しい処理が開始されないようにしています。

Tutisella!は内部でも同時並行のナビゲーションリクエストを管理しています。新しいナビゲーション処理が開始されると、進行中だった以前のアプリ内遷移リクエストがキャンセルされることがあります。

この機構は、先に開始されたものの完了が遅れたリクエストによって、ユーザーが最後に選択したページが上書きされるのを防ぐのに役立ちます。

## 13. ページのライフサイクルとナビゲーション

Tutisella!では、ページ遷移時に`Page`クラスに属する2つの重要なライフサイクル関数を利用できます。

- `pageStarted`
- `pageClosed`

```dart
Page(
  path: '/profile',

  pageStarted: () {
    print('プロフィールページが開始されました。');
  },

  pageClosed: () {
    print('プロフィールページから離れました。');
  },

  builder: (data) => [
    Block.h1('プロフィール'),
  ],
)
```

`pageStarted`は、ページがクライアント側で準備された後に実行されます。

`pageClosed`は、Tutisella!によって管理されるアプリ内ページ切り替えで現在のページから離れる際に実行されます。

たとえば、一定間隔でデータを取得するタイマーを作成できます。

```dart
import 'dart:async';

import 'package:tutisella/tutisella.dart';

Timer? timer;

Page dashboardPage() {
  return Page(
    path: '/dashboard',

    pageStarted: () {
      timer?.cancel();

      timer = Timer.periodic(
        const Duration(seconds: 10),
        (_) {
          print('データを確認しています。');
        },
      );
    },

    pageClosed: () {
      timer?.cancel();
      timer = null;
    },

    builder: (data) => [
      Block.h1('コントロールパネル'),
    ],
  );
}
```

ユーザーがコントロールパネルに入るとタイマーが開始されます。アプリ内遷移で別のページへ移動するとタイマーは停止します。

ブラウザのタブを閉じる場合や外部のWebサイトへ移動する場合などは、`pageClosed`関数が実行されることは保証されません。

## 14. Navigatorはバックグラウンドでどのように動作していますか？

Tutisella!であるページから別のページへ遷移する際、クライアント側ではさまざまな処理が実行されます。

たとえば、次のメソッドを呼び出したと想定しましょう。

```dart
await Navigator.goPage('/books/42');
```

Tutisella!はまず、ターゲットアドレスとアプリケーションに登録されているページを評価します。

アプリ内遷移に適したページが見つかると、一般的に以下の処理が実行されます。

```text
Navigator.goPage('/books/42')
           │
           ▼
   ターゲットアドレスを検証
           │
           ▼
   登録済みページを検索
           │
           ▼
   キャッシュを評価
           │
           ▼
   ページ内容を取得
           │
           ▼
   HTMLドキュメントを検証
           │
           ▼
   ブラウザ履歴を更新
           │
           ▼
   前のページの状態をクリア
           │
           ▼
       pageClosed()
           │
           ▼
   新しいHTML内容を配置
           │
           ▼
   Blockとイベントリンクを構築
           │
           ▼
   スクロール位置を設定
           │
           ▼
       pageStarted()
```

遷移中に、前のページに属するイベントリスナー、一時的なStateの変更、開いているモーダルウィンドウ、通知、実行中のアニメーションがクリーンアップされます。

新しいページのHTML内容が構築される際、ドキュメントのタイトル、メタタグ、ページデータも更新されます。

### すべての遷移がアプリ内で行われますか？

Tutisella!は、特定の状況においてブラウザの標準的なページ読み込み機構にフォールバックします。

例：

- ターゲットアドレスが登録済みのページと一致しない場合
- ターゲットページが異なるアプリケーションビルドに属している場合
- ページ間で互換性のないJavaScriptまたはスタイルファイルが存在する場合
- サーバーから期待されるHTMLドキュメント構造を取得できない場合
- ターゲットアドレスが外部のWebサイトである場合

これらのチェックにより、現在のアプリケーションと互換性のないHTMLドキュメントが動作中のUIに挿入されるのを防ぐことができます。

### スクロール位置の保持

長い書籍リストの途中までスクロールして、ある書籍の詳細ページに入ったと想定しましょう。

戻ったときにリストの一番最初から再開すると、ユーザー体験が損なわれる可能性があります。

Tutisella!は、ブラウザ履歴内のエントリに紐づく水平および垂直方向のスクロール位置を保存します。履歴を通じて戻るまたは進む操作が行われた際、保存された位置の復元を試みます。

現在の実装では、最大50件の履歴エントリに対するスクロール位置が保存されます。

- [ソースコードを見る | ページ遷移アルゴリズム](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/navigator/navigator_web.dart#L559-L706)
- [ソースコードを見る | ブラウザイベントと履歴管理](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/navigator/navigator_web.dart#L728-L844)
- [MDN | History APIの操作](https://developer.mozilla.org/en-US/docs/Web/API/History_API/Working_with_the_History_API)

## まとめ

Tutisella!でナビゲーション処理を実行する際は、ニーズに合ったメソッドを選択できます。

| 実行したい操作 | 使用方法 |
|---|---|
| 別のページへ移動する | `Navigator.goPage('/about')` |
| 現在の履歴エントリを置き換える | `Navigator.replacePage('/about')` |
| 履歴で前に戻る | `Navigator.backPage()` |
| 履歴で次に進む | `Navigator.forwardPage()` |
| 現在のページを更新する | `Navigator.reloadPage()` |
| ページをプリロードする | `Navigator.preloadPage('/about')` |
| ページキャッシュをクリアする | `Navigator.clearPageCache()` |
| ナビゲーション状態を確認する | `Navigator.isNavigating` |
| キャッシュ内のページ数を取得する | `Navigator.cacheCount` |
| 特定のHTML要素へ移動する | `Navigator.goPage('#comments')` |
| 標準的なリンクを作成する | `Block.link('/about')` |
| ブラウザのネイティブナビゲーションを使用する | `Block.link('/about', native: true)` |

`Navigator`クラスは、Tutisella!のサーバー側で生成されたページ構造をブラウザの履歴、キャッシュ、およびDOM機構と組み合わせることで、アプリ内ナビゲーションを管理します。