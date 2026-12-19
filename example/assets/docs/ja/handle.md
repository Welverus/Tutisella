# Handleによるリクエストの捕捉

ウェブサイトにアクセスすると、ブラウザは対象のサーバーにHTTPリクエストを送信します。サーバーはそのリクエストを評価し、HTTPレスポンスを返します。

このレスポンスは、HTMLドキュメント、JSONデータ、画像、ファイル、または単純なテキストになる場合があります。

Tutisella!内で`Page`を定義すると、受信したリクエストの評価や対応するHTMLドキュメントの生成といった処理が自動的に行われます。

しかし場合によっては、ページが生成される前にデータベースから情報を取得したり、ユーザーの権限を確認したり、直接APIレスポンスを返したりしたいことがあります。

これらの処理は`handle`関数を使って実現できます。

## 1. Handleとは？

`handle`は、Tutisella!サーバーに届くHTTPリクエストをアプリケーションレベルで処理できるようにする関数です。

アプリケーションを起動する際、`Tutisella().init()`メソッドにパラメータとして渡します。

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

void main() {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
    handle: (request) async {
      print(request.url.path);

      return null;
    },
  );
}
```

この例では、`handle`関数に到達したすべてのリクエストのパスをサーバーコンソールに出力しています。

ブラウザから`http://localhost:8884/about`にアクセスすると、コンソールに以下のような出力が表示されます。

```text
about
main.js
```

ウェブページにアクセスする際、ブラウザは複数のHTTPリクエストを送信する場合があることを忘れないでください。JavaScriptファイル、画像、その他のリソースは個別のHTTPリクエストで取得されることがあります。

### Handle関数の定義

Tutisella!のソースコードでは、`handle`は次のように定義されています。

```dart
FutureOr<Response?> Function(Request request)? handle
```

この定義から4つの重要な点がわかります。

- `handle`の使用は任意です。
- パラメータとして`Request`オブジェクトを受け取ります。
- 同期または非同期で動作できます。
- `Response`オブジェクトまたは`null`を返すことができます。

