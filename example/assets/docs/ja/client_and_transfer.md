# JSONリクエストとエラーハンドリング

すべての操作でページを再読み込みしたり、まったく新しい `Page` を返したりする必要はありません。バックグラウンドでのフォーム送信、いいねの追加、検索結果の取得、ログインなどのために、クライアントからサーバーへ直接JSONデータを送信してレスポンスを受け取ることができます。

Tutisella!ではそのために、ブラウザ側に `Client.send`、サーバー側に `Server.read` と `Server.reply` を用意しています。

## 1. クライアントからリクエストを送る（`Client.send`）

`Client.send` は、ブラウザから自身のサーバーへ安全にJSONの `POST` リクエストを送信し、サーバーが返したJSONオブジェクトをデコードします。

```dart
.button(
  text: '保存',
  onClick: (details) async {
    final res = await Client.send('/api/profile', {
      'name': 'Ada',
      'role': '開発者',
    });
    if (res != null && res['ok'] == true) {
      showSuccessToast('プロフィールを更新しました。');
    } else {
      showErrorToast('処理を完了できませんでした。');
    }
  },
)
```

### パラメータ

| パラメータ | 型 | デフォルト | 説明 |
|---|---|---|---|
| `path` | `String` | 必須 | `/` で始まる同一オリジンのサーバーパス。 |
| `data` | `Map<String, dynamic>` | 必須 | JSONとして送信するデータマップ。 |
| `timeout` | `Duration` | `20秒` | 指定時間内にリクエストが完了しない場合はキャンセルされます（`408`）。 |
| `maxBytes` | `int` | `1048576` (1 MB) | 送信するJSONボディの最大バイトサイズ。 |

> `Client.send` は外部アドレス（`https://...` や `//...`）へのリクエスト送信を許可せず、送信するリクエストに自動的に `X-Tutisella-Request: 1` ヘッダーを付与します。

## 2. サーバーでリクエストを読み取り応答する

サーバー側の `handle` 内で受信したJSONボディを読み取るには `Server.read(request)` を、JSONレスポンスを返すには `Server.reply(...)` を使用します。

```dart
Tutisella().init(
  pages,
  handle: (request) async {
    final path = '/${request.url.path}';
    if (path == '/api/profile') {
      final body = await Server.read(request);
      if (body == null) {
        return null;
      }
      final name = body['name']?.toString().trim() ?? '';
      if (name.isEmpty) {
        return Server.reply({'error': '名前を空にすることはできません。'}, statusCode: 400);
      }
      return Server.reply({'ok': true, 'savedName': name});
    }
    return null;
  },
);
```

### `Server.read` が自動でチェックする内容

`Server.read` を呼び出すと、ボディを読み取るだけでなく基本的なセキュリティおよび形式チェックも自動で行います。

- リクエストメソッドが `POST` であることを確認します（それ以外は `405`）。
- `X-Tutisella-Request: 1` ヘッダーと `same-origin` のオリジンを検証します（一致しない場合は `403`）。
- `Content-Type` ヘッダーが `application/json` であることを要求します（それ以外は `415`）。
- ボディサイズが `maxBytes` 上限を、読み取り時間が `timeout` 上限を超えないようにします（`413` および `408`）。
- JSONボディが `Map<String, dynamic>` オブジェクトであることを必須とします（それ以外は `400`）。

これらのルールのいずれかに違反した場合、`Server.read` は `null` を返し、`handle` の終了時にTutisella!が対応するHTTPステータスコードとともに `{"error": "..."}` のJSONレスポンスを自動的に送信します。

### `Server.read` と `Server.reply` のパラメータ

| メソッド | パラメータ | デフォルト | 説明 |
|---|---|---|---|
| `Server.read` | `maxBytes` | `1048576` (1 MB) | 受け付ける最大のJSONボディサイズ。 |
| `Server.read` | `timeout` | `10秒` | ストリーム読み取りのタイムアウト。 |
| `Server.read` | `allowedOrigin` | `null` | 必要に応じて指定するカスタムのオリジンアドレス検証。 |
| `Server.reply` | `data` | 必須 | レスポンスボディに書き込むJSONマップ。 |
| `Server.reply` | `statusCode` | `200` | HTTPステータスコード。 |

## 3. 戻り値でエラーを管理する

サービス関数は失敗時に `null` を返すことができます。呼び出し元の関数は結果を確認し、エラーメッセージとHTTPステータスコードを `Server.reply` で返します。`return` によって処理の続行が防がれます。

```dart
import 'package:tutisella/tutisella.dart';

Future<Map<String, dynamic>?> loadUser(String id) async {
  if (id.isEmpty) return null;
  return {'id': id, 'name': 'Ada'};
}

Future<Response?> handleUser(Request request) async {
  if (request.url.path != 'api/user') return null;
  final user = await loadUser(request.url.queryParameters['id'] ?? '');
  if (user == null) {
    return Server.reply({'error': 'ユーザーIDが必要です。'}, statusCode: 400);
  }
  return Server.reply(user);
}
```

この例では、`handleUser` を `init()` の呼び出しに `handle: handleUser` として渡します。`/api/user` へのリクエストで `id` が空の場合は `400` ステータスコードとともにエラーメッセージを返します。その他のパスで返される `null` は通常のルーティングを継続させます。これにより、例外をスローせずにアプリケーションエラーを明示的に処理できます。

## 4. `Client.send` がエラーを返したときの挙動

サーバーが `2xx` 以外のHTTPコードを返した場合やネットワーク接続が切れた場合、`Client.send` は例外をスローせず、クライアントコンソールに `[STATUS] メッセージ` 形式でエラーログを出力して `null` を返します。これにより、`if (res == null)` のチェックだけでユーザーに安全な通知を表示できます。

## 5. サーバーとクライアント

`Client.send` はブラウザでのみ意味を持ちます。サーバーで呼び出されると警告を出し、`null` を返します。一方、`Server.read` と `Server.reply` は `handle` 内のサーバー側でのみ使用できます。

`X-Tutisella-Request: 1` リクエストがいずれの `handle` 分岐でも処理されず `null` が返された場合、サーバーは自動的に `404` ステータスコードで `{"error": "処理が見つかりません。"}` というJSONレスポンスを返します。

## まとめ

| 用途 | 使用するコード |
|---|---|
| ブラウザからサーバーへJSONを送る | `await Client.send('/api/path', {...})` |
| サーバーでJSONボディを読み取る | `await Server.read(request)` |
| サーバーからJSONレスポンスを返す | `Server.reply({...}, statusCode: 200)` |
| 処理の途中からHTTPエラーで終了する | `return Server.reply({'error': 'ユーザーIDが必要です。'}, statusCode: 400);` |
