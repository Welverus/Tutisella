# 示例项目

在本节中，我们将从零开始构建一个小型但完整的**笔记本** Web 应用，在开发模式下运行它，然后将其部署上线。

我们的应用将具备以下功能：

- 在首页列出笔记、添加新笔记以及删除笔记
- 通过 `/note/:id` 地址访问每条笔记的独立详情页，并支持复制到剪贴板
- 在 `/about` 地址提供支持静态导出的“关于”页面
- 统一主题、顶部导航栏、通知提示（`Toast`）以及使用 Docker 部署上线

## 1. 创建项目

打开终端，创建一个新的 Dart 项目并添加 `tutisella` 包。

```bash
dart create -t console my_notes
cd my_notes
dart pub add tutisella
```

我们的目标目录结构如下：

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

## 2. 创建共享顶部导航栏

首先，编写所有页面都会用到的顶部导航栏。创建 `bin/app/components/header.dart` 文件。

```dart
import 'package:tutisella/tutisella.dart';

Block appHeader() {
  return .nav(
    label: '主导航',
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
                  .strong('我的笔记本'),
                ],
              ),
            ],
          ),
          .row(
            gap: .px(16),
            contents: [
              .link('/', text: '笔记'),
              .link('/about', text: '关于'),
            ],
          ),
        ],
      ),
    ],
  );
}
```

## 3. 编写首页

在首页中，我们将列出服务端返回的笔记。用户可以通过表单添加新笔记或删除某条笔记。创建 `bin/app/pages/home_page.dart` 文件。

```dart
import 'package:tutisella/tutisella.dart';
import '../components/header.dart';

List<Map<String, dynamic>>? localNotes;

Page homePage() {
  return Page(
    path: '/',
    seo: const Seo(
      title: '我的笔记本',
      description: '使用 Tutisella 构建的简易笔记本应用。',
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
              .h1('我的笔记'),
              .form(
                onSubmit: (details) async {
                  details.preventDefault();
                  final title = State('note-title').getValue()?.trim() ?? '';
                  final body = State('note-body').getValue()?.trim() ?? '';
                  if (title.isEmpty) {
                    showWarningToast('笔记标题不能为空。');
                    State('note-title').focus();
                    return;
                  }
                  final response = await Client.send('/api/notes/add', {
                    'title': title,
                    'body': body,
                  });
                  if (response == null || response['ok'] != true) {
                    showErrorToast('添加笔记失败。');
                    return;
                  }
                  localNotes = (response['notes'] as List)
                      .map((e) => Map<String, dynamic>.from(e as Map))
                      .toList();
                  State('note-title').setValue('');
                  State('note-body').setValue('');
                  setState();
                  showSuccessToast('笔记已添加。');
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
                      .formLabel('标题', forId: 'note-title'),
                      .inputText(
                        id: 'note-title',
                        placeholder: '例如：购物清单',
                        isRequired: true,
                      ),
                      .formLabel('内容', forId: 'note-body'),
                      .textarea(
                        id: 'note-body',
                        placeholder: '在这里输入详细内容...',
                        rows: 3,
                      ),
                      .submit('添加笔记'),
                    ],
                  ),
                ],
              ),
              if (notes.isEmpty)
                .p('尚未添加任何笔记。')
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
                                showInfoToast('笔记已删除。');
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

## 4. 编写详情页和关于页面

接下来编写点击笔记时打开的 `/note/:id` 页面。创建 `bin/app/pages/note_detail_page.dart` 文件。

```dart
import 'package:tutisella/tutisella.dart';
import '../components/header.dart';