[ソースコードを確認 | Tutisella! サーバー設定](https://github.com/Welverus/Tutisella/blob/main/lib/src/services/initialize.dart)

## 2. RequestとResponse

Tutisella!は、HTTPリクエストとレスポンスの管理にDartエコシステムにある[Shelf](https://pub.dev/packages/shelf)パッケージを利用しています。

そのため、`Request`クラスと`Response`クラスをTutisella!上で直接使用できます。

### Request

`Request`は、クライアントからサーバーへ送信されるHTTPリクエストを表します。

次のURLにアクセスしたとします。

```text
http://localhost:8884/books/42?lang=tr&view=detail
```

このリクエストに関するさまざまな情報に、次のようにアクセスできます。

```dart
handle: (request) async {
  print(request.method);
  print(request.url.path);
  print(request.url.pathSegments);
  print(request.url.queryParameters);
  print(request.requestedUri);
  print(request.headers);

  return null;
},
```

| プロパティ | 値の例 |
|---|---|
| `request.method` | `GET` |
| `request.url.path` | `books/42` |
| `request.url.pathSegments` | `[books, 42]` |
| `request.url.queryParameters` | `{lang: tr, view: detail}` |
| `request.requestedUri` | `http://localhost:8884/books/42?lang=tr&view=detail` |
| `request.headers` | HTTPリクエストヘッダー |

ここで特に注意すべき点があります。

`request.url.path`の値は`/`文字で始まりません。一方、`Page`クラスで使用する`path`の値は`/`文字で始まります。

```dart
// Request
request.url.path == 'books/42'

// Page
Page(path: '/books/42')
```

ホームページへのリクエストでは、`request.url.path`は空の`String`になります。

[Dart Shelf | Requestドキュメント](https://pub.dev/documentation/shelf/latest/shelf/Request-class.html)

### Response

`Response`は、サーバーがクライアントに送信するHTTPレスポンスを表します。

簡単な例を作成してみましょう。

```dart
handle: (request) async {
  if (request.url.path == 'hello') {
    return Response.ok('こんにちは、世界！');
  }

  return null;
},
```

これで`http://localhost:8884/hello`にアクセスすると、次のテキストが表示されます。

```text
こんにちは、世界！
```

この処理のために`Page`を定義する必要はありませんでした。

`Response`クラスは、さまざまなHTTPステータスコードに対応するコンストラクタを提供しています。

| 使用例 | HTTPコード | 説明 |
|---|---|---|
| `Response.ok()` | `200` | リクエストが正常に処理されました。 |
| `Response.movedPermanently()` | `301` | リソースが恒久的に移動しました。 |
| `Response.found()` | `302` | クライアントは別のURLにリダイレクトされます。 |
| `Response.badRequest()` | `400` | 無効なリクエストです。 |
| `Response.forbidden()` | `403` | アクセス権限がありません。 |
| `Response.notFound()` | `404` | リソースが見つかりません。 |
| `Response.internalServerError()` | `500` | サーバー内部でエラーが発生しました。 |

カスタムHTTPレスポンスを作成することもできます。

```dart
return Response(
  201,
  body: 'レコードが正常に作成されました。',
  headers: {
    'Content-Type': 'text/plain; charset=utf-8',
  },
);
```

[Dart Shelf | Responseドキュメント](https://pub.dev/documentation/shelf/latest/shelf/Response-class.html)

## 3. Return nullは何を意味するのか？

`handle`関数の動作原理を理解するには、`return null`という記述の役割を把握する必要があります。

```dart
handle: (request) async {
  if (request.url.path == 'hello') {
    return Response.ok('こんにちは！');
  }

  return null;
},
```

この例では、`/hello`パスに送信されたリクエストを自分で応答しています。その他のリクエストの処理はTutisella!に任せています。

| 戻り値 | 動作 |
|---|---|
| `Response` | 準備されたHTTPレスポンスがクライアントに送信されます。 |
| `Server.getPage()` | 対応するページが生成され、HTTPレスポンスが返されます。 |
| `Server.reply()` | JSON形式のHTTPレスポンスが返されます。 |
| `null` | 通常のHTTPリクエストに対してTutisella!のデフォルト処理が続行されます。 |

たとえば、次のような使い方はアプリケーションの動作を妨げる可能性があります。

```dart
handle: (request) async {
  if (request.url.path == 'hello') {
    return Response.ok('こんにちは！');
  }

  return Response.notFound('見つかりません。');
},
```

なぜなら、`/hello`以外のすべてのパスに`404`レスポンスを返してしまったからです。これには登録済みのページ、`/main.js`ファイル、`/assets/`経由で配信されるリソースも含まれます。

特別に処理しないリクエストに対しては、通常`return null`を使用する必要があります。

> `Client.send()`経由で送信され、対応する処理が見つからない専用のTutisella!リクエストでは、サーバーは自動的に`404`ステータスコードのJSONエラーレスポンスを生成します。

## 4. HTTPメソッドを確認する

HTTPリクエストを評価する際、パスだけでなくリクエストがどのメソッドで送信されたかも確認できます。

| HTTPメソッド | 一般的な用途 |
|---|---|
| `GET` | リソースを読み取る |
| `POST` | データを送信する、または新しいリソースを作成する |
| `PUT` | リソースを完全に更新する |
| `PATCH` | リソースを部分的に更新する |
| `DELETE` | リソースを削除する |
| `HEAD` | リソースのレスポンスヘッダーを取得する |

同じパスに対して異なる処理を実行することが可能です。

```dart
handle: (request) async {
  if (request.url.path == 'api/books') {
    switch (request.method) {
      case 'GET':
        return Response.ok('書籍一覧を取得しました。');

      case 'POST':
        return Response.ok('書籍追加リクエストを受け取りました。');

      default:
        return Response(
          405,
          headers: {'Allow': 'GET, POST'},
        );
    }
  }

  return null;
},
```

この例では、`/api/books`パスは`GET`および`POST`メソッドのみを受け付けます。

サポートされていないメソッドが使用された場合、`405 Method Not Allowed`レスポンスが送信されます。

## 5. Server.getPageでページを返す

書籍詳細ページを作成したい場合を考えてみましょう。

ユーザーが`/books/42`にアクセスしたとき、サーバーが該当の書籍を見つけ、書籍情報を使ってページを生成するようにします。

まず`app.dart`内でページを定義しましょう。

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/books/:id',
    builder: (data) {
      return [
        .h1(data['title'] as String),
        .p(data['author'] as String),
        .p('書籍番号: ${data['routeParams']['id']}'),
      ];
    },
  ),
];
```

次に、アプリケーションを起動するファイルにサンプルのデータソースを作成します。

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

const books = {
  '42': {
    'title': 'Çalıkuşu',
    'author': 'Reşat Nuri Güntekin',
  },
  '43': {
    'title': 'Kürk Mantolu Madonna',
    'author': 'Sabahattin Ali',
  },
};

void main() {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
    handle: (request) async {
      final parts = request.url.pathSegments;

      if (parts.length == 2 && parts.first == 'books') {
        if (request.method != 'GET' &&
            request.method != 'HEAD') {
          return Response(
            405,
            headers: {'Allow': 'GET, HEAD'},
          );
        }

        final id = parts[1];
        final book = books[id];

        if (book == null) {
          return Response.notFound('書籍が見つかりません。');
        }

        return Server.getPage(
          '/${request.url.path}',
          data: book,
        );
      }

      return null;
    },
  );
}
```

これで`/books/42`にアクセスすると、次の内容が生成されます。

```text
Çalıkuşu
Reşat Nuri Güntekin
書籍番号: 42
```

### 裏側で何が起きたのか？

1. ブラウザが`/books/42`へHTTPリクエストを送信しました。
2. `handle`関数がリクエストのパスを評価しました。
3. `pathSegments`から`42`という値が取得されました。
4. データソースから該当の書籍が見つかりました。
5. `Server.getPage()`メソッドに書籍情報が渡されました。
6. Tutisella!が`/books/:id`ページを見つけました。
7. ページの`builder`関数が実行されました。
8. 生成されたHTMLドキュメントがブラウザに送信されました。

これらの処理の結果、`builder`関数が受け取る`data`オブジェクトは次の構造になります。

```json
{
  "title": "Çalıkuşu",
  "author": "Reşat Nuri Güntekin",
  "routeParams": {
    "id": "42"
  }
}
```

`title`と`author`の値は私たちが送信しました。一方、`routeParams`フィールドはTutisella!によって動的ページパスから自動的に生成されました。

実際のアプリケーションでは、この例の`books`変数の代わりにデータベース、ファイルシステム、または外部サービスを使用できます。

[ソースコードを確認 | Server.getPage](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/server.dart)

[ソースコードを確認 | ページの生成](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart)

## 6. ページの返却とリダイレクト

`Server.getPage()`を使用する際に注意すべき重要なルールがあります。

Tutisella!は、受信したリクエストのパスと生成しようとするページのパスが一致することを必須としています。

たとえば、`/books/42`へのリクエストに対しては次の使い方が正しいです。

```dart
return Server.getPage(
  '/books/42',
  data: book,
);
```

しかし、次のような使い方はパスの不一致を引き起こします。

```dart
return Server.getPage('/books/:id');
```

```dart
return Server.getPage('/404');
```

この場合、Tutisella!は`400`ステータスコードでレスポンスを返します。

動的パスを扱う場合は、現在のリクエストパスを使用できます。

```dart
return Server.getPage(
  '/${request.url.path}',
  data: book,
);
```

ユーザーを実際に別のURLへリダイレクトしたい場合は、HTTPリダイレクトを利用できます。

```dart
handle: (request) async {
  if (request.url.path == 'old-profile') {
    return Response.found('/profile');
  }

  return null;
},
```

ブラウザは`302`レスポンスを受け取った後、`/profile`へ新しいリクエストを送信します。

[ソースコードを確認 | ページパスの検証](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/services/initialize.dart#L164-L183)

## 7. クエリパラメータを読み取る

クエリパラメータは、URL内の`?`文字の後に送信される追加情報です。

```text
/search?q=dart&page=2&limit=10
```

これらのパラメータには`request.url.queryParameters`経由でアクセスできます。

```dart
handle: (request) async {
  if (request.url.path == 'search') {
    final params = request.url.queryParameters;

    final query = params['q'] ?? '';
    final page = int.tryParse(params['page'] ?? '') ?? 1;
    final limit = int.tryParse(params['limit'] ?? '') ?? 10;

    return Server.getPage(
      '/search',
      data: {
        'query': query,
        'page': page,
        'limit': limit,
      },
    );
  }

  return null;
},
```

その後、対象のページでこのデータを使用できます。

```dart
Page(
  path: '/search',
  builder: (data) => [
    .h1('検索結果'),
    .p('検索キーワード: ${data['query']}'),
    .p('ページ: ${data['page']}'),
    .p('表示件数上限: ${data['limit']}'),
  ],
)
```

クエリパラメータは`String`として取得されます。数値を扱う場合は型変換を行い、許容される値の範囲も別途検証する必要があります。

## 8. Server.replyでJSONレスポンスを作成する

Tutisella!内で独自のAPIサービスを作成できます。

`Server.reply()`メソッドは、渡された`Map<String, dynamic>`オブジェクトをJSON形式に変換し、適切なHTTPヘッダーとともにクライアントに送信します。

```dart
handle: (request) async {
  if (request.url.path == 'api/status' &&
      request.method == 'GET') {
    return Server.reply({
      'success': true,
      'message': 'サーバーは稼働中です。',
      'version': '1.0.0',
    });
  }

  return null;
},
```

`/api/status`にアクセスすると、次のJSONレスポンスを受け取ります。

```json
{
  "success": true,
  "message": "サーバーは稼働中です。",
  "version": "1.0.0"
}
```

HTTPステータスコードを自分で指定することもできます。

```dart
return Server.reply(
  {
    'success': false,
    'error': '書籍が見つかりません。',
  },
  statusCode: 404,
);
```

`Server.reply()`はデフォルトで`200`ステータスコードを使用し、次のHTTPヘッダーを生成します。

```http
Content-Type: application/json; charset=utf-8
Cache-Control: no-store
X-Content-Type-Options: nosniff
```

## 9. Server.readでクライアントからデータを受け取る

Tutisella!は、クライアントとサーバー間でJSONベースのデータ交換を行うために、互いに連携する3つのメソッドを提供しています。

| メソッド | 実行環境 | 役割 |
|---|---|---|
| `Client.send()` | クライアント | サーバーにデータを送信します。 |
| `Server.read()` | サーバー | 受信したリクエストを検証し、JSONデータを読み取ります。 |
| `Server.reply()` | サーバー | クライアントにJSONレスポンスを送信します。 |

先ほどの書籍の例で作成した`books`データソースを使って、書籍検索サービスを作成してみましょう。

### サーバー側

```dart
handle: (request) async {
  if (request.url.path == 'api/books/find') {
    final body = await Server.read(request);

    if (body == null) return null;

    final id = body['id'];

    if (id is! String || id.isEmpty) {
      return Server.reply(
        {'error': '無効な書籍番号です。'},
        statusCode: 400,
      );
    }

    final book = books[id];

    if (book == null) {
      return Server.reply(
        {'error': '書籍が見つかりません。'},
        statusCode: 404,
      );
    }

    return Server.reply(book);
  }

  return null;
},
```

### クライアント側

```dart
Block.button(
  text: '書籍を取得',
  onClick: (details) async {
    final result = await Client.send(
      '/api/books/find',
      {'id': '42'},
    );

    if (result == null) return;

    print(result['title']);
    print(result['author']);
  },
)
```

ボタンがクリックされると、クライアントはサーバーに`POST`リクエストを送信します。サーバーはリクエストを検証し、該当の書籍を見つけて結果をJSON形式で返します。

```json
{
  "title": "Çalıkuşu",
  "author": "Reşat Nuri Güntekin"
}
```

この処理の間、ページを再読み込みする必要はありません。

リクエストが失敗した場合、またはサーバーが成功以外のHTTPステータスコードを返した場合、`Client.send()`はエラーを記録して`null`を返します。

### Server.readはどのチェックを実行するのか？

`Server.read()`は、受信データを読み取る前にさまざまな検証を実行します。

| チェック項目 | デフォルトの動作 |
|---|---|
| HTTPメソッド | `POST`のみ受け付けます。 |
| コンテンツタイプ | `application/json`である必要があります。 |
| Tutisella!リクエストヘッダー | `X-Tutisella-Request: 1`を確認します。 |
| リクエスト元 | オリジンおよび同一オリジン検証を実行します。 |
| 最大データサイズ | 1 MiB |
| タイムアウト | 10秒 |
| データ構造 | JSONオブジェクトである必要があります。 |

必要に応じて一部のパラメータを変更できます。

```dart
final body = await Server.read(
  request,
  maxBytes: 524288,
  timeout: const Duration(seconds: 5),
);
```

検証に失敗すると、`Server.read()`の値は`null`になります。Tutisella!は対応するHTTPエラーレスポンスを自動的に準備します。

そのため、読み取り処理の後には次のチェックを行う必要があります。

```dart
if (body == null) return null;
```

これらのチェックは、ユーザー認証や認可処理の代わりにはなりません。

[ソースコードを確認 | Server.readとServer.reply](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/server.dart)

[ソースコードを確認 | Client.send](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/client_web.dart)

## 10. Handleは裏側でどのように動作しているのか？

Tutisella!サーバーの全体的なリクエスト処理順序を簡略化すると、次のように表せます。

```text
HTTPリクエスト
    │
    ├── ヘルスチェック
    │
    ├── リクエストキュー
    │
    ├── セッション管理
    │
    ├── Tutisella!内部サービス
    │
    ├── Server.dispatch()
    │       │
    │       └── handle(request)
    │               │
    │               ├── Response → レスポンスを送信
    │               │
    │               └── null → デフォルトの処理
    │
    ├── 公開設定ファイル
    │
    ├── /assets/
    │
    ├── /main.js
    │
    └── ページマッチングとHTML生成
```

ファイルアップロード、クライアントログ、開発バージョン確認などのTutisella!の内部サービスは、`handle`関数より前に評価される場合があります。

一方、アプリケーションレベルのリクエスト処理は`Server.dispatch()`メソッドが管理します。

このメソッドはDartの[Zone](https://api.dart.dev/dart-async/Zone-class.html)機構を利用して、リクエストごとに固有の実行コンテキストを作成します。

これにより、`Server.getPage()`や`Server.read()`などの静的メソッドが、現在処理中のリクエストに関する情報にアクセスできるようになります。

また、`handle`内で捕捉されないエラーが発生した場合、`Server.dispatch()`はエラーを記録し、適切なHTTPエラーレスポンスの生成を試みます。

[ソースコードを確認 | Server.dispatchアルゴリズム](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/network/server.dart#L124-L156)

## 11. サーバーコードを整理する

アプリケーションが大きくなるにつれて、すべての処理を直接`init()`内に定義するとコードの可読性が低下することがあります。

`handle`関数を別のファイルに移動できます。

```text
bin/
├── my_app.dart
├── app.dart
├── server/
│   ├── handle.dart
│   ├── books.dart
│   └── authentication.dart
└── app/
    └── pages/
        ├── home.dart
        └── books.dart
```

### server/handle.dart

```dart
import 'package:tutisella/tutisella.dart';

Future<Response?> handleRequest(Request request) async {
  final path = request.url.path;

  if (path == 'api/status') {
    return Server.reply({
      'online': true,
    });
  }

  return null;
}
```

### my_app.dart

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';
import 'server/handle.dart';

void main() {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
    handle: handleRequest,
  );
}
```

これにより、サーバー処理とユーザーインターフェースを異なるファイルで管理できます。

## 12. セキュリティ面で注意すべき点

`handle`関数はサーバー側で動作します。そのため、データベース接続、シークレットAPIキー、認証および認可処理はここ、またはサーバー側からのみ使用されるファイル内で実行できます。

ただし、クライアントに送信したすべてのデータはユーザーによって閲覧され得ることを忘れてはいけません。

たとえば、次の使い方は安全ではありません。

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': 'JeaFriday',
    'password': 'gizli-parola',
    'apiKey': 'gizli-api-anahtari',
  },
);
```

Tutisella!は、ページに渡されたデータをJSON形式に変換し、Base64でエンコードして、生成されたHTMLドキュメントに埋め込みます。

Base64は暗号化方式ではありません。UI上に表示していないデータであっても、ユーザーによって読み取られる可能性があります。

クライアントが必要とする情報のみを送信する必要があります。

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': 'JeaFriday',
  },
);
```

また、次のルールにも注意する必要があります。

- クライアントから送信されたすべてのデータをサーバー側で検証する。
- ユーザーが該当の処理を実行する権限を持っているか確認する。
- 機密情報を`Server.reply()`または`Server.getPage()`経由で送信しない。
- サーバー専用のファイルを`app.dart`からインポートしない。
- データベースエラーや内部エラーの詳細を直接ユーザーに表示しない。

Tutisella!には、ビルド時にサーバーとクライアントの依存関係をチェックする仕組みも備わっています。

[ソースコードを確認 | 依存関係チェック](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/dependency_check.dart)

## まとめ

`handle`を使うと、Tutisella!アプリケーションのHTTPリクエストをプログラムから管理できるようになります。

| ニーズ | 使用できる方法 |
|---|---|
| リクエストパスを取得する | `request.url.path` |
| パスのセグメントを取得する | `request.url.pathSegments` |
| クエリパラメータを読み取る | `request.url.queryParameters` |
| HTTPメソッドを取得する | `request.method` |
| テキストレスポンスを返す | `Response.ok()` |
| ページを生成する | `Server.getPage()` |
| JSONデータを読み取る | `Server.read()` |
| JSONレスポンスを返す | `Server.reply()` |
| 別のURLにリダイレクトする | `Response.found()` |
| デフォルトの処理を続行する | `return null` |

この仕組みにより、同じTutisella!アプリケーション内で動的ウェブページの生成、データベース処理の実行、そして独自のHTTP APIサービスの開発を行うことができます。
