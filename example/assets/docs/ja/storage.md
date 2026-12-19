# セッションとストレージ

変数に保持されたデータは、ページが完全に再読み込みされると失われます。ユーザーのログイン状態を維持したり、ショッピングカートを保存したり、テーマ設定を記憶したりするには、永続的なストレージが必要です。

Tutisella! では、このための2つの独立したシステムを提供しています。

| システム | 動作場所 | 用途 |
|---|---|---|
| `Session` | サーバー | ログイン情報、セッションキー、ユーザー固有の安全なデータ。 |
| `TutisellaDB` | クライアント（ブラウザ） | 設定、キャッシュ、下書き、ブラウザに保持する必要があるデータ。 |

## 1. サーバー側の Session

`Session` は HTTP Cookie（`Cookie`）を介して動作します。データは `HttpOnly` および `SameSite=Lax` 保護付きで保存されるため、ブラウザ内の JavaScript コードからこれらの値にアクセスすることはできません。

### 基本操作

```dart
Session.setSession('user', 'ali', duration: Duration(days: 7));
final user = Session.getSession('user');
Session.removeSession('user');
```

| メソッド | 戻り値 | 説明 |
|---|---|---|
| `Session.isAvailable` | `bool` | 現在有効なサーバーリクエスト内かどうかを返します。 |
| `Session.getSession(key)` | `String?` | セッション値を読み取ります。存在しない場合は `null` を返します。 |
| `Session.setSession(key, value, {duration})` | `bool` | セッション値を書き込みます。成功すると `true` を返します。 |
| `Session.removeSession(key)` | `bool` | セッション値を削除します。成功すると `true` を返します。 |

`duration` を指定しない場合、セッションはユーザーがブラウザを閉じるまで有効になります。指定する場合は少なくとも1秒以上である必要があります。

### 重要なセキュリティルール

`Session` は誤用を防ぐために厳格なルールを適用します。

- **書き込みと削除は `POST`、`PUT`、`PATCH`、`DELETE` リクエストでのみ動作します。** ページ読み込みなどの `GET` リクエストで `setSession` または `removeSession` を呼び出すと、操作は拒否され `false` が返されます。
- **読み取り（`getSession`）はすべてのリクエストで動作します。** ページリクエスト中に `handle` 内で `getSession` を呼び出し、結果を `Server.getPage(..., data: ...)` でページに渡すことができます。
- **同一オリジンチェックが行われます。** 別のサイトからのリクエストがセッションを変更することは許可されません。
- **キーのルール:** キーには英数字、`_`、`-` のみを含めることができ、長さは1〜100文字である必要があります。
- **サイズ制限:** 生成される Cookie は最大4096バイトまでです。大きなデータは Cookie ではなくサーバーデータベースに保存し、Cookie にはセッションキーのみを保持してください。
- **本番環境:** `isDebugMode: false` の場合、Cookie は `Secure` および `__Host-tutisella-` プレフィックス付きで送信されます（HTTPS 接続で有効）。開発モード（`isDebugMode: true`）では、ローカルの `http://localhost` で動作できるように `Secure` 要件が解除されます。

### 例: ログインフロー

サーバーの `handle` 内でセッションを開始、読み取り、終了する例です。

```dart
Tutisella().init(
  pages,
  handle: (request) async {
    final path = '/${request.url.path}';
    if (path == '/api/login') {
      final body = await Server.read(request);
      if (body == null) {
        return Server.reply({'ok': false}, statusCode: 400);
      }
      if (body['user'] == 'ali' && body['pass'] == '1234') {
        final saved = Session.setSession('user', 'ali', duration: Duration(days: 7));
        if (!saved) {
          return Server.reply({'ok': false}, statusCode: 403);
        }
        return Server.reply({'ok': true});
      }
      return Server.reply({'ok': false}, statusCode: 401);
    }
    if (path == '/api/logout') {
      if (request.method != 'POST') {
        return Server.reply({'ok': false}, statusCode: 405);
      }
      final removed = Session.removeSession('user');
      if (!removed) {
        return Server.reply({'ok': false}, statusCode: 403);
      }
      return Server.reply({'ok': true});
    }
    if (path == '/profile') {
      final user = Session.getSession('user');
      if (user == null) {
        return Server.getPage('/login');
      }
      return Server.getPage('/profile', data: {'user': user});
    }
    return null;
  },
);
```

`setSession` と `removeSession` の結果は確認されます。操作が拒否された場合は `403` と `ok: false` が返され、成功レスポンスは操作が `true` を返した場合にのみ送信されます。

クライアント側では、ログインボタンからサーバーへ `Client.send` で `POST` リクエストを送信します。

```dart
.button(
  text: 'Giriş Yap',
  onClick: (details) async {
    final result = await Client.send('/api/login', {
      'user': 'ali',
      'pass': '1234',
    });
    if (result != null && result['ok'] == true) {
      await Navigator.goPage('/profile');
    } else {
      showErrorToast('Giriş başarısız.');
    }
  },
)
```

> `Session` が使用されるレスポンスのキャッシュヘッダーは自動的に `private, no-store` に設定されます。これにより、あるユーザーのプライベートページが別のユーザーにキャッシュから配信されるのを防ぎます。

> セキュリティ検証は常にサーバーで行ってください。Cookie の値は認証メカニズムと組み合わせた場合のみ意味を持つようにしてください。

## 2. ブラウザ側の TutisellaDB

