# サンプルプロジェクト

このセクションでは、ゼロから小さいながらも実用的な**メモ帳**ウェブアプリを作成し、開発モードで実行したあと、本番環境に公開します。

このアプリには次の機能があります。

- トップページでのノート一覧表示、新規ノートの追加、ノートの削除
- `/note/:id` のURLによる各ノートの個別詳細ページとクリップボードへのコピー
- `/about` のURLにある静的エクスポート対応の概要ページ
- 共通テーマ、ヘッダーバー、通知（`Toast`）、およびDockerによる公開

## 1. プロジェクトの作成

ターミナルを開き、新しいDartプロジェクトを作成して `tutisella` パッケージを追加します。

```bash
dart create -t console my_notes
cd my_notes
dart pub add tutisella
```

目指すファイル構成は次のとおりです。

```text
my_notes/
├── bin/
│   ├── my_notes.dart
│   ├── app.dart
│   └── app/
│       ├── components/
│       │   └── header.dart
│       └── pages/
│           ├── home_page.dart
│           ├── note_detail_page.dart
│           └── about_page.dart
└── pubspec.yaml
```

## 2. 共通ヘッダーバーの作成

まず、すべてのページで使用する上部ナビゲーションバーを記述します。`bin/app/components/header.dart` ファイルを作成してください。

```dart
import 'package:tutisella/tutisella.dart';

Block appHeader() {
  return .nav(
    label: 'メインナビゲーション',
    decoration: Decoration(
      width: .percent(100),
      padding: .px(16),
      backgroundColor: Color(0x171717),
      borderRadius: .px(12),
    ),
    contents: [
      .row(
        mainAlignment: .spaceBetween,
        crossAlignment: .center,
        contents: [
          .link(
            '/',
            contents: [
              .row(
                gap: .px(8),
                crossAlignment: .center,
                contents: [
                  .icon(Icons.note, size: 22, color: Colors.turquoise),
                  .strong('マイノート'),
                ],
              ),
            ],
          ),
          .row(
            gap: .px(16),
            contents: [
              .link('/', text: 'ノート'),
              .link('/about', text: '概要'),
            ],
          ),
        ],
      ),
    ],
  );
}
```

## 3. トップページの記述

トップページでは、サーバーから取得したノートを一覧表示します。ユーザーはフォームから新しいノートを追加したり、ノートを削除したりできます。`bin/app/pages/home_page.dart` ファイルを作成してください。

```dart
import 'package:tutisella/tutisella.dart';
import '../components/header.dart';

List<Map<String, dynamic>>? localNotes;

Page homePage() {
  return Page(
    path: '/',
    seo: const Seo(
      title: 'マイノート',
      description: 'Tutisellaで作成したシンプルなメモ帳。',
      includeInSitemap: true,
    ),
    builder: (data) {
      final serverNotes = (data['notes'] as List?)
              ?.map((e) => Map<String, dynamic>.from(e as Map))
              .toList() ??
          <Map<String, dynamic>>[];
      final notes = localNotes ?? serverNotes;
      return [
        .center(
          content: .column(
            gap: .px(20),
            decoration: Decoration(
              width: .percent(100),
              maxWidth: .px(640),
              padding: .px(24),
            ),
            contents: [
              appHeader(),
              .h1('マイノート'),
              .form(
                onSubmit: (details) async {
                  details.preventDefault();
                  final title = State('note-title').getValue()?.trim() ?? '';
                  final body = State('note-body').getValue()?.trim() ?? '';
                  if (title.isEmpty) {
                    showWarningToast('ノートのタイトルは空にできません。');
                    State('note-title').focus();
                    return;
                  }
                  final response = await Client.send('/api/notes/add', {
                    'title': title,
                    'body': body,
                  });
                  if (response == null || response['ok'] != true) {
                    showErrorToast('ノートを追加できませんでした。');
                    return;
                  }
                  localNotes = (response['notes'] as List)
                      .map((e) => Map<String, dynamic>.from(e as Map))
                      .toList();
                  State('note-title').setValue('');
                  State('note-body').setValue('');
                  setState();
                  showSuccessToast('ノートを追加しました。');
                },
                contents: [
                  .column(
                    gap: .px(10),
                    decoration: Decoration(
                      padding: .px(16),
                      backgroundColor: Color(0x171717),
                      borderRadius: .px(12),
                    ),
                    contents: [
                      .formLabel('タイトル', forId: 'note-title'),
                      .inputText(
                        id: 'note-title',
                        placeholder: '例: 買い物リスト',
                        isRequired: true,
                      ),
                      .formLabel('内容', forId: 'note-body'),
                      .textarea(
                        id: 'note-body',
                        placeholder: 'ここに詳細を入力...',
                        rows: 3,
                      ),
                      .submit('ノートを追加'),
                    ],
                  ),
                ],
              ),
              if (notes.isEmpty)
                .p('まだノートが追加されていません。')
              else
                .column(
                  gap: .px(10),
                  contents: [
                    for (final note in notes)
                      .row(
                        id: 'note-${note['id']}',
                        mainAlignment: .spaceBetween,
                        crossAlignment: .center,
                        decoration: Decoration(
                          padding: .px(14),
                          backgroundColor: Color(0x171717),
                          borderRadius: .px(10),
                        ),
                        contents: [
                          .link(
                            '/note/${note['id']}',
                            text: note['title'].toString(),
                          ),
                          .button(
                            decoration: Decoration(
                              backgroundColor: Color(0x262626),
                            ),
                            contents: [
                              .icon(Icons.trash, size: 16),
                            ],
                            onClick: (details) async {
                              final response = await Client.send(
                                '/api/notes/delete',
                                {'id': note['id']},
                              );
                              if (response != null && response['ok'] == true) {
                                localNotes = (response['notes'] as List)
                                    .map((e) => Map<String, dynamic>.from(e as Map))
                                    .toList();
                                setState();
                                showInfoToast('ノートを削除しました。');
                              }
                            },
                          ),
                        ],
                      ),
                  ],
                ),
            ],
          ),
        ),
      ];
    },
  );
}
```

