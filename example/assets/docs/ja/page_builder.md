# ページ構造

Webアプリケーションでは、ユーザーは異なるアドレスにアクセスすることで異なるコンテンツに到達します。ショッピングサイトのホームページ、商品詳細、ユーザープロフィール、ショッピングカートなどがその例です。

Tutisella!では、これらの各ページが`Page`クラスで定義されます。ページのアドレス、コンテンツ、外観、ライフサイクル、ブラウザとのインタラクションはすべてこのクラスを通じて管理されます。

このセクションでは、`Page`クラスの構造、受け取ることができるパラメータ、およびページの作成方法について詳しく見ていきます。

## 1. ページを定義する

最も基本的な形式では、ページは次のように作成できます。

```dart
Page(
  path: '/',
  builder: (data) {
    return [
      Block.h1('ホームページ'),
      Block.p('私のウェブサイトへようこそ。'),
    ];
  },
)
```

`Page`クラスで必須となる唯一のパラメータは`path`の値です。ただし、コンテンツを表示するには`builder`関数も定義する必要があります。

ページを別のDart関数内で定義することも可能です。

```dart
Page homePage() {
  return Page(
    path: '/',
    builder: (data) {
      return [
        .h1('ホームページ'),
        .p('私のウェブサイトへようこそ。'),
      ];
    },
  );
}
```

その後、作成したページを`app.dart`内に登録できます。

```dart
List<Page> pages() => [
  homePage(),
];
```

プロジェクトが大きくなるにつれて、各ページを別々のファイルで定義することで、ソースコードの可読性と保守性が向上します。

```text
bin/
├── my_app.dart
├── app.dart
└── app/
    └── pages/
        ├── home_page.dart
        ├── about_page.dart
        └── contact_page.dart
```

このディレクトリ構造は推奨事項です。Tutisella!は、ページをどのサブディレクトリに保存するかについて制約を課しません。

## 2. Pageパラメータ

`Page`クラスは、ページのさまざまなプロパティを管理するための多様なパラメータを提供します。

| パラメータ | 型 | 説明 |
|---|---|---|
| `path` | `String` | ページのアドレスを指定します。 |
| `builder` | `Function` | ページのUIを構築します。 |
| `decoration` | `Decoration?` | ページ本体のCSSプロパティを指定します。 |
| `theme` | `TutisellaTheme?` | ページ全体のテーマを指定します。 |
| `isDarkTheme` | `bool?` | ダークテーマに関するブラウザ通知を管理します。 |
| `seo` | `Seo?` | ページ固有のSEO情報を定義します。 |
| `imports` | `List<Import>?` | ページに外部リソースを追加します。 |
| `pageStarted` | `Function?` | クライアント側でページが開始されたときに実行されます。 |
| `pageClosed` | `Function?` | アプリ内ページ遷移で現在のページが閉じられたときに実行されます。 |
| `exportStatic` | `bool?` | ページの静的エクスポートを有効にします。 |
| `cacheEnabled` | `bool` | ページキャッシュを有効にします。 |
| `cacheDuration` | `Duration` | ページをキャッシュに保持できる期間を指定します。 |
| `preloadEnabled` | `bool` | ページの事前読み込みを有効にします。 |
| `windowEvents` | `Map<String, EventCallback>` | ブラウザウィンドウに属するイベントを定義します。 |
| `documentEvents` | `Map<String, EventCallback>` | HTMLドキュメントに属するイベントを定義します。 |

これらのパラメータに加えて、多数のブラウザイベントを`Page`クラスから直接定義できます。

クラスのすべてのパラメータとデフォルト値は、[Pageソースコード](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page.dart)で確認できます。

## 3. Pathとページアドレス

`path`は、ページがどのURLパスからアクセス可能であるかを決定します。

```dart
Page(
  path: '/about',
  builder: (data) => [
    .h1('私たちについて'),
  ],
)
```

このページには、開発環境で`http://localhost:8884/about`からアクセスできます。

複数のページを定義してみましょう。

