# 大規模プロジェクト構成

1ページだけの小さな試作では、すべてのコードを `app.dart` 内にまとめておくのが簡単です。しかし、プロジェクトが大きくなり、何十ものページや共通のトップメニュー、フッター領域、サーバールートが追加されると、1つのファイルは急速に複雑になります。

Tutisella! では、サーバーとクライアントの境界を崩さずに、プロジェクトを整理されたフォルダへ分割できます。

## 1. 推奨フォルダ構成

規模が大きくなる Tutisella! プロジェクトでは、サーバー側、UI ページ、共通スキーマ、定数を互いに分離する必要があります。

```text
my_app/
├── assets/
│   ├── docs/
│   ├── images/
│   └── lang/
└── bin/
    ├── my_app.dart
    ├── app.dart
    ├── constants/
    │   ├── langs.dart
    │   └── route_names.dart
    ├── server/
    │   └── handles/
    │       └── docs.dart
    └── app/
        ├── pages/
        │   ├── home_page.dart
        │   └── docs_page.dart
        └── schemas/
            ├── top_bar.dart
            └── bottom_bar.dart
```

## 2. エントリーファイルと登録ファイル

### `my_app.dart`

サーバー設定、言語リスト、`handle` ルーティング、および `Tutisella().init(...)` の呼び出しのみを保持します。ページやブロックの描画コードはここには置きません。

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';
import 'constants/langs.dart';
import 'server/handles/docs.dart';

void main() {
  Tutisella().init(
    pages,
    isDebugMode: true,
    defaultLanguage: 'tr',
    languages: langs,
    handle: (request) async {
      final parts = request.url.pathSegments;
      if (parts.firstOrNull == 'docs' && parts.length == 2) {
        return handleDocs(request);
      }
      return null;
    },
  );
}
```

### `app.dart`

テーマ定義とページリストをエクスポートします。すべてのページを 1 つの `pages()` 関数にまとめる中心ファイルです。

```dart
import 'package:tutisella/tutisella.dart';

import 'app/pages/docs_page.dart';
import 'app/pages/home_page.dart';

final theme = TutisellaTheme(
  background: Color(0x0A0A0A),
  primary: Colors.turquoise,
);

List<Page> pages() => [
  homePage(),
  docsPage(),
];
```

## 3. スキーマ（schemas）による再利用可能なコンポーネント

複数ページに表示されるトップメニュー、フッター、カード、モーダルウィンドウなどは、`app/schemas/` 配下に小さな関数として記述できます。

```dart
import 'package:tutisella/tutisella.dart';

Block topBar({required int activePage}) {
  return .row(
    mainAlignment: .spaceBetween,
    decoration: Decoration(
      width: .percent(100),
      padding: .symmetric(vertical: 14, horizontal: 24),
    ),
    contents: [
      .h2('Tutisella!'),
      .row(
        gap: .px(16),
        contents: [
          .link('/', text: Lang.get('nav_home')),
          .link('/docs', text: Lang.get('nav_docs')),
        ],
      ),
    ],
  );
}
```

ページ内で使用する場合は、その関数を呼び出すだけです。複数のブロックを返すスキーマは、`...bottomBar()` のようにスプレッド演算子で追加できます。

## 4. ページ（pages）とハンドラ（handles）

各ページは独自のファイル内に、`Page` を返す関数として記述します。

- `app/pages/` 内のファイルはブラウザ向けにもコンパイルされます。そのため、ここには決して `dart:io`、データベースドライバー、秘密の API キーを含めてはなりません。
- `server/handles/` 内のファイルは `my_app.dart` からのみインポートされます。データベースクエリ、`Assets.readFile(...)` による読み込み、`Session` チェックなどはここで行い、結果を `Server.getPage(path, data: ...)` でページへ渡します。

## 5. 定数と共有ファイル

サーバーとクライアントの双方が必要とする純粋な定数リスト（`langs.dart` など）は、独立した `constants/` フォルダに配置できます。

ただし、同じファイルを `my_app.dart`（または `server/`）と `app.dart`（または `app/`）の双方がインポートしている場合、セキュリティチェックによって競合ファイルとして停止されます。両方が本当に読み取る必要のある安全な定数ファイルがある場合は、`sharedFiles` で明示的に宣言する必要があります。

```dart
Tutisella().init(
  pages,
  sharedFiles: ['constants/langs.dart'],
);
```

## 6. よくある間違い

**`server/` 配下のファイルを誤ってページファイルからインポートしてしまった。**
コンパイラはクライアントへの漏洩を防ぐため、コンパイルを停止します。サーバーハンドラとページ間のデータ受け渡しは、`import` ではなく `Server.getPage(..., data: ...)` または `Client.send(...)` で構築してください。

**スキーマで `Page.info` を使ったが、画面サイズが大きくなっても更新されない。**
スキーマを関数として定義し、ページの `builder` 呼び出し時に `Page.info` の値を都度新しく読み取らせてください。

**`app.dart` ファイルを別のフォルダへ移動したらプロジェクトが開けなくなった。**
Tutisella! はコンパイル時にエントリーポイントの隣で `app.dart` ファイルを探します。サブページは好きなだけフォルダ分けできますが、`app.dart` ファイルはメインのエントリーファイルと同じ階層に残す必要があります。

## まとめ

| フォルダ / ファイル | 役割 | 実行場所 |
|---|---|---|
| `bin/my_app.dart` | サーバー起動とルート捕捉 | サーバーのみ |
| `bin/server/handles/` | ビジネスロジック、データ準備、認可 | サーバーのみ |
| `bin/app.dart` | テーマと `pages()` 登録ポイント | サーバーおよびクライアント |
| `bin/app/pages/` | ページ定義 | サーバーおよびクライアント |
| `bin/app/schemas/` | 共通 UI パーツ | サーバーおよびクライアント |
| `bin/constants/` | 定数値（`sharedFiles` が必要な場合あり） | 必要に応じて |