## 4. 詳細ページと概要ページの記述

ノートをクリックしたときに開く `/note/:id` ページを記述します。`bin/app/pages/note_detail_page.dart` ファイルを作成してください。

```dart
import 'package:tutisella/tutisella.dart';
import '../components/header.dart';

Page noteDetailPage() {
  return Page(
    path: '/note/:id',
    seo: const Seo(
      title: 'ノート詳細',
    ),
    builder: (data) {
      final note = data['note'] as Map<String, dynamic>?;
      if (note == null) {
        return [
          .center(
            content: .column(
              gap: .px(16),
              decoration: Decoration(padding: .px(24)),
              contents: [
                .h2('ノートが見つかりません。'),
                .link('/', text: 'ホームに戻る'),
              ],
            ),
          ),
        ];
      }
      final title = note['title'].toString();
      final body = note['body'].toString();
      return [
        .center(
          content: .column(
            gap: .px(16),
            decoration: Decoration(
              width: .percent(100),
              maxWidth: .px(640),
              padding: .px(24),
            ),
            contents: [
              appHeader(),
              .h1(title),
              .p(body.isEmpty ? 'このノートには説明がありません。' : body),
              .row(
                gap: .px(10),
                contents: [
                  .button(
                    contents: [
                      .icon(Icons.copy, size: 16),
                      .span('テキストをコピー'),
                    ],
                    onClick: (details) async {
                      final ok = await Clipboard.copy('$title\n\n$body');
                      if (ok) {
                        showSuccessToast('クリップボードにコピーしました。');
                      }
                    },
                  ),
                  .button(
                    decoration: Decoration(
                      backgroundColor: Color(0x262626),
                    ),
                    contents: [
                      .icon(Icons.arrowLeft, size: 16),
                      .span('戻る'),
                    ],
                    onClick: (details) => Navigator.goPage('/'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ];
    },
  );
}
```

次に、静的エクスポートを示すためにシンプルな概要ページを記述します。`bin/app/pages/about_page.dart` ファイルを作成してください。

```dart
import 'package:tutisella/tutisella.dart';
import '../components/header.dart';

Page aboutPage() {
  return Page(
    path: '/about',
    exportStatic: true,
    seo: const Seo(
      title: '概要',
      description: 'マイノートアプリについての情報。',
      includeInSitemap: true,
    ),
    builder: (data) => [
      .center(
        content: .column(
          gap: .px(16),
          decoration: Decoration(
            width: .percent(100),
            maxWidth: .px(640),
            padding: .px(24),
          ),
          contents: [
            appHeader(),
            .h1('概要'),
            .p('このアプリはDartとTutisella!のみを使用して作成されています。'),
          ],
        ),
      ),
    ],
  );
}
```

## 5. テーマとページの登録（app.dart）

ページと共通テーマを `bin/app.dart` にまとめます。

