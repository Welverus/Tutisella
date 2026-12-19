# 初期化関数

Dart アプリケーションが実行を開始する地点は `main()` 関数です。Tutisella! アプリケーションでは、この関数内で `Tutisella` オブジェクトを作成し、`init()` メソッドを呼び出します。

`init()` メソッドは、アプリケーションの設定からクライアントコードのコンパイル、HTTP サーバーの起動、受信リクエストの管理まで、多くの処理を担当します。

このセクションでは、`init()` メソッドのパラメータと、アプリケーションの起動時に実行される処理について詳しく見ていきます。

## 1. アプリケーションの起動

Tutisella! アプリケーションを起動する最も基本的な方法は以下のとおりです。

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

void main() {
  Tutisella().init(pages);
}
```

この使い方では、Tutisella! はすべての設定オプションにデフォルト値を使用します。

開発中は、通常以下の設定を使用することをお勧めします。

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

void main() {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
  );
}
```

`init()` は非同期で動作し、`Future<void>` を返すメソッドです。初期化処理の完了を待ちたい場合は `await` を使用できます。

```dart
Future<void> main() async {
  await Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
  );
}
```

[ソースコードを見る | Tutisella クラスと init メソッド](https://github.com/Welverus/Tutisella/blob/main/lib/src/services/initialize.dart)

## 2. Init パラメータ

ソースコードにおける `init()` メソッドの定義は以下のとおりです。

```dart
Future<void> init(
  List<Page> Function() pages, {
  PrintLang systemLanguage = PrintLang.enEN,
  List<String> languages = const [],
  String? defaultLanguage,
  bool iWorkJustDesign = false,
  bool isDebugMode = false,
  List<String> sharedFiles = const [],
  Seo seo = const Seo(),
  Map<String, dynamic> manifestData = const {},
  bool generateDocker = true,
  String? dockerImage,
  FileUpload? fileUpload,
  int maxConcurrentRequests = 100,
  int maxQueuedRequests = 1000,
  Duration requestQueueTimeout = const Duration(seconds: 5),
  bool gzipEnabled = true,
  int gzipLevel = 6,
  int gzipMinSize = 1024,
  FutureOr<Response?> Function(Request request)? handle,
  Function(String e)? onClientError,
  Function(String log)? onClientLOG,
})
```

これらのパラメータのうち必須なのは最初のものだけです。その他のパラメータはアプリケーションの要件に応じて設定できます。

| パラメータ | デフォルト | 役割 |
|---|---|---|
| `pages` | 必須 | アプリケーションのページを提供する関数です。 |
| `systemLanguage` | `.enEN` | システムメッセージの言語を指定します。 |
| `languages` | `[]` | サポートされるアプリケーション言語。空のリストにすると多言語ルーティングが無効になります。 |
| `defaultLanguage` | `null` | デフォルトのアプリケーション言語。指定されないかサポートされていない場合はリストの最初の言語が使用されます。 |
| `iWorkJustDesign` | `false` | 以前のビルドを使用するためのレガシー設定オプションです。 |
| `isDebugMode` | `false` | 開発モードを制御します。 |
| `sharedFiles` | `[]` | サーバーとクライアント間での共有を許可するファイルを指定します。 |
| `seo` | `Seo()` | アプリケーション全体の SEO 設定を指定します。 |
| `manifestData` | `{}` | Web アプリケーションのマニフェストをカスタマイズします。 |
| `generateDocker` | `true` | Docker 設定ファイルの生成を制御します。 |
| `dockerImage` | `null` | Docker のベースイメージを指定します。 |
| `fileUpload` | `null` | ファイルアップロードシステムを設定します。 |
| `maxConcurrentRequests` | `100` | 同時に処理できるリクエスト数を指定します。 |
| `maxQueuedRequests` | `1000` | キューで待機できるリクエスト数を指定します。 |
| `requestQueueTimeout` | `5 秒` | リクエストがキューで待機できる時間を指定します。 |
| `gzipEnabled` | `true` | Gzip 圧縮を制御します。 |
| `gzipLevel` | `6` | 圧縮レベルを指定します。 |
| `gzipMinSize` | `1024` | 圧縮対象となる最小レスポンスサイズをバイト単位で指定します。 |
| `handle` | `null` | 受信した HTTP リクエストを処理するために使用されます。 |
| `onClientError` | `null` | クライアントから報告されたエラーを捕捉します。 |
| `onClientLOG` | `null` | クライアントから送信されたその他のログ記録を捕捉します。 |

## 3. Pages 関数

`init()` メソッドの最初のパラメータは次の型を持ちます。

```dart
List<Page> Function() pages
```

この式は、引数を取らず `List<Page>` を返す関数を表します。

`app.dart` 内では以下のように定義できます。

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      .h1('ホーム'),
    ],
  ),
  Page(
    path: '/about',
    builder: (data) => [
      .h1('概要'),
    ],
  ),
];
```

ここで注意すべき重要な点があります。

```dart
Tutisella().init(pages);
```

上記の使い方は正しいです。

```dart
Tutisella().init(pages());
```

一方、この使い方は型の不一致を引き起こします。

| 式 | 型 |
|---|---|
| `pages` | `List<Page> Function()` |
| `pages()` | `List<Page>` |

`pages` は関数そのものを表し、`pages()` は関数を実行した結果として得られるリストを表します。

Tutisella! は必要なときにページリストを再生成できるように、関数そのものを受け取ります。

そのため、`pages()` の内部ではデータベース接続の確立やファイルの作成など、1 回だけ実行したい処理は避けるべきです。

また、Tutisella! はクライアントコードをコンパイルする際、エントリーファイルと同じディレクトリにある `app.dart` ファイルをインポートし、その中の `pages` 関数を使用します。したがって、このファイル名、配置場所、および関数名が重要になります。

[Dart | 関数と関数型](https://dart.dev/language/functions)

[ソースコードを見る | クライアントコンパイラ](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile.dart)

## 4. 開発モードと本番モード

Tutisella! には 2 つの基本的な動作モードがあります。どちらのモードを使用するかは `isDebugMode` パラメータで決まります。

### 開発モード

```dart
Tutisella().init(
  pages,
  isDebugMode: true,
);
```

開発モードを有効にすると、Tutisella! はプロジェクト内の Dart ファイルの変更を監視します。

変更が検出されると、クライアントコードが再コンパイルされます。コンパイルが成功すると、ブラウザが新しいバージョンを検知してページを再読み込みします。

この仕組みを **Live Reload** と呼びます。

Tutisella! は 500 ミリ秒間隔でファイルの変更をチェックします。

サーバー側で動作する `handle`、`init()` の設定、その他のサーバーコードを変更した場合は、変更を反映するためにアプリケーションを再起動する必要があります。

### 本番モード

```dart
Tutisella().init(
  pages,
  isDebugMode: false,
);
```

本番モードはデフォルトの動作モードです。クライアントコードがコンパイルされ、デプロイ用ファイルが準備され、有効になっている場合は静的ページ出力が生成されます。

| 機能 | 開発モード | 本番モード |
|---|---|---|
| `isDebugMode` | `true` | `false` |
| サーバーアドレス | `127.0.0.1` | `0.0.0.0` |
| ポート | `8884` | `8884` |
| JavaScript コンパイル | あり | あり |
| 自動再コンパイル | あり | なし |
| Live Reload | あり | なし |
| 静的ページ生成 | なし | オプション |
| Docker ファイル生成 | なし | オプション |
| 強制 `noindex` | あり | なし |

`0.0.0.0` アドレスにより、サーバーは利用可能な IPv4 ネットワークインターフェースで待ち受けを行います。そのため、本番モードでネットワーク経由でアプリケーションにアクセスできるかどうかは、ファイアウォールとネットワーク設定に依存します。

### iWorkJustDesign

```dart
iWorkJustDesign: true,
```

このパラメータは現在のソースコードにも残っています。ただし、現在のバージョンではセキュリティ上の理由から、以前の JavaScript ビルドの再利用は許可されていません。

パラメータを有効にしても、本番モードでは新しいビルドが実行されます。

[ソースコードを見る | DebugCompiler](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile_debug.dart)

## 5. システム言語

`systemLanguage` は、Tutisella! が生成するシステムメッセージをどの言語で表示するかを指定します。

```dart
Tutisella().init(
  pages,
  systemLanguage: PrintLang.trTR,
);
```

利用可能な言語オプションは次のとおりです。

| 値 | 言語 |
|---|---|
| `PrintLang.trTR` | トルコ語 |
| `PrintLang.enEN` | 英語 |

Dart のコンテキストに基づく省略記法を利用して、次のように書くこともできます。

```dart
systemLanguage: .trTR,
```

このパラメータは、コンパイルメッセージ、警告、エラー通知、およびサポートされているその他のシステムログに影響します。

Web サイトのコンテンツ言語については、`Seo` クラスの `language` パラメータで設定できます。

## 6. SEO とマニフェストの設定

Tutisella! では、アプリケーションのすべてのページに適用される共通の SEO 情報を `init()` から定義できます。

```dart
Tutisella().init(
  pages,
  seo: const Seo(
    siteUrl: 'https://example.com',
    siteName: 'マイライブラリ',
    title: 'マイライブラリ',
    description: '個人の蔵書コレクション。',
    language: 'tr',
    locale: 'tr_TR',
    author: 'JeaFriday',
    favicon: '/assets/images/favicon.png',
    faviconType: 'image/png',
  ),
);
```

ここで定義された情報が、アプリケーション全体の SEO 設定を構成します。

特定のページに独自の SEO 情報がある場合、Tutisella! は全体の設定とページ固有の設定を統合します。ページレベルで定義された値が優先されます。

### マニフェスト

Web アプリケーションマニフェストは、アプリケーション名、アイコン、開始 URL、表示方法などの情報をブラウザに提供する JSON ドキュメントです。

```dart
Tutisella().init(
  pages,
  manifestData: {
    'name': 'マイライブラリ',
    'short_name': 'ライブラリ',
    'start_url': '/',
    'display': 'standalone',
    'background_color': '#FFFFFF',
    'theme_color': '#171717',
  },
);
```

Tutisella! はマニフェストに必要な基本値を SEO 設定から生成します。`manifestData` に指定した値は、対応するデフォルトフィールドを上書きします。

起動処理中に以下のファイルが自動的に生成されます。

```text
build/
├── main.js
├── manifest.json
├── robots.txt
└── sitemap.xml
```

| ファイル | 役割 |
|---|---|
| `main.js` | ブラウザで実行されるコンパイル済み Dart コードを含みます。 |
| `manifest.json` | Web アプリケーションのマニフェスト情報を含みます。 |
| `robots.txt` | 検索エンジンクローラー向けのルールを含みます。 |
| `sitemap.xml` | 検索エンジンに提供するページ URL を含みます。 |

[ソースコードを見る | SEO 設定](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/seo.dart)

[ソースコードを見る | デプロイファイルの生成](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/deployment_files.dart)

## 7. SharedFiles と依存関係チェック

Tutisella! アプリケーションでは、Dart コードを 2 つの異なる実行環境で使用できます。

- サーバー上で実行される Dart コード。
- JavaScript にコンパイルされ、ブラウザ上で実行される Dart コード。

これら 2 つの環境がアクセスできるリソースは異なります。たとえば、サーバーで使用されるデータベース接続や秘密の API キーがクライアントコードに含まれてしまうと、深刻なセキュリティ問題を引き起こす可能性があります。

Tutisella! はコンパイル時にサーバーとクライアントの依存関係を検査し、許可されていないファイルの共有を検出します。

ただし、両方の環境で使用したいファイルがある場合もあります。

```text
bin/
├── my_app.dart
├── app.dart
├── server/
│   └── database.dart
└── shared/
    └── book.dart