`TutisellaDB` は、ブラウザ組み込みの `IndexedDB` データベース上で動作する永続ストレージツールです。ページを再読み込みしたり、ブラウザを閉じて開き直したりしても、データはユーザーのデバイスに残ります。

### 初期化とボックスの仕組み

データは `box`（ボックス）と `tag`（タグ）の2層で整理されます。

```dart
final db = TutisellaDB('my_app');
```

データベース名を指定しない場合、デフォルトで `'default'` が使用されます。すべての操作は非同期であるため、`await` で待機します。

### データの書き込みと読み取り

```dart
await db.add(
  box: 'settings',
  tag: 'theme',
  value: 'dark',
);

final theme = await db.get(
  box: 'settings',
  tag: 'theme',
);
```

`value` としては、JSON に変換可能なすべての基本型（`String`、`int`、`double`、`bool`、`List`、`Map`）を保存できます。同じ `box` と `tag` で再度 `add` を呼び出すと、古い値が上書きされます。

### すべてのメソッド

| メソッド | 戻り値 | 説明 |
|---|---|---|
| `add(box:, tag:, value:)` | `Future<void>` | レコードを追加または更新します。 |
| `get(box:, tag:)` | `Future<dynamic>` | 単一のレコードを読み取ります。存在しない場合は `null` を返します。 |
| `getBox(box:)` | `Future<Map<String, dynamic>>` | ボックス内のすべてのタグと値を返します。 |
| `contains(box:, tag:)` | `Future<bool>` | 指定したタグがボックス内に存在するかどうかを確認します。 |
| `existsBox(box:)` | `Future<bool>` | ボックス内に少なくとも1つのレコードがあるかどうかを確認します。 |
| `remove(box:, tag:)` | `Future<void>` | ボックスから単一のレコードを削除します。 |
| `removeBox(box:)` | `Future<void>` | ボックス全体を削除します。 |
| `clear()` | `Future<void>` | データベース内のすべてのデータを消去します。 |

### 例: テーマ設定を記憶する

```dart
final db = TutisellaDB('app');
String activeMode = 'dark';

Page(
  path: '/',
  pageStarted: () async {
    final saved = await db.get(box: 'prefs', tag: 'mode');
    if (saved is String) {
      activeMode = saved;
      setState();
    }
  },
  builder: (data) => [
    .column(
      gap: .px(12),
      contents: [
        .p('Etkin görünüm: $activeMode'),
        .button(
          text: 'Görünümü Değiştir',
          onClick: (details) async {
            activeMode = activeMode == 'dark' ? 'light' : 'dark';
            await db.add(box: 'prefs', tag: 'mode', value: activeMode);
            setState();
          },
        ),
      ],
    ),
  ],
)
```

## 3. サーバーとクライアントの違い

これら2つのシステムは互いに逆の環境で動作します。

| 呼び出し | サーバー上 | クライアント上 |
|---|---|---|
| `Session` の読み取り | Cookie から読み取ります。 | `null` を返します。 |
| `Session` の書き込みまたは削除 | `POST/PUT/PATCH/DELETE` リクエストで書き込みます。 | 警告ログを出力し、`false` を返します。 |
| `TutisellaDB` のメソッド | 警告ログを出力し、空の値を返します。 | ブラウザの `IndexedDB` 上で動作します。 |

そのため、`Session` の呼び出しは `handle`（またはサーバー固有のコード）内で使用し、`TutisellaDB` の呼び出しはイベント関数または `pageStarted` 内で使用してください。

## 4. よくある間違い

**`handle` 内で `Session.setSession` を呼び出したのに、ブラウザに書き込まれませんでした。**
ページ遷移などの `GET` リクエスト内で書き込もうとした可能性があります。書き込みと削除は `POST`、`PUT`、`PATCH`、または `DELETE` リクエストでのみ許可されます。ブラウザから `Client.send(...)` で `POST` リクエストを送信し、サーバー側で書き込んでください。

**ブラウザで `Session.getSession` が常に `null` を返します。**
`Session` の Cookie は `HttpOnly` としてマークされており、ブラウザのコードからはアクセスできません。サーバー側で値を読み取り、ページデータ（`data`）または `Server.reply` を通じてクライアントに送信してください。

**`TutisellaDB` で値を保存しましたが、ページを開くときに表示されません。**
`builder` が最初にサーバー上で実行されるときは、ブラウザデータベースにアクセスできません。保存されたデータは `pageStarted` 内で読み取り、その後 `setState()` で UI を更新してください。

**`TutisellaDB` にカスタム Dart クラスを渡したらエラーになりました。**
値は JSON として保存されます。独自のクラスを保存する前に `Map<String, dynamic>` 形式に変換してください。

**`duration: Duration.zero` を指定しましたが、セッションが削除されませんでした。**
`setSession` 内の期間は少なくとも1秒以上である必要があります。セッションを削除するには `Session.removeSession('anahtar')` を使用してください。

## まとめ

| 用途 | 使用するもの |
|---|---|
| サーバーでセッションを読み取る | `Session.getSession(key)` |
| サーバーで `POST` リクエストによりセッションを書き込む | `Session.setSession(key, value, duration: ...)` |
| サーバーでセッションを終了する | `Session.removeSession(key)` |
| ブラウザに永続データを保存する | `TutisellaDB` 内の `add` と `get` |
| ボックス内のすべてのデータを取得または削除する | `getBox`、`removeBox`、`clear` |