```dart
import 'package:tutisella/tutisella.dart';
import 'app/pages/about_page.dart';
import 'app/pages/home_page.dart';
import 'app/pages/note_detail_page.dart';

TutisellaTheme get appTheme => const TutisellaTheme(
      colorScheme: .dark,
    );

List<Page> pages() => [
      homePage(),
      noteDetailPage(),
      aboutPage(),
    ];
```

> テーマを各ページに適用するには、対象のページファイル（`home_page.dart`、`note_detail_page.dart`、`about_page.dart`）に `import '../../app.dart';` の行を追加し、`Page(...)` 内で `theme: appTheme` パラメータを指定してください。

## 6. サーバーとルーティングの記述（my_notes.dart）

`bin/my_notes.dart` ファイルを開き、内容を次のように編集します。

```dart
import 'package:tutisella/tutisella.dart';
import 'app.dart';

final List<Map<String, dynamic>> notes = [
  {'id': '1', 'title': 'ようこそ', 'body': 'これは最初のサンプルノートです。'},
];
int nextId = 2;

void main(List<String> arguments) {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
    seo: const Seo(
      siteUrl: 'https://ornek.com',
      siteName: 'マイノート',
      language: 'tr',
    ),
    handle: (request) async {
      final path = '/${request.url.path}';
      if (path == '/') {
        return Server.getPage('/', data: {'notes': notes});
      }
      if (path == '/api/notes/add') {
        final body = await Server.read(request);
        if (body == null) {
          return Server.reply({'ok': false}, statusCode: 400);
        }
        final title = body['title']?.toString().trim() ?? '';
        if (title.isEmpty) {
          return Server.reply({'ok': false}, statusCode: 400);
        }
        notes.insert(0, {
          'id': '${nextId++}',
          'title': title,
          'body': body['body']?.toString().trim() ?? '',
        });
        return Server.reply({'ok': true, 'notes': notes});
      }
      if (path == '/api/notes/delete') {
        final body = await Server.read(request);
        if (body == null) {
          return Server.reply({'ok': false}, statusCode: 400);
        }
        final id = body['id']?.toString();
        notes.removeWhere((item) => item['id'] == id);
        return Server.reply({'ok': true, 'notes': notes});
      }
      final parts = request.url.pathSegments;
      if (parts.length == 2 && parts.first == 'note') {
        final id = parts[1];
        final note = notes.where((item) => item['id'] == id).firstOrNull;
        if (note == null) {
          return Server.getPage('/404');
        }
        return Server.getPage('/note/$id', data: {'note': note});
      }
      return null;
    },
  );
}
```

## 7. 開発モードでの実行

それではアプリを実行してみましょう。

```bash
dart run bin/my_notes.dart
```

ターミナルに `http://localhost:8884` が表示されたら、ブラウザで開きます。

1. 新しいノートを追加し、ページがリロードされずに一覧へ反映されることを確認します。
2. ノートのタイトルをクリックして `/note/1` の詳細ページへ移動し、`テキストをコピー` ボタンを試します。
3. 上部メニューから `/about` ページへ移動します。

開発モードでは、`.dart` ファイルを変更するたびに自動でコンパイルされ、ブラウザがリロードされます。

## 8. 公開

テストが完了したら、`bin/my_notes.dart` 内の `isDebugMode` の値を `false` に設定します（またはコンテナで環境を起動します）。

```dart
Tutisella().init(
  pages,
  isDebugMode: false,
  systemLanguage: .trTR,
  seo: const Seo(
    siteUrl: 'https://seninalanadin.com',
    siteName: 'マイノート',
    language: 'tr',
  ),
  handle: ...,
);
```

続いて、アプリを一度実行するか、Dockerで起動すると次のようになります。

```bash
docker compose up -d --build
```

Tutisella! が次のファイルを自動で用意します。
- `build/main.js`、`build/manifest.json`、`build/robots.txt`、`build/sitemap.xml`
- 静的マーク付きの `/about` ページ用の `build/static/about/index.html`
- プロジェクトルートにある `.dockerignore`、`Dockerfile`、`docker-compose.yml`

## まとめ

このサンプルでは、Tutisella! の主要な要素を1つのアプリにまとめました。

- **サーバーとクライアントの分離:** `my_notes.dart` がデータを管理し、`app.dart` と各ページがUIを描画しました。
- **通信:** フォームが `Client.send` でサーバーにデータを送信し、`Server.read` と `Server.reply` が応答しました。
- **動的ページ:** `handle` を通じて `/note/:id` リクエストを受け取り、`Server.getPage` で内容を構成しました。
- **組み込みツール:** `Icons`、`Clipboard`、`Navigator.goPage`、`Toast` 通知を1行ずつで簡単に使用しました。