```

たとえば、`book.dart` の中にサーバーとクライアントの両方で使用するデータモデルがあるとします。

```dart
class Book {
  final String title;
  final String author;

  const Book({
    required this.title,
    required this.author,
  });
}
```

このファイルを 2 つの環境間で共有することを明示的に許可できます。

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'shared/book.dart',
  ],
);
```

ファイルパスは、アプリケーションのエントリーファイルがあるディレクトリを基準として解決されます。

`sharedFiles` に追加するファイルがブラウザ環境での実行に適しており、機密情報を含んでいないことを必ず確認してください。

[ソースコードを見る | DependencyCheck](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/dependency_check.dart)

## 8. リクエストキューと同時実行制御

Web サーバーには同時に多数の HTTP リクエストが送信されることがあります。サーバーのリソース消費を制御するため、Tutisella! にはリクエストキューの仕組みが備わっています。

```dart
Tutisella().init(
  pages,
  maxConcurrentRequests: 100,
  maxQueuedRequests: 1000,
  requestQueueTimeout: const Duration(seconds: 5),
);
```

この設定では、サーバーは同時に最大 100 件のリクエストを処理します。

処理容量がいっぱいになると、新しいリクエストはキューに入れられます。キューには最大 1000 件のリクエストが待機できます。

キューが満杯になるか、リクエストの待機時間が 5 秒を超えると、サーバーは `503 Service Unavailable` レスポンスを返します。

