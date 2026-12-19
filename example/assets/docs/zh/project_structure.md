# 大型项目结构

在单页小型实验中，把所有代码放在 `app.dart` 中很容易。但当项目不断扩大，加入了数十个页面、重复的顶部导航栏、页脚区域和服务器路由时，单个文件会迅速变得杂乱复杂。

Tutisella! 让你能够在不破坏服务器与客户端边界的前提下，将项目清晰地拆分到各个目录中。

## 1. 推荐的目录结构

在不断增长的 Tutisella! 项目中，应当将服务器端、界面页面、共享组件模板（schemas）以及常量彼此分离。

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

## 2. 入口与注册文件

### `my_app.dart`

仅保留服务器配置、语言列表、`handle` 路由分发以及 `Tutisella().init(...)` 调用。页面或区块绘制代码不放在这里。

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

导出主题定义和页面列表。它是将所有页面汇聚在单个 `pages()` 函数中的核心文件。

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

## 3. 使用组件模板（schemas）实现可复用组件

你可以把在多个页面中出现的顶部菜单、页脚、卡片或模态窗口作为小型函数写在 `app/schemas/` 目录下。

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

在页面中使用时，只需要调用该函数即可。对于返回多个区块的组件模板，可以通过展开运算符以 `...bottomBar()` 的形式引入。

## 4. 页面（pages）与处理器（handles）

每个页面都在各自的文件中写成一个返回 `Page` 的函数。

- `app/pages/` 中的文件也会被编译到浏览器端。因此这里绝不能包含 `dart:io`、数据库驱动或私密 API 密钥。
- `server/handles/` 中的文件仅由 `my_app.dart` 导入。数据库查询、`Assets.readFile(...)` 读取或 `Session` 校验都在这里完成，并通过 `Server.getPage(path, data: ...)` 将结果发送给页面。

## 5. 常量与共享文件

服务器和客户端都需要的纯常量列表（例如 `langs.dart`）可以单独放在 `constants/` 目录中。

但如果同一个文件同时被 `my_app.dart`（或 `server/`）和 `app.dart`（或 `app/`）导入，安全检查会将其视为冲突文件并拦截。如果你确实有一个安全的常量文件需要两边同时读取，必须通过 `sharedFiles` 显式声明它。

```dart
Tutisella().init(
  pages,
  sharedFiles: ['constants/langs.dart'],
);
```

## 6. 常见错误

**我不小心在页面文件中导入了 `server/` 下的某个文件。**
编译器会中止编译以防止代码泄露到客户端。请不要通过 `import` 来建立服务器处理器与页面之间的数据流，而应使用 `Server.getPage(..., data: ...)` 或 `Client.send(...)`。

**我在组件模板中使用了 `Page.info`，但屏幕变大时没有更新。**
请将组件模板定义为函数，并在页面的 `builder` 调用期间实时读取 `Page.info` 的值。

**我把 `app.dart` 文件移动到了另一个文件夹，项目无法启动了。**
Tutisella! 在编译时会在入口文件旁查找 `app.dart` 文件。你可以随意将子页面拆分到任意多层目录中，但 `app.dart` 必须保留在主入口文件旁。

## 总结

| 目录 / 文件 | 职责 | 运行位置 |
|---|---|---|
| `bin/my_app.dart` | 服务器启动与路由捕获 | 仅服务器端 |
| `bin/server/handles/` | 业务逻辑、数据准备、权限校验 | 仅服务器端 |
| `bin/app.dart` | 主题与 `pages()` 注册入口 | 服务器端与客户端 |
| `bin/app/pages/` | 页面定义 | 服务器端与客户端 |
| `bin/app/schemas/` | 公共界面片段 | 服务器端与客户端 |
| `bin/constants/` | 常量值（可能需要配置 `sharedFiles`） | 按需使用 |
