# サーバーとクライアントの通信

Tutisella! を使用してアプリケーションを開発する際、サーバー側とクライアント側の両方のコードを Dart プログラミング言語で記述します。しかし、これらのコードは異なる実行環境で、異なる権限のもとに実行されます。

サーバーはデータベースに接続し、ファイルシステムにアクセスし、秘密の API キーを使用できます。一方、クライアントはユーザーのブラウザ上で動作し、ユーザーインターフェースの管理を担当します。

これら2つの実行環境の境界を正しく理解することは、安全で保守性の高い Tutisella! アプリケーションを開発する上で非常に重要です。

このセクションでは、クライアントコードがどのようにコンパイルされるか、サーバーとクライアントがどのように通信するか、そして機密情報をどのように保護すべきかを見ていきます。

## 1. サーバーとクライアントとは？

Web アプリケーションで広く使用されているアーキテクチャの1つに **Client-Server Architecture**（日本語では**クライアントサーバーアーキテクチャ**）と呼ばれるものがあります。

このアーキテクチャでは、クライアントがサービスを要求し、サーバーがその要求を評価して適切な応答を生成します。

```text
┌───────────────────────────┐
│        クライアント       │
│                           │
│  ユーザーインターフェース │
│  ブラウザイベント         │
│  DOM 管理                 │
└─────────────┬─────────────┘
              │
              │ HTTP リクエスト
              ▼
┌───────────────────────────┐
│          サーバー         │
│                           │
│  データベース             │
│  認可                     │
│  ビジネスロジック         │
└─────────────┬─────────────┘
              │
              │ HTTP レスポンス
              ▼
        クライアント
```

Tutisella! におけるこれら2つの環境の責任は、次のように分類できます。

| 処理 | サーバー | クライアント |
|---|---|---|
| 最初の HTML ドキュメントを生成する | はい | いいえ |
| ユーザーインターフェースを再評価する | はい | はい |
| ボタンのクリックを監視する | いいえ | はい |
| サーバー上のデータベースに直接接続する | はい | いいえ |
| 秘密の API キーを保存する | はい | いいえ |
| ブラウザの履歴を管理する | いいえ | はい |
| サーバーのファイルシステムにアクセスする | はい | いいえ |
| ユーザー権限を検証する | はい | 信頼できません |
| ブラウザ内の IndexedDB データにアクセスする | いいえ | はい |

**クライアント側で動作するコードは、ユーザーによって調査、変更、偽装される可能性があることを常に念頭に置いてください。**

## 2. Tutisella! の動作アーキテクチャ

Tutisella! プロジェクトを作成した際、次のようなファイル構造になっていました。

```text
my_app/
├── bin/
│   ├── my_app.dart
│   └── app.dart
├── assets/
└── pubspec.yaml
```

ここでは、2つの異なる Dart ファイルが重要な役割を担います。

### my_app.dart

アプリケーションのサーバー側のエントリーポイントです。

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

このファイルは Dart VM 上で実行されます。

データベース接続、サーバーサービス、独自の設定、HTTP リクエストの管理は、このファイルを通じて整理できます。

### app.dart

アプリケーションのページとユーザーインターフェースを定義するファイルです。

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      Block.h1('Merhaba Dünya!'),
      Block.button(
        text: 'Tıkla',
        onClick: (details) {
          print('Butona tıklandı.');
        },
      ),
    ],
  ),
];
```

ここには非常に重要な詳細があります。

**`app.dart` はサーバー側とクライアント側の両方で使用されます。**

サーバーはこのファイル内のページ定義を使用して HTML ドキュメントを生成します。クライアントは同じページ定義を JavaScript にコンパイルしたものを使用して、インターフェースのインタラクションを管理します。

```text
                       app.dart
                          │
            ┌─────────────┴─────────────┐
            ▼                           ▼
         Dart VM                   JavaScript
            │                           │
            ▼                           ▼
     HTML 生成                    DOM 管理
     ページ生成                   イベント管理
     サーバー処理                 UI 更新