Page noteDetailPage() {
  return Page(
    path: '/note/:id',
    seo: const Seo(
      title: '笔记详情',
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
                .h2('未找到笔记。'),
                .link('/', text: '返回首页'),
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
              .p(body.isEmpty ? '该笔记暂无内容说明。' : body),
              .row(
                gap: .px(10),
                contents: [
                  .button(
                    contents: [
                      .icon(Icons.copy, size: 16),
                      .span('复制文本'),
                    ],
                    onClick: (details) async {
                      final ok = await Clipboard.copy('$title\n\n$body');
                      if (ok) {
                        showSuccessToast('已复制到剪贴板。');
                      }
                    },
                  ),
                  .button(
                    decoration: Decoration(
                      backgroundColor: Color(0x262626),
                    ),
                    contents: [
                      .icon(Icons.arrowLeft, size: 16),
                      .span('返回'),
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

现在编写一个简单的“关于”页面，用来演示静态导出功能。创建 `bin/app/pages/about_page.dart` 文件。

```dart
import 'package:tutisella/tutisella.dart';
import '../components/header.dart';

Page aboutPage() {
  return Page(
    path: '/about',
    exportStatic: true,
    seo: const Seo(
      title: '关于',
      description: '关于我的笔记本应用的信息。',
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
            .h1('关于'),
            .p('本应用仅使用 Dart 和 Tutisella! 构建。'),
          ],
        ),
      ),
    ],
  );
}
```

## 5. 主题与页面注册（app.dart）

将所有页面和共享主题汇总到 `bin/app.dart` 中。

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

> 要在每个页面中应用该主题，请在对应的页面文件（`home_page.dart`、`note_detail_page.dart`、`about_page.dart`）中添加 `import '../../app.dart';`，并在 `Page(...)` 中传入 `theme: appTheme` 参数。

## 6. 编写服务端与路由处理（my_notes.dart）

打开 `bin/my_notes.dart` 文件，并将其内容修改如下。

```dart
import 'package:tutisella/tutisella.dart';
import 'app.dart';

final List<Map<String, dynamic>> notes = [
  {'id': '1', 'title': '欢迎使用', 'body': '这是你的第一条示例笔记。'},
];
int nextId = 2;

void main(List<String> arguments) {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
    seo: const Seo(
      siteUrl: 'https://ornek.com',
      siteName: '我的笔记本',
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

## 7. 在开发模式下运行

现在让我们运行应用：

```bash
dart run bin/my_notes.dart
```

当你在终端中看到 `http://localhost:8884` 地址时，在浏览器中打开它。

1. 添加一条新笔记，观察它无需刷新页面即可出现在列表中。
2. 点击笔记标题进入 `/note/1` 详情页，并尝试点击 `复制文本` 按钮。
3. 通过顶部菜单切换到 `/about` 页面。

在开发模式下，你对 `.dart` 文件所做的每一次修改都会自动重新编译并刷新浏览器。

## 8. 部署上线

测试完成后，在 `bin/my_notes.dart` 中将 `isDebugMode` 的值设为 `false`（或通过容器启动运行环境）：

```dart
Tutisella().init(
  pages,
  isDebugMode: false,
  systemLanguage: .trTR,
  seo: const Seo(
    siteUrl: 'https://seninalanadin.com',
    siteName: '我的笔记本',
    language: 'tr',
  ),
  handle: ...,
);
```

随后运行一次应用，或使用 Docker 启动服务：

```bash
docker compose up -d --build
```

Tutisella! 会为你生成以下文件：
- `build/main.js`、`build/manifest.json`、`build/robots.txt`、`build/sitemap.xml`
- 标记为静态导出的 `/about` 页面对应的 `build/static/about/index.html`
- 项目根目录下的 `.dockerignore`、`Dockerfile` 和 `docker-compose.yml`

## 总结

在本示例中，我们将 Tutisella! 的核心组件组合到了一个完整的应用中：

- **服务端与客户端分离：** `my_notes.dart` 负责管理数据，`app.dart` 和各个页面负责渲染界面。
- **通信：** 表单通过 `Client.send` 向服务端发送数据，`Server.read` 和 `Server.reply` 负责处理并响应请求。
- **动态页面：** 通过 `handle` 捕获 `/note/:id` 请求，并使用 `Server.getPage` 填充页面数据。
- **内置工具：** 只需一行代码即可调用 `Icons`、`Clipboard`、`Navigator.goPage` 和 `Toast` 通知。