```text
受信 HTTP リクエスト
         │
         ▼
     処理容量
         │
    ┌────┴────┐
    │         │
  空きあり   満杯
    │         │
    ▼         ▼
   処理   キューに追加
              │
         ┌────┴────┐
         │         │
     空きが出た  タイムアウト
                 またはキュー満杯
         │         │
         ▼         ▼
        処理      503
```

`requestQueueTimeout` はキュー内で待機する時間のみを制限します。すでに処理が開始されたリクエストの合計実行時間は制限しません。

これらの値は、サーバーの CPU 性能、メモリ容量、およびアプリケーションが実行する処理内容に応じて調整できます。

[ソースコードを見る | RequestQueue](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/request_queue.dart)

## 9. Gzip 圧縮

Gzip は、HTTP 経由で転送されるデータのサイズを小さくするために使用される圧縮方式です。

Tutisella! ではデフォルトで有効になっています。

```dart
Tutisella().init(
  pages,
  gzipEnabled: true,
  gzipLevel: 6,
  gzipMinSize: 1024,
);
```

| パラメータ | 説明 |
|---|---|
| `gzipEnabled` | 圧縮を有効または無効にします。 |
| `gzipLevel` | 圧縮レベルを指定します。 |
| `gzipMinSize` | 圧縮対象となる最小レスポンスサイズを指定します。 |