```

そのため、`app.dart` およびそのクライアントコンパイルに含まれる依存関係は、ブラウザ環境での動作に適している必要があります。

## 3. クライアントコードはどのようにコンパイルされるか？

Tutisella! アプリケーションを次のコマンドで実行するとします。

```bash
dart run bin/my_app.dart
```

`main()` 関数が実行され、`Tutisella().init()` メソッドが呼び出されます。

この処理中に Tutisella! は、クライアント側で使用される JavaScript ファイルを生成するために独自のコンパイルプロセスを開始します。

Tutisella! のクライアントコンパイル処理は `compileClient()` 関数によって実行されます。

### ステップ 1 | app.dart ファイルの検出

Tutisella! はまず、アプリケーションのエントリーファイルが存在するディレクトリを特定します。

ソースコードでは、この処理は次のように実行されます。

```dart
final directory = File.fromUri(Platform.script).parent;
final app = File("${directory.path}/app.dart");
```

次に、`app.dart` ファイルが存在するかどうかを確認します。

このファイルが見つからない場合、コンパイル処理は停止します。

`app.dart` ファイルがエントリーファイルと同じディレクトリに配置される理由はここにあります。

### ステップ 2 | 一時的なエントリーファイルの作成

Dart コードを JavaScript にコンパイルするには、クライアント用のエントリーポイントが必要です。

Tutisella! はこのエントリーポイントを自動的に作成します。

作成される一時ファイルの簡略化された内容は次のとおりです。

```dart
import 'package:tutisella/client.dart';

import '../app.dart';

void main() {
  initClient(
    pages,
    buildId: '...',
  );
}
```

ここでは、アプリケーションのサーバーエントリーファイルである `my_app.dart` はインポートされません。

クライアントのコンパイルは、`app.dart` とそれが必要とする依存関係を通じて実行されます。

### ステップ 3 | 依存関係のチェック

Tutisella! はコンパイル処理の前に、サーバー側とクライアント側のファイル依存関係を検査します。

クライアント環境に適さないライブラリや、許可されていない共通ファイルを検出しようとします。

この処理については、後のセクションで詳しく見ていきます。

### ステップ 4 | JavaScript 出力の生成

依存関係チェックが正常に完了すると、Dart SDK の JavaScript コンパイラが実行されます。

Tutisella! が実行する処理の簡略化されたコマンドは次のとおりです。

```bash
dart compile js main.dart -o main.js
```

コンパイルが完了した後、コンパイル中にソースファイルが変更されていないことが検証され、承認された出力が次の場所に移動されます。

```text
build/
└── main.js
```

これらの処理を手動で行う必要はありません。Tutisella! がプロセス全体を自動的に管理します。

[ソースコードを見る | compileClient](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile.dart)

[Dart | JavaScript コンパイル処理](https://dart.dev/tools/dart-compile)

## 4. ブラウザにはどのコードが送信されるか？

次のようなプロジェクト構造を持っているとします。

```text
bin/
├── my_app.dart
├── app.dart
├── server/
│   ├── database.dart
│   ├── authentication.dart
│   └── configuration.dart
└── app/
    ├── home_page.dart
    ├── profile_page.dart
    └── components/
        └── profile_card.dart
```

サーバーのエントリーファイルが次の依存関係を持っていると仮定します。

```dart
// my_app.dart

import 'package:tutisella/tutisella.dart';

import 'app.dart';
import 'server/database.dart';
import 'server/authentication.dart';
import 'server/configuration.dart';
```

一方、`app.dart` ファイルは次の依存関係を使用しているとします。

```dart
// app.dart

import 'package:tutisella/tutisella.dart';

import 'app/home_page.dart';
import 'app/profile_page.dart';
```

この場合、依存関係の関係は概ね次のようになります。

```text
my_app.dart
├── server/database.dart
├── server/authentication.dart
├── server/configuration.dart
└── app.dart
    ├── app/home_page.dart
    └── app/profile_page.dart
        └── app/components/profile_card.dart
```

クライアントコンパイラは、`app.dart` を通じて到達可能でクライアント用に選択された依存関係を評価します。

| ファイル | クライアントコンパイルの対象か？ |
|---|---|
| `my_app.dart` | いいえ |
| `server/database.dart` | いいえ |
| `server/authentication.dart` | いいえ |
| `server/configuration.dart` | いいえ |
| `app.dart` | はい |
| `app/home_page.dart` | はい |
| `app/profile_page.dart` | はい |
| `app/components/profile_card.dart` | はい |

この表は、上記で作成した依存関係構造に対して有効です。

ファイルが `server` という名前のディレクトリにあるだけでは、セキュリティは保証されません。そのファイルがどのコードによってインポートされているかが決定要因となります。

たとえば、次の使用法は誤りです。

```dart
// app.dart