```dart
List<Page> pages() => [
  Page(
    path: '/',
    builder: (_) => [
      .h1('ホームページ'),
    ],
  ),
  Page(
    path: '/about',
    builder: (_) => [
      .h1('私たちについて'),
    ],
  ),
  Page(
    path: '/contact',
    builder: (_) => [
      .h1('お問い合わせ'),
    ],
  ),
];
```

Tutisella!は、受信したリクエストのアドレスを登録済みページと比較して、どのページを生成するかを決定します。

| リクエストアドレス | 表示されるページ |
|---|---|
| `/` | ホームページ |
| `/about` | 私たちについて |
| `/contact` | お問い合わせ |
| `/example` | 404 ページが見つかりません |

ページアドレスを定義する際は、大文字と小文字の区別、およびアドレス末尾の`/`文字に注意してください。現在のルーティングシステムでは、`/about`と`/about/`は異なるアドレスとして扱われます。

### 動的ページアドレス

書籍販売アプリに何千もの異なる書籍があるとします。書籍ごとに個別の`Page`を定義する代わりに、可変アドレスを使用できます。

```dart
Page(
  path: '/books/:id',
  builder: (data) {
    final id = data['routeParams']['id'] as String;

    return [
      .h1('書籍の詳細'),
      .p('書籍番号: $id'),
    ];
  },
)
```

アドレス内の`:id`という記述は動的パラメータを定義します。

| アクセスされたアドレス | `id`の値 |
|---|---|
| `/books/1` | `1` |
| `/books/42` | `42` |
| `/books/abc` | `abc` |

動的アドレスパラメータは`String`型で渡されます。数値を期待する場合は、変換と検証処理を自身で行う必要があります。

```dart
final id = int.tryParse(data['routeParams']['id']);
```

複数の動的パラメータを定義することもできます。

```dart
Page(
  path: '/categories/:category/books/:id',
  builder: (data) {
    final params = data['routeParams'];

    return [
      .h1('カテゴリ: ${params['category']}'),
      .p('書籍: ${params['id']}'),
    ];
  },
)
```

`/categories/history/books/25`にアクセスすると、`routeParams`には次のデータが含まれます。

```json
{
  "category": "history",
  "id": "25"
}
```

Tutisella!は最初に固定アドレスを評価し、次に動的アドレスを評価します。そのため、`/books/new`と`/books/:id`が共に定義されている場合、`/books/new`へのリクエストは固定ページと一致します。

これらの処理は、`Page`クラスの`isDynamic`、`matchPath()`、および`find()`メソッドによって実行されます。