HTML、CSS、JavaScript、JSON、XML、SVG などのコンテンツが圧縮に適しています。

Tutisella! はレスポンスを圧縮する前に、ブラウザの Gzip 対応状況、コンテンツタイプ、レスポンスサイズ、および各種 HTTP ヘッダーを確認します。

たとえば、デフォルト設定では 1024 バイト未満のレスポンスは圧縮されません。Cookie や認証ヘッダーを含むリクエストも圧縮の対象外となります。

[ソースコードを見る | GzipMiddleware](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/gzip.dart)

## 10. HTTP リクエストとクライアントログ

`init()` を通じて、サーバーへの受信リクエストやクライアントから送信されるログ記録を捕捉できます。

```dart
Tutisella().init(
  pages,
  handle: (request) async {
    if (request.url.path == 'api/status') {
      return Server.reply({
        'online': true,
      });
    }

    return null;
  },
  onClientError: (error) {
    print('クライアントエラー: $error');
  },
  onClientLOG: (log) {
    print('クライアントログ: $log');
  },
);
```

### handle

受信した HTTP リクエストをアプリケーションレベルで処理できるようにします。この関数を通じてページの生成、API レスポンスの返却、ユーザー認証などを行えます。

### onClientError

Tutisella! のクライアントログシステムを通じてサーバーに報告されたエラーを捕捉できます。

### onClientLOG

クライアントからサーバーに送信された、エラー以外のログ記録を捕捉できます。

これらの関数を使用して独自のログ記録システムを構築したり、アプリケーションを外部のエラー追跡サービスに接続したりできます。

## 11. Docker とファイルアップロードの設定

Tutisella! は、アプリケーションを Docker 環境で実行するために必要な設定ファイルを自動的に生成できます。

```dart
Tutisella().init(
  pages,
  generateDocker: true,
);
```

適切な条件下の本番モードでは、以下のファイルが生成されます。

```text
my_app/
├── .dockerignore
├── Dockerfile
└── docker-compose.yml
```