import 'server/database.dart';
```

同様に、間接的な依存関係も問題を引き起こす可能性があります。

```text
app.dart
└── profile_page.dart
    └── profile_card.dart
        └── database.dart
```

`app.dart` が直接 `database.dart` ファイルをインポートしていなくても、依存関係チェーンを通じてこのファイルに到達してしまいます。

## 5. DependencyCheck とセキュリティ検査

Tutisella! は、サーバー固有のコードが誤ってクライアントコンパイルに含まれるリスクを減らすために、`DependencyCheck` という依存関係チェック機構を使用しています。

この機構は AST を通じて Dart ソースコードを検査します。

### AST とは？

AST は **Abstract Syntax Tree** の略称です。日本語では抽象構文木と訳されます。

プログラミング言語で書かれたソースコードを構造的に表現することを可能にします。

たとえば、次の Dart コードを考えてみましょう。

```dart
import 'database.dart';

void main() {
  connectDatabase();
}
```

このコードの非常に簡略化された AST 表現は次のように考えられます。

```text
CompilationUnit
├── ImportDirective
│   └── database.dart
└── FunctionDeclaration
    ├── main
    └── MethodInvocation
        └── connectDatabase
```

Tutisella! は依存関係チェックの際、特に次の Dart ディレクティブを検査します。

- `import`
- `export`
- `part`
- 条件付きインポートおよびエクスポート

この検査の後、サーバー用とクライアント用の依存関係リストが作成されます。

```text
サーバー依存関係
         │
         ├── database.dart
         ├── authentication.dart
         └── book.dart
                   │
                   └── 共通の依存関係
                   │
クライアント依存関係
         │
         ├── book.dart
         ├── home_page.dart
         └── profile_page.dart
```

Tutisella! は独自の共通フレームワーク依存関係と許可されたファイルを考慮して、2つの依存関係リストを比較します。

許可されていない競合が検出された場合、コンパイル処理は中止されます。

また、クライアントで使用できない SDK ライブラリもチェックされます。

たとえば、次のライブラリはサーバーのファイルシステムや OS リソースにアクセスできるため、クライアントコードでは使用できません。

```dart
import 'dart:io';
```

> 依存関係チェックはセキュリティ上の補助的な機構です。変数にパスワードや API キーが含まれているかどうかを自動的に判断することはできません。機密データを適切な環境に保管する責任は開発者にあります。

[ソースコードを見る | DependencyCheck](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/dependency_check.dart)

## 6. SharedFiles で共通コードを使用する

場合によっては、サーバー側とクライアント側で同じデータモデルやヘルパー関数が必要になることがあります。

たとえば、書籍を表す次の Dart クラスを考えてみましょう。

```dart
class Book {
  final String id;
  final String title;
  final String author;

  const Book({
    required this.id,
    required this.title,
    required this.author,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'author': author,
  };

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: json['id'] as String,
      title: json['title'] as String,
      author: json['author'] as String,
    );
  }
}
```

このクラスを次の場所に保存したとします。

```text
bin/
├── my_app.dart
├── app.dart
└── shared/
    └── book.dart
```

サーバー側とクライアント側の両方で使用するこのファイルを、`sharedFiles` を通じて許可できます。

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'shared/book.dart',
  ],
);
```

ファイルパスは、サーバーのエントリーファイルがあるディレクトリを基準として評価されます。

### どのファイルを共有できますか？

| ファイル内容 | 共有に適しているか？ |
|---|---|
| データモデル | はい |
| 数学的計算 | はい |
| 日付フォーマット関数 | はい |
| 一般的なバリデーション関数 | はい |
| 公開定数値 | はい |
| データベース接続情報 | いいえ |
| 秘密の API キー | いいえ |
| 暗号化に使用される秘密鍵 | いいえ |
| サーバー固有の認証サービス | いいえ |

`sharedFiles` パラメータはファイルの共通使用を許可するものであり、ファイル内の情報を隠蔽したり暗号化したりするものではありません。

依存関係エラーに遭遇した際は、該当ファイルを直接 `sharedFiles` リストに追加する前に、その内容と依存関係を確認する必要があります。

## 7. 同じパッケージが2つの異なる環境でどのように動作するか？

サーバー側とクライアント側の両方で次のパッケージを使用していることに気づいたかもしれません。

```dart
import 'package:tutisella/tutisella.dart';
```

では、同じパッケージがどのようにして互いに異なる2つの実行環境の機能を管理しているのでしょうか？