[ソースコードを確認 | ページマッチングアルゴリズム](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/page.dart#L144-L186)

## 4. Builder関数

`builder`は、ユーザーに表示されるページのコンテンツを生成する関数です。

ソースコード内の定義は次のとおりです。

```dart
final List<Block> Function(Map<String, dynamic> data)? builder;
```

この定義から3つの重要な結論を導き出せます。

- `builder`はパラメータとして`Map<String, dynamic>`を受け取ります。
- 戻り値として`List<Block>`を返します。
- 同期的に動作する関数です。

Builder内では、Dartの条件式、ループ、変数、および関数を使用できます。

```dart
Page(
  path: '/books',
  builder: (data) {
    final books = [
      'Çalıkuşu',
      'Kürk Mantolu Madonna',
      'İnce Memed',
    ];

    return [
      .h1('マイライブラリ'),

      if (books.isEmpty)
        .p('まだ書籍がありません。'),

      for (final book in books)
        .p(book),
    ];
  },
)
```

この例では、Dartのコレクション内で使用できる`if`および`for`式を活用しました。

リストに新しい書籍を追加してUIが再評価されると、新しい書籍も自動的にコンテンツに含まれます。

これらの言語機能の詳細については、[Dart Collections](https://dart.dev/language/collections)ドキュメントを確認できます。

### Builderはいつ実行されますか？

`builder`関数は、アプリケーションの実行期間中に複数回呼び出される可能性があります。

例：

- サーバーが最初のHTMLドキュメントを生成するとき
- ブラウザがクライアント側のUIを準備するとき
- `setState()`が呼び出されたとき
- ページが使用する画面情報が変更されたとき
- アプリ内ページ遷移が発生したとき

このため、`builder`内で呼び出されるたびに繰り返したくない処理を実行することは避けるべきです。

次の使用法はその一例です。

```dart
builder: (data) {
  Client.send('/api/visit', {});

  return [
    .h1('ホームページ'),
  ];
},
```

このアプローチでは、UIが再構築されるたびに同じHTTPリクエストが繰り返される可能性があります。

1回限りのクライアント処理には`pageStarted`を、ユーザーによって開始される処理には対応するイベント関数を選択できます。

## 5. Builder内のdataパラメータ

`builder`関数に渡される`data`は、ページの生成時に必要となるデータを保持します。

これらのデータはサーバー側で指定できます。

例えば、サーバーが次のようなレスポンスを生成するとします。

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': 'JeaFriday',
    'age': 25,
    'isPremium': true,
  },
);
```

これらのデータをページ内で直接使用できます。

```dart
Page(
  path: '/profile',
  builder: (data) {
    final username = data['username'] as String? ?? 'ゲスト';
    final age = data['age'] as int?;
    final isPremium = data['isPremium'] == true;

    return [
      .h1(username),

      if (age != null)
        .p('年齢: $age'),

      if (isPremium)
        .strong('プレミアム会員'),
    ];
  },
)
```

`Server.getPage()`はサーバーの`handle`関数内で使用する必要があり、指定されたアドレスはリクエストアドレスと一致している必要があります。

渡されるデータはJSON形式に変換可能である必要があります。

### データはどのようにブラウザに転送されますか？

Tutisella!はサーバーから受信したページデータをJSON形式に変換します。その後、UTF-8とBase64を使用してHTMLドキュメント内の`meta`要素に配置します。

```html
<meta name="tutisella-page-data" content="...">
```

クライアント側のJavaScriptコードがこのデータを読み取り、再びDartオブジェクトに変換します。これにより、サーバーとクライアントが同じ初期データを使用できるようになります。

**セキュリティ上の重要事項：** Base64はエンコード方式であり、機密性を提供するものではありません。`data`に追加したすべての情報はブラウザから読み取ることができます。UIに表示しない値であってもHTMLソース内に存在する可能性があります。

そのため、パスワード、秘密のAPIキー、およびサーバー上のみに留めるべき情報を`data`に追加しないでください。

関連する実装：

- [サーバー側でのページデータの準備](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart)
- [クライアント側でのページデータの読み取り](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart)

## 6. ページの外観を設定する

Tutisella!は、ページの外観を管理するために`decoration`および`theme`パラメータを提供します。

### Decoration

ページに渡される`Decoration`は、HTMLドキュメント内の`body`要素のスタイルプロパティを決定します。

```dart
Page(
  path: '/',
  decoration: Decoration(
    display: .flex,
    flexDirection: .column,
    alignItems: .center,
    justifyContent: .center,
    minHeight: .vh(100),
    backgroundColor: Color(0x171717),
    scrollBar: ScrollBar(visible: false),
  ),
  builder: (_) => [
    .h1('こんにちは、世界！'),
    .p('ページの中央にいます。'),
  ],
)
```

この例では、ページの直下にあるコンポーネントが水平および垂直方向に中央揃えされています。

### Theme

`TutisellaTheme`は、ページ内で使用されるコンポーネントの全体的な外観を決定します。

```dart
final theme = TutisellaTheme(
  background: Color(0x0A0A0A),
  primary: Colors.turquoise,
  surface: Color(0x171717),
  textColor: Color(0xFAFAFA),
  secondaryTextColor: Color(0xA1A1A1),
  colorScheme: .dark,
);
```

作成したテーマは複数のページで使用できます。

```dart
Page(
  path: '/',
  theme: theme,
  builder: (_) => [
    .h1('ホームページ'),
  ],
)
```

`isDarkTheme`パラメータのデフォルト値は`true`に設定されています。このパラメータは、ダークカラースキームに関するメタデータをブラウザに送信するかどうかを制御します。テーマカラーは`TutisellaTheme`を通じて設定されます。

[ソースコードを確認 | TutisellaTheme](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/theme.dart)

## 7. 外部リソースとSEO

### Imports

ページ内で外部フォント、CSSファイル、またはJavaScriptライブラリを使用したい場合があります。

これらのリソースは`imports`パラメータで定義できます。

```dart
Page(
  path: '/',
  imports: [
    Import.googleFont('Ubuntu Mono'),
    Import.css('/assets/styles.css'),
    Import.js('/assets/script.js'),
  ],
  builder: (_) => [
    .h1('ホームページ'),
  ],
)
```

Tutisella!は、定義されたリソースをHTMLドキュメントの`head`セクションに追加します。

サポートされているリソースタイプには、`googleFont`、`localFont`、`css`、`js`、および`favicon`があります。

[ソースコードを確認 | Import](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/assets/import.dart)

### SEO

各ページは、独自の検索エンジンおよびソーシャルメディア情報を持つことができます。

```dart
Page(
  path: '/about',
  seo: const Seo(
    title: '私たちについて',
    description: '私たちのチームと取り組みについての情報。',
    language: 'ja',
    keywords: [
      'Tutisella',
      'Dart',
      'Web開発',
    ],
    includeInSitemap: true,
  ),
  builder: (_) => [
    .h1('私たちについて'),
  ],
)
```

Tutisella!は、`Tutisella().init()`内で定義されたグローバルなSEO設定とページ固有の設定を統合します。

これにより、すべてのページで共通の情報を毎回再定義する必要がなくなります。

[ソースコードを確認 | Seo](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/seo.dart)

## 8. ページライフサイクル

ページの表示開始と、ユーザーが別のページに移動した際の現在のページの終了は、アプリケーションが管理すべき2つの重要なフェーズです。

Tutisella!はこれらの処理のために`pageStarted`および`pageClosed`関数を提供します。

```dart
Page(
  path: '/profile',

  pageStarted: () {
    print('プロフィールページが開始されました。');
  },

  pageClosed: () {
    print('プロフィールページから離れました。');
  },

  builder: (_) => [
    .h1('プロフィール'),
  ],
)
```

### pageStarted

ページのクライアント側UIが準備された後に実行されます。

次の処理に使用できます。

- HTTPリクエストの実行
- ローカルデータベースからの情報読み取り
- アニメーションの開始
- タイマーの作成
- 特定のコンポーネントの状態更新

```dart
Page(
  path: '/profile',

  pageStarted: () async {
    final result = await Client.send('/api/profile', {});

    if (result == null) {
      State('username').setText('情報を取得できませんでした。');
      return;
    }

    State('username').setText(
      result['username'] as String? ?? 'ゲスト',
    );
  },

  builder: (_) => [
    .h1('プロフィール'),
    .p('読み込み中...', id: 'username'),
  ],
)
```

この例では、ページが最初に生成されたときにユーザーに読み込み中テキストが表示されます。サーバーのレスポンスを受信すると、該当コンポーネントの内容が更新されます。

### pageClosed

Tutisella!が管理するアプリ内ページ遷移において、現在のページから離れるときに実行されます。

特に、作成したリソースを解放するのに便利です。

```dart
import 'dart:async';
import 'package:tutisella/tutisella.dart';