Tutisella! は既存の Docker 設定ファイルを上書きしません。

デフォルトでは、使用されている Dart SDK のバージョンに適した Docker イメージが選択されます。必要に応じてベースイメージを自分で指定することもできます。

```dart
Tutisella().init(
  pages,
  generateDocker: true,
  dockerImage: 'dart:3.14.2-sdk',
);
```

Docker ファイルを自動生成したくない場合は、`generateDocker` パラメータを `false` に設定できます。

### FileUpload

`fileUpload` パラメータは、Tutisella! の組み込みファイルアップロードおよびファイル配信機構を設定するために使用します。

デフォルト値は `null` であるため、ファイルアップロードシステムは初期状態では無効になっています。

このパラメータには `FileUpload` オブジェクトを渡します。ファイルのアップロード先ディレクトリやアクセスルールは、該当クラスを通じて設定します。

[ソースコードを見る | FileUpload](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/file_upload_server.dart)

## 12. Init は裏側でどのように動作しているのか？

`Tutisella().init()` メソッドを呼び出すと、一連の準備処理が実行されます。

このプロセスを簡略化して示すと以下のようになります。

```text
main()
  │
  └── Tutisella().init()
          │
          ├── システム言語を設定
          ├── 設定値を検証
          ├── リクエストキューを作成
          ├── SEO 設定を準備
          ├── 静的リソースを準備
          ├── ファイルアップロードシステムを起動
          ├── ビルド ID を生成
          ├── 依存関係をチェック
          ├── クライアントコードを JavaScript にコンパイル
          ├── デプロイファイルを生成
          ├── 必要に応じて静的ページを生成
          ├── HTTP リクエストハンドラを準備
          ├── セッション管理を設定
          ├── Gzip 圧縮を設定
          └── HTTP サーバーを起動
```

起動処理が正常に完了すると、アプリケーションはポート `8884` でサービスの提供を開始します。

また、Tutisella! はサーバーが稼働しているかどうかを確認するための組み込みヘルスチェック URL を提供します。

```text
http://localhost:8884/_tutisella/health
```

サーバーが稼働している場合、このアドレスに `GET` リクエストを送信すると次のレスポンスが返されます。

```text
OK
```

このアドレスは、特に Docker のヘルスチェックやサーバー監視システムで利用できます。

[ソースコードを見る | Tutisella! 初期化アルゴリズム](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/services/initialize.dart#L24-L256)

## 13. 初期化設定の例

ここまで学んだ機能の一部を組み合わせて、ライブラリ管理アプリケーション用の初期化設定を作成してみましょう。

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

Future<void> main() async {
  await Tutisella().init(
    pages,

    // 一般設定
    systemLanguage: .trTR,
    isDebugMode: true,

    // SEO
    seo: const Seo(
      siteName: 'マイライブラリ',
      title: 'マイライブラリ',
      description: '個人の蔵書コレクション。',
      language: 'tr',
      locale: 'tr_TR',
    ),

    // マニフェスト
    manifestData: {
      'name': 'マイライブラリ',
      'short_name': 'ライブラリ',
      'theme_color': '#171717',
    },

    // リクエスト管理
    maxConcurrentRequests: 100,
    maxQueuedRequests: 1000,
    requestQueueTimeout: const Duration(seconds: 5),

    // 圧縮
    gzipEnabled: true,
    gzipLevel: 6,
    gzipMinSize: 1024,

    // HTTP リクエスト
    handle: (request) async {
      if (request.url.path == 'api/status' &&
          request.method == 'GET') {
        return Server.reply({
          'online': true,
        });
      }

      return null;
    },

    // クライアントログ
    onClientError: (error) {
      print('クライアントエラー: $error');
    },
    onClientLOG: (log) {
      print('クライアントログ: $log');
    },
  );
}
```

すべてのアプリケーションでこれらのパラメータをすべて定義する必要はありません。Tutisella! は指定されていないオプションに対してデフォルト値を提供します。

小規模なアプリケーションを開発する際は、`pages`、`isDebugMode`、`systemLanguage` パラメータから始め、アプリケーションの要件が拡大するにつれて他の設定オプションを活用していくことができます。