Tutisella! はこのために Dart の **Conditional Exports**（条件付きエクスポート）機能を活用しています。

たとえば、ソースコードでは `Client` クラスが次のようにエクスポートされています。

```dart
export 'src/utils/network/client_server.dart'
    if (dart.library.js_interop)
        'src/utils/network/client_web.dart';
```

コンパイル環境に応じて異なるファイルが選択されます。

```text
                  Client
                     │
         ┌───────────┴───────────┐
         ▼                       ▼
     サーバー                ブラウザ
         │                       │
client_server.dart        client_web.dart
```

ブラウザ側では、`Client.send()` が実際の HTTP リクエストを実行します。

サーバー側の対応する実装では、このメソッドはブラウザでのみ使用可能であることを通知し、`null` を返します。

同様のアプローチは次の構造でも使用されています。

- `Navigator`
- `State`
- `Session`
- `Assets`
- `TutisellaDB`
- Picker システム
- アニメーションシステム

この機構により、同じ Dart インターフェースを通じて異なる実行環境に適した実装を選択できます。

[ソースコードを見る | Tutisella! の条件付きエクスポート](https://github.com/Welverus/Tutisella/blob/main/lib/tutisella.dart)

[Dart | 条件付きインポートおよびエクスポート](https://dart.dev/tools/pub/create-packages#conditionally-importing-and-exporting-library-files)

## 8. 最初のページリクエストで何が起こるか？

ユーザーが初めて Web サイトを訪問したとします。

```text
http://localhost:8884/profile
```

ブラウザは該当アドレスに HTTP リクエストを送信します。

サーバーはリクエストを評価し、適切なページを見つけて `builder` 関数を実行し、HTML ドキュメントを生成します。

この手法は **Server-Side Rendering (SSR)** と呼ばれます。

```text
ブラウザ
    │
    │ GET /profile
    ▼
Tutisella! サーバー
    │
    ├── handle()
    ├── ページマッチング
    ├── builder(data)
    ├── Block.toHTML()
    └── HTML ドキュメント
            │
            ▼
        ブラウザ
```

ブラウザは HTML ドキュメントを受け取った後、その中の JavaScript ファイルを読み込みます。

```html
<script defer src="/main.js"></script>
```

実際のアプリケーションでは、ファイルアドレスにビルド ID が付加されることもあります。

JavaScript が実行されると、Tutisella! はクライアント側の初期化処理を行います。

1. HTML ドキュメントと JavaScript 出力のビルド ID を確認します。
2. サーバーが送信したページデータを読み込みます。
3. 現在のページの Block 構造を再評価します。
4. イベントリスナーを該当する HTML 要素にバインドします。
5. ナビゲーションシステムを初期化します。
6. `pageStarted` 関数があれば実行します。

サーバーで生成された HTML ドキュメントをクライアント側でインタラクティブにする処理は、一般的に **hydration** という概念で説明されます。

### なぜ builder 関数は複数回実行されるのか？

次の例を見てみましょう。

```dart
Page(
  path: '/',
  builder: (data) {
    print('Sayfa oluşturuluyor.');

    return [
      Block.h1('Ana Sayfa'),
    ];
  },
)
```

この関数は、サーバーが HTML ドキュメントを生成する際と、クライアントがインターフェースを準備する際の両方で実行される可能性があります。

さらに、`setState()` やアプリ内のページ遷移の際にも再評価されることがあります。

そのため、`builder` 内で次のような副作用を持つ処理を実行することは避けるべきです。

- データベースへの新規レコード追加
- 決済処理の開始
- メールの送信
- 継続的な新規タイマーの作成
- 評価のたびに HTTP リクエストを送信すること

`builder` 関数の主な責任は、現在のデータからユーザーインターフェースを構築することです。

[ソースコードを見る | サーバー側での HTML 生成](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart)

[ソースコードを見る | クライアント初期化機構](https://github.com/Welverus/Tutisella/blob/main/lib/client.dart)

[ソースコードを見る | リアクティブクライアント](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart)

## 9. サーバーからクライアントへデータを渡す

サーバーで取得したデータをページに渡すには、`Server.getPage()` メソッドを利用できます。

```dart
handle: (request) async {
  if (request.url.path == 'profile') {
    return Server.getPage(
      '/profile',
      data: {
        'username': 'JeaFriday',
        'level': 15,
      },
    );
  }

  return null;
},
```

その後、`app.dart` 内でこれらのデータを使用できます。

```dart
Page(
  path: '/profile',
  builder: (data) => [
    Block.h1(data['username']),
    Block.p('Seviye: ${data['level']}'),
  ],
)
```

では、これらのデータはサーバーとクライアントの間でどのように受け渡されているのでしょうか？

Tutisella! はページに渡された `data` オブジェクトをまず JSON 形式に変換します。

```dart
final json = jsonEncode(data);
```

次に、UTF-8 および Base64 エンコーディングを適用します。

```dart
final encodedData = base64Encode(
  utf8.encode(json),
);
```

得られた値は HTML ドキュメントの `head` セクションに追加されます。

```html
<meta
  name="tutisella-page-data"
  content="..."
>
```

クライアントが初期化されると、このデータが読み込まれ、エンコーディングがデコードされて、再び Dart の `Map` オブジェクトに変換されます。

```dart
final data = jsonDecode(
  utf8.decode(
    base64Decode(encodedData),
  ),
);
```

これにより、サーバーとクライアントは同じページデータをもとにインターフェースを構築できます。

### Base64 は安全ですか？

**Base64 はエンコーディング手法であり、暗号学的な秘匿性を提供するものではありません。**

ブラウザに送信された Base64 データは簡単にデコードできます。

次の使用法は深刻なセキュリティ問題を引き起こします。

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': 'JeaFriday',
    'password': 'gizli-parola',
    'privateApiKey': 'gizli-anahtar',
  },
);
```

`builder` 内で `username` の値だけを表示していたとしても、他のフィールドも HTML ドキュメントに含まれてしまいます。

そのため、クライアントが必要とするフィールドのみを送信する必要があります。

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': user.username,
    'profileImage': user.profileImage,
  },
);
```

また、送信されるデータは JSON 形式に変換可能である必要があります。

## 10. Client.send でサーバーにリクエストを送信する

ユーザーがページを訪問した後、再度サーバーと通信する必要が生じる場合があります。

たとえば、次のような場合です。

- 商品の在庫状況を照会する
- ユーザー情報を更新する
- 書籍をお気に入りに追加する
- ユーザーログインを実行する
- 検索結果を取得する

Tutisella! はこれらの処理のために3つの基本メソッドを提供しています。

| メソッド | 実行環境 | 役割 |
|---|---|---|
| `Client.send()` | クライアント | サーバーに JSON データを送信します。 |
| `Server.read()` | サーバー | HTTP リクエストを検証し、データを読み込みます。 |
| `Server.reply()` | サーバー | JSON 形式でレスポンスを生成します。 |

通信プロセスは次のように進行します。

```text
クライアント                       サーバー
   │                                  │
   │ Client.send()                    │
   │─────────────────────────────────►│
   │          HTTP POST               │
   │                                  │
   │                          Server.read()
   │                                  │
   │                             処理
   │                                  │
   │                         Server.reply()
   │◄─────────────────────────────────│
   │          JSON レスポンス         │
   │                                  │
   ▼                                  ▼
UI を更新
```

### Client.send()

```dart
final result = await Client.send(
  '/api/books/find',
  {
    'id': '42',
  },
);
```

この処理は同一オリジンに対して HTTP `POST` リクエストを送信します。

リクエストのボディは JSON 形式です。

```json
{
  "id": "42"
}
```

Tutisella! は必要な HTTP ヘッダーを自動的に生成します。

```http
Content-Type: application/json; charset=utf-8
Accept: application/json
X-Tutisella-Request: 1
```

### Server.read()

サーバーに到達したリクエストは `handle` 内で読み込むことができます。

```dart
final data = await Server.read(request);

if (data == null) return null;

final id = data['id'];
```

`Server.read()` は検証に失敗した場合に `null` を返します。Tutisella! は適切なエラーレスポンスを自動的に準備します。

### Server.reply()

サーバーで実行された処理の結果をクライアントに送信するために使用されます。

```dart
return Server.reply({
  'success': true,
  'title': 'Çalıkuşu',
});
```

クライアント側では、成功したレスポンスは `Map<String, dynamic>` として取得されます。

```dart
if (result != null) {
  print(result['title']);
}
```

失敗した HTTP レスポンス、接続エラー、または無効な JSON レスポンスの場合、`Client.send()` はエラーを記録して `null` を返します。

[ソースコードを見る | Client.send](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/client_web.dart)

[ソースコードを見る | Server.read と Server.reply](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/server.dart)

## 11. 実践例: 書籍の在庫照会

書籍販売アプリケーションを開発しているとします。

サーバーでは書籍のタイトル、番号、倉庫にある総在庫数が保持されています。

ユーザーにはその書籍の在庫があるかどうかを知ってもらいたいのですが、倉庫に何冊の在庫があるかは企業秘密の情報です。

この例を通じて、サーバーとクライアント間のデータ共有を見ていきましょう。

### サーバー | my_app.dart

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

const book = (
  id: '42',
  title: 'Çalıkuşu',
  stock: 7,
);

Future<void> main() async {
  await Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
    handle: handleRequest,
  );
}