Timer? timer;

Page clockPage() {
  return Page(
    path: '/clock',

    pageStarted: () {
      timer = Timer.periodic(
        const Duration(seconds: 1),
        (_) {
          State('clock').setText(
            DateTime.now().toString(),
          );
        },
      );
    },

    pageClosed: () {
      timer?.cancel();
      timer = null;
    },

    builder: (_) => [
      .h1('時計'),
      .p('準備中...', id: 'clock'),
    ],
  );
}
```

ユーザーが別のページに移動するとタイマーは停止されます。これにより、すでに表示されていないページのために不要な処理が継続されることを防ぎます。

ブラウザのタブを閉じた場合やページを完全に再読み込みした場合、`pageClosed`関数が実行されることは保証されません。重要なデータの保存をこの関数のみに依存させないでください。

## 9. ページイベント

ライフサイクル関数に加えて、ブラウザが生成するイベントを直接リッスンすることもできます。

```dart
Page(
  path: '/',

  onResize: (details) {
    print('画面幅: ${Page.info.width}');
  },

  onOnline: (details) {
    print('インターネットに接続されました。');
  },

  onOffline: (details) {
    print('インターネット接続が切断されました。');
  },

  builder: (_) => [
    .h1('ホームページ'),
  ],
)
```

よく使用されるページイベントは次のとおりです。

| イベント | 発生条件 |
|---|---|
| `onLoad` | ページおよび関連リソースの読み込みが完了したとき |
| `onResize` | ブラウザウィンドウのサイズが変更されたとき |
| `onScroll` | ドキュメントがスクロールされたとき |
| `onFocus` | ブラウザウィンドウがフォーカスを取得したとき |
| `onBlur` | ブラウザウィンドウがフォーカスを失ったとき |
| `onOnline` | ブラウザがオンライン状態になったとき |
| `onOffline` | ブラウザがオフライン状態になったとき |
| `onVisibilityChange` | ドキュメントの表示状態が変更されたとき |
| `onHashChange` | URL内のフラグメントが変更されたとき |
| `onPopState` | ブラウザ履歴のアクティブなエントリが変更されたとき |
| `onBeforeUnload` | ドキュメントが閉じられるか再読み込みされる直前 |

より特殊なイベント定義には、`windowEvents`および`documentEvents`パラメータを利用できます。

ブラウザイベントの動作原理についての詳細は、[MDN Web Events](https://developer.mozilla.org/en-US/docs/Web/Events)ドキュメントを参照してください。

## 10. Page.infoでページ情報にアクセスする

`Page.info`は、現在のページと実行環境に関する情報を提供する静的プロパティです。

このプロパティにアクセスするために新しい`Page`オブジェクトを作成する必要はありません。

```dart
final info = Page.info;
```

例えば、ユーザーの画面幅に応じてページのコンテンツを変更できます。

```dart
Page(
  path: '/',
  builder: (data) {
    final info = Page.info;

    return [
      .h1('ホームページ'),

      if (info.isMobile)
        .p('モバイル表示'),

      if (info.isTablet)
        .p('タブレット表示'),

      if (info.isDesktop)
        .p('デスクトップ表示'),
    ];
  },
)
```

Tutisella!は、`builder`内で読み取られた画面情報を追跡します。関連する値のいずれかが変更されると、UIの再評価が行われます。

| プロパティ | 説明 |
|---|---|
| `width`, `height` | ブラウザのビューポートサイズ |
| `screenWidth`, `screenHeight` | 画面サイズ |
| `isMobile` | 幅が768ピクセル未満の場合 |
| `isTablet` | 幅が768から1024ピクセルの間の場合 |
| `isDesktop` | 幅が1024ピクセル以上の場合 |
| `isBrowser` | コードがブラウザ環境で実行されている場合 |
| `isDebugMode` | 開発モードが有効な場合 |
| `isStatic` | 静的に生成されたページ上にある場合 |
| `path` | 現在のページのアドレスパス |
| `queryParameters` | URLクエリパラメータ |
| `seo` | 現在のページのSEO情報 |

サーバー側ではユーザーの実際の画面サイズがまだ不明であるため、デフォルト値として1024×768が使用されます。ブラウザが動作を開始すると実際のサイズが取得されます。

`Page.info`はプラットフォームに応じて異なる実装を使用します。

- [PageInfoクラス](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page_info.dart)
- [サーバー実装](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page_info_server.dart)
- [ブラウザ実装](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page_info_web.dart)

## 11. キャッシュとプリロード

Tutisella!は、ページ間の遷移を高速化するためのオプションのキャッシュシステムを提供します。

```dart
Page(
  path: '/about',
  cacheEnabled: true,
  preloadEnabled: true,
  cacheDuration: const Duration(minutes: 10),
  builder: (_) => [
    .h1('私たちについて'),
  ],
)
```

これらのプロパティのデフォルト値は次のとおりです。

| パラメータ | デフォルト値 |
|---|---|
| `cacheEnabled` | `false` |
| `preloadEnabled` | `false` |
| `cacheDuration` | 5分 |

### キャッシュ

キャッシュが有効になると、Tutisella!は適切なページレスポンスをクライアントメモリに保存できます。

サーバー側で生成されるページには`ETag`および`If-None-Match`メカニズムが利用されます。コンテンツが変更されていない場合、サーバーは`304 Not Modified`レスポンスを返すことができます。

これにより、同じHTMLコンテンツが再送信されるのを防ぐことができます。

### プリロード

ユーザーがアクセスする可能性が高いページを事前に読み込むには、次のメソッドを使用できます。

```dart
Navigator.preloadPage('/about');
```

プリロードが機能するには、対象ページの`cacheEnabled`と`preloadEnabled`の両方のプロパティが有効になっている必要があります。

セッションシステムを使用するページは、ユーザー固有のデータを保護するためにキャッシュされません。

このメカニズムの詳細は、次のリソースから確認できます。

- [Tutisella! Navigator](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigator_web.dart)
- [サーバーキャッシュレスポンス](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigation_response.dart)
- [MDN | HTTP Caching](https://developer.mozilla.org/en-US/docs/Web/HTTP/Guides/Caching)

## 12. 静的ページ

コンテンツが頻繁に変更されず、すべての訪問者に対して同じように生成できるページは、静的にエクスポートできます。

```dart
Page(
  path: '/about',
  exportStatic: true,
  builder: (_) => [
    .h1('私たちについて'),
    .p('私たちのチームについての情報。'),
  ],
)
```

本番ビルド時に、このページは次の場所に出力されます。

```text
build/static/about/index.html
```

静的に生成されたページでも、JavaScriptを介したユーザーインタラクションをサポートできます。ただし、サーバー側で実行される処理には別途稼働しているサーバーが必要です。

`/products/:id`のような動的アドレスは直接静的にエクスポートできません。静的エクスポート時にはページのアドレスが事前に確定している必要があります。

[ソースコードを確認 | StaticExport](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/static_export.dart)

## 13. ページが見つからない場合はどうなりますか？

Tutisella!は、アクセスされたアドレスに一致するページが見つからない場合、デフォルトの404ページを生成します。

独自のエラーページをデザインするには、`/404`アドレスを持つPageを定義できます。

```dart
Page notFoundPage() {
  return Page(
    path: '/404',
    seo: const Seo(
      title: 'ページが見つかりません',
      noIndex: true,
    ),
    builder: (_) => [
      .column(
        mainAlignment: .center,
        crossAlignment: .center,
        gap: .px(12),
        decoration: Decoration(
          minHeight: .vh(100),
        ),
        contents: [
          .h1('404'),
          .p('お探しのページは見つかりませんでした。'),
          .link('/', text: 'ホームページに戻る'),
        ],
      ),
    ],
  );
}
```

このページを他のページと同様に`pages()`関数に追加するだけです。

```dart
List<Page> pages() => [
  homePage(),
  aboutPage(),
  notFoundPage(),
];
```

Tutisella!は、一致しないアドレスに対してこのページを使用し、HTTPステータスコードを`404`に設定します。

動的アドレスには重要な詳細があります。`/books/:id`ルートが定義されている場合、`/books/999`アドレスは有効なルート一致となります。しかし、データソースに番号999の書籍が存在するかどうかをフレームワークが自動的に知ることはできません。

このような場合、レコードの存在をサーバー側で確認し、適切なHTTPレスポンスを生成するのはアプリケーションの責任となります。