Future<Response?> handleRequest(Request request) async {
  if (request.url.path.isEmpty) {
    if (request.method != 'GET' &&
        request.method != 'HEAD') {
      return Response(
        405,
        headers: {'Allow': 'GET, HEAD'},
      );
    }

    return Server.getPage(
      '/',
      data: {
        'id': book.id,
        'title': book.title,
      },
    );
  }

  if (request.url.path != 'api/stock') {
    return null;
  }

  final body = await Server.read(request);

  if (body == null) return null;

  final id = body['id'];

  if (id is! String || id.isEmpty) {
    return Server.reply(
      {'error': 'Geçersiz kitap numarası.'},
      statusCode: 400,
    );
  }

  if (id != book.id) {
    return Server.reply(
      {'error': 'Kitap bulunamadı.'},
      statusCode: 404,
    );
  }

  return Server.reply({
    'available': book.stock > 0,
  });
}
```

### クライアント | app.dart

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      Block.h1(data['title'] as String),

      Block.button(
        text: 'Stok durumunu öğren',
        onClick: (details) async {
          final result = await Client.send(
            '/api/stock',
            {
              'id': data['id'],
            },
          );

          if (result == null) {
            State('status').setText(
              'Stok bilgisi alınamadı.',
            );

            return;
          }

          State('status').setText(
            result['available'] == true
                ? 'Stokta var.'
                : 'Stokta yok.',
          );
        },
      ),

      Block.p(
        '',
        id: 'status',
      ),
    ],
  ),
];
```

### データフローを見てみましょう

ユーザーがホームページを訪問すると、サーバーは次のページデータを送信します。

```json
{
  "id": "42",
  "title": "Çalıkuşu"
}
```

ユーザーが在庫照会ボタンをクリックすると、クライアントは次のデータを送信します。

```json
{
  "id": "42"
}
```

サーバーは自身が保持している在庫数を評価します。

```dart
book.stock > 0
```

その後、処理の結果のみをクライアントに送信します。

```json
{
  "available": true
}
```

この例では、サーバーが持つ情報とクライアントがアクセスできる情報との間に意図的な分離を設けました。

| 情報 | サーバー | クライアント |
|---|---|---|
| 書籍番号 | `42` | `42` |
| 書籍タイトル | Çalıkuşu | Çalıkuşu |
| 在庫数 | `7` | 送信されない |
| 在庫状況 | `true` | `true` |

実際のアプリケーションでは、`book` 変数の代わりにデータベースから取得したレコードを使用できます。通信の基本原則は変わりません。

## 12. 機密情報をどのように保管すべきか？

アプリケーションを開発する際、次のような機密情報が必要になることがあります。

- データベースのユーザー名とパスワード
- 秘密の API キー
- メールサービスのアクセス情報
- 決済システムのキー
- 署名および暗号化キー

これらの情報はクライアントコンパイルに含めないようにする必要があります。

### 誤った使用法

```dart
// app.dart

const apiKey = 'PRIVATE_API_KEY';
```

この値がクライアント側の処理で使用されている場合、JavaScript 出力に含まれる可能性があります。

変数をプライベートとして定義しても、この問題は解決しません。

```dart
const _apiKey = 'PRIVATE_API_KEY';
```

Dart の `_` 文字はライブラリレベルでのアクセス制限を提供するものであり、コンパイルされたアプリケーション内の値の秘匿性を保証するものではありません。

### サーバー環境変数を使用する

機密情報はサーバーの実行環境から取得できます。

```dart
// server/configuration.dart

import 'dart:io';

class ServerConfig {
  static String? get apiKey {
    return Platform.environment['PRIVATE_API_KEY'];
  }
}
```

このファイルはサーバー側でのみ使用する必要があります。

```dart
// my_app.dart

import 'server/configuration.dart';
```

サービス呼び出しを実行する前に、必要な設定を確認できます。

```dart
final apiKey = ServerConfig.apiKey;

if (apiKey == null || apiKey.isEmpty) {
  return Server.reply(
    {'error': 'Servis kullanılamıyor.'},
    statusCode: 503,
  );
}
```

クライアントは実行したい処理を自身のサーバーに通知します。サーバーは必要な秘密鍵を使用して外部サービスと通信し、クライアントには共有すべき結果のみを送信します。

```text
ブラウザ
    │
    │ 処理リクエスト
    ▼
Tutisella! サーバー
    │
    │ 秘密の API キー
    ▼
外部サービス
    │
    │ サービスレスポンス
    ▼
Tutisella! サーバー
    │
    │ 共有可能な結果
    ▼
ブラウザ
```

[Dart | Platform.environment](https://api.dart.dev/dart-io/Platform/environment.html)

### Assets ディレクトリに注意する

Tutisella! プロジェクトの `assets` ディレクトリには、ブラウザに提供される公開リソースが格納されます。

```text
assets/
├── images/
├── fonts/
├── docs/
└── config.json
```

たとえば、`config.json` ファイルには次のアドレスからアクセスできます。

```text
http://localhost:8884/assets/config.json
```

そのため、機密の設定ファイル、データベースのバックアップ、`.env` ファイル、秘密鍵などを `assets` ディレクトリに保存してはなりません。

サーバー上でのみ `Assets.readFile()` や `Assets.readJson()` でファイルを読み込んでいるからといって、そのファイルが非公開になるわけではありません。

## 13. クライアントからのデータを信頼する

サーバーとクライアントの通信における重要なセキュリティ原則の1つは、クライアントから送信されるすべてのデータを検証することです。

ショッピングアプリケーションで次のリクエストが送信されたとします。

```dart
await Client.send(
  '/api/purchase',
  {
    'productId': '42',
    'price': 500,
    'quantity': 1,
  },
);
```

ユーザーはブラウザから送信されるこのリクエストを変更できます。

価格情報の正確性をクライアントが送信した値のみで受け入れるサーバーは、誤った価格で処理を実行してしまう可能性があります。

より適切なアプローチは、クライアントが購入したい商品と数量のみを通知することです。

```dart
await Client.send(
  '/api/purchase',
  {
    'productId': '42',
    'quantity': 1,
  },
);
```

サーバー側は次の処理を自身で実行します。

1. ユーザーの身元を認証します。
2. 該当する商品をデータベースから検索します。
3. 要求された数量の妥当性を確認します。
4. 信頼できるデータソースから最新の価格を取得します。
5. 在庫状況を確認します。
6. 合計金額を計算します。
7. ユーザーの処理権限を検証します。
8. 必要な条件が満たされた場合に処理を実行します。

同じ原則はユーザーのロールやアクセス権限にも当てはまります。

```dart
if (isAdmin) {
  // Yönetim panelini görüntüle
}
```

管理ボタンがクライアント側で非表示になっていても、該当するサーバー処理が権限のないユーザーに対して閉じられていることを意味するわけではありません。

**認可の判断は常にサーバー側で行われなければなりません。**

## 14. Tutisella! の通信制御

Tutisella! では、`Client.send()` と `Server.read()` が特定の通信ルールに従って動作します。

| 制御項目 | デフォルトの動作 |
|---|---|
| HTTP メソッド | `POST` |
| コンテンツタイプ | `application/json` |
| リクエストボディ | JSON オブジェクト |
| クライアントリクエストサイズ上限 | 1 MiB |
| サーバー読み込みサイズ上限 | 1 MiB |
| クライアントタイムアウト | 20秒 |
| サーバー読み込みタイムアウト | 10秒 |
| クライアントリクエストオリジン | 同一オリジン |
| HTTP リダイレクト | `Client.send()` によって拒否されます。 |

サーバー側の一部の検証エラーは、次の HTTP ステータスコードで表されます。

| HTTP コード | 説明 |
|---|---|
| `400` | 無効な JSON またはデータ構造 |
| `403` | 許可されていないリクエストオリジンまたはリクエストヘッダーの欠落 |
| `404` | 該当する処理が見つからない |
| `405` | サポートされていない HTTP メソッド |
| `408` | リクエスト読み込みのタイムアウト |
| `413` | リクエストサイズが上限を超過 |
| `415` | サポートされていないコンテンツタイプ |
| `500` | 予期しないサーバーエラー |

これらの制御はデータ転送を整理し、特定の無効なリクエストを拒否します。

しかし、`X-Tutisella-Request` ヘッダーが存在することや、リクエストが期待される JSON 構造を持っていることは、ユーザーの身元を証明するものではありません。

認証、セッション管理、アクセス権限、アプリケーション固有のデータ検証処理は別途実装する必要があります。

## 15. 推奨されるプロジェクトアーキテクチャ

Tutisella! アプリケーションが大きくなるにつれて、サーバー、クライアント、共通コードを異なるディレクトリに整理することで開発プロセスが容易になります。

```text
my_app/
│
├── bin/
│   ├── my_app.dart
│   ├── app.dart
│   │
│   ├── server/
│   │   ├── configuration.dart
│   │   ├── database.dart
│   │   ├── handle.dart
│   │   ├── authentication.dart
│   │   └── services/
│   │       ├── book_service.dart
│   │       └── user_service.dart
│   │
│   ├── app/
│   │   ├── pages/
│   │   │   ├── home_page.dart
│   │   │   └── profile_page.dart
│   │   ├── components/
│   │   │   └── book_card.dart
│   │   └── services/
│   │       └── book_client.dart
│   │
│   └── shared/
│       └── models/
│           ├── book.dart
│           └── public_user.dart
│
├── assets/
│   ├── images/
│   ├── fonts/
│   └── docs/
│
├── build/
└── pubspec.yaml
```

このディレクトリ構造はアーキテクチャの推奨案です。Tutisella! はアプリケーションのすべてのサブディレクトリをこのように構成することを強制するものではありません。

重要なのは、ファイル間の依存関係が正しく管理されていることです。

```text
         サーバー           クライアント
            │                  │
            │                  │
            └───────┬──────────┘
                    ▼
               共通コード
```

共通コードはサーバーとクライアントの両方から使用できます。クライアントに属するコードは、サーバー固有の依存関係をインポートしてはなりません。

## まとめ

Tutisella! を使用すると、同じプログラミング言語でサーバーとクライアントの両方のアプリケーションを開発できます。ただし、2つの実行環境の間には明確なセキュリティ境界が存在します。

Tutisella! アプリケーションを開発する際は、次の原則を採用してください。

1. `app.dart` ファイルがサーバーとクライアントの両方で使用されることを忘れないでください。
2. サーバー固有の処理はエントリーファイルまたはサーバーモジュールで実行してください。
3. クライアントの依存関係に機密情報を含めないでください。
4. `sharedFiles` パラメータは、意図的に共有するファイルに対してのみ使用してください。
5. `Server.getPage()` および `Server.reply()` を通じて送信されるすべてのデータは、ユーザーによって読み取られる可能性があることを前提としてください。
6. クライアントから送信されたデータはサーバー側で検証してください。
7. 認証および認可の判断はサーバーで実行してください。
8. `assets` ディレクトリには共有可能なファイルのみを配置してください。
9. エラーメッセージやログ記録に機密情報を含めないでください。
10. 本番環境では、クライアントとサーバー間の通信を HTTPS 経由で行ってください。

## ソースコード

Tutisella! のサーバーおよびクライアントアーキテクチャをより詳しく調べたい場合は、次のソースファイルを参照できます。

| ソース | 責任 |
|---|---|
| [initialize.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/services/initialize.dart) | サーバーの起動と HTTP リクエストの管理 |
| [compile.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile.dart) | Dart コードの JavaScript へのコンパイル |
| [compile_debug.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile_debug.dart) | 開発モードでの再コンパイル |
| [dependency_check.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/dependency_check.dart) | AST ベースの依存関係チェック |
| [page_renderer.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart) | HTML 生成とページデータの受け渡し |
| [client.dart](https://github.com/Welverus/Tutisella/blob/main/lib/client.dart) | クライアントの初期化とログシステム |
| [reactive_web.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart) | クライアントインターフェースと DOM 管理 |
| [server.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/server.dart) | HTTP リクエストの読み込みと応答 |
| [client_web.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/client_web.dart) | ブラウザからサーバーへのデータ送信 |
| [tutisella.dart](https://github.com/Welverus/Tutisella/blob/main/lib/tutisella.dart) | プラットフォーム固有の条件付きエクスポート |
