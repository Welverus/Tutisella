# 服务器与客户端通信

使用 Tutisella! 开发应用时，我们在服务器端和客户端都使用 Dart 编程语言编写代码。但这些代码运行在不同的运行环境中，并且拥有不同的权限。

服务器可以连接数据库、访问文件系统并使用私密 API 密钥。而客户端则运行在用户的浏览器中，负责管理用户界面。

准确理解这两个运行环境的边界，对于开发安全且可维护的 Tutisella! 应用至关重要。

在本节中，我们将探讨客户端代码是如何编译的、服务器与客户端是如何通信的，以及应如何保护敏感信息。

## 1. 什么是服务器和客户端？

Web 应用中最常用的架构之一是 **Client-Server Architecture**，即**客户端-服务器架构**。

在这种架构中，客户端请求某项服务，服务器则对请求进行评估并生成相应的响应。

```text
┌─────────────────────┐
│       客户端        │
│                     │
│  用户界面           │
│  浏览器事件         │
│  DOM 管理           │
└──────────┬──────────┘
           │
           │ HTTP 请求
           ▼
┌─────────────────────┐
│       服务器        │
│                     │
│  数据库             │
│  权限校验           │
│  业务逻辑           │
└──────────┬──────────┘
           │
           │ HTTP 响应
           ▼
        客户端
```

在 Tutisella! 中，我们可以按如下方式划分这两个环境的职责。

| 操作 | 服务器 | 客户端 |
|---|---|---|
| 生成初始 HTML 文档 | 是 | 否 |
| 重新评估用户界面 | 是 | 是 |
| 监听按钮点击事件 | 否 | 是 |
| 直接连接服务器上的数据库 | 是 | 否 |
| 存储私密 API 密钥 | 是 | 否 |
| 管理浏览器历史记录 | 否 | 是 |
| 访问服务器文件系统 | 是 | 否 |
| 验证用户权限 | 是 | 不可信 |
| 访问浏览器中的 IndexedDB 数据 | 否 | 是 |

**你必须始终牢记，运行在客户端的代码可以被用户查看、修改和伪造。**

## 2. Tutisella! 的运行架构

创建 Tutisella! 项目时，我们会看到如下文件结构。

```text
my_app/
├── bin/
│   ├── my_app.dart
│   └── app.dart
├── assets/
└── pubspec.yaml
```

在这里，两个不同的 Dart 文件承担着重要职责。

### my_app.dart

这是应用在服务器端的入口文件。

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

该文件运行在 Dart VM 上。

数据库连接、服务器服务、私密配置以及 HTTP 请求的管理都可以通过该文件来组织。

### app.dart

这是定义应用页面和用户界面的文件。

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      Block.h1('你好，世界！'),
      Block.button(
        text: '点击',
        onClick: (details) {
          print('按钮被点击了。');
        },
      ),
    ],
  ),
];
```

这里有一个非常关键的细节。

**`app.dart` 同时由服务器和客户端使用。**

服务器使用该文件中的页面定义来生成 HTML 文档。客户端则使用同一套页面定义编译为 JavaScript 后的版本来管理界面交互。

```text
                  app.dart
                     │
          ┌──────────┴──────────┐
          ▼                     ▼
      Dart VM              JavaScript
          │                     │
          ▼                     ▼
     HTML 生成              DOM 管理
     页面构建               事件管理
    服务器端操作            界面更新
```

因此，`app.dart` 以及被包含在客户端编译中的依赖项，都必须适合在浏览器环境中运行。

## 3. 客户端代码如何编译？

假设我们使用以下命令运行 Tutisella! 应用。

```bash
dart run bin/my_app.dart
```

此时会执行 `main()` 函数并调用 `Tutisella().init()` 方法。

在此过程中，Tutisella! 会启动自己的编译流程，以生成供客户端使用的 JavaScript 文件。

Tutisella! 的客户端编译操作由 `compileClient()` 函数执行。

### 步骤 1 | 查找 app.dart 文件

Tutisella! 首先会确定应用入口文件所在的目录。

在源代码中，这一步通过以下方式完成。

```dart
final directory = File.fromUri(Platform.script).parent;
final app = File("${directory.path}/app.dart");
```

接着检查 `app.dart` 文件是否存在。

如果找不到该文件，编译过程将被中止。

这就是 `app.dart` 文件必须与入口文件位于同一目录的原因。

### 步骤 2 | 创建临时入口文件

要将 Dart 代码编译为 JavaScript，需要一个客户端专用的入口点。

Tutisella! 会自动生成这个入口点。

生成的临时文件的简化内容如下所示。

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

这里不会导入应用的服务器入口文件 `my_app.dart`。

客户端编译是基于 `app.dart` 及其所需的依赖项进行的。

### 步骤 3 | 检查依赖项

在编译之前，Tutisella! 会检查服务器端和客户端的文件依赖关系。

它会尝试识别不适用于客户端环境的库，以及不被允许共享的文件。

我们将在后续章节中详细探讨这一过程。

### 步骤 4 | 生成 JavaScript 输出

当依赖检查顺利完成后，就会运行 Dart SDK 的 JavaScript 编译器。

Tutisella! 所执行操作的简化命令等价于如下命令。

```bash
dart compile js main.dart -o main.js
```

编译完成后，系统会验证源文件在编译期间未发生变化，并将确认后的输出文件移动到以下位置。

```text
build/
└── main.js
```

你无需手动执行这些操作。Tutisella! 会自动管理整个流程。

[查看源码 | compileClient](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile.dart)

[Dart | JavaScript 编译操作](https://dart.dev/tools/dart-compile)

## 4. 哪些代码会被发送到浏览器？

假设我们有如下项目结构。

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

假设我们的服务器入口文件具有以下依赖项。

```dart
// my_app.dart

import 'package:tutisella/tutisella.dart';

import 'app.dart';
import 'server/database.dart';
import 'server/authentication.dart';
import 'server/configuration.dart';
```

而我们的 `app.dart` 文件使用以下依赖项。

```dart
// app.dart

import 'package:tutisella/tutisella.dart';

import 'app/home_page.dart';
import 'app/profile_page.dart';
```

此时整体的依赖关系如下所示。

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

客户端编译器会评估通过 `app.dart` 可访问且为客户端选定的依赖项。

| 文件 | 是否包含在客户端编译范围内？ |
|---|---|
| `my_app.dart` | 否 |
| `server/database.dart` | 否 |
| `server/authentication.dart` | 否 |
| `server/configuration.dart` | 否 |
| `app.dart` | 是 |
| `app/home_page.dart` | 是 |
| `app/profile_page.dart` | 是 |
| `app/components/profile_card.dart` | 是 |

上表适用于我们前面构建的依赖结构。

仅仅将文件放在名为 `server` 的目录中并不能单独提供安全性。决定性因素是该文件被哪些代码导入。

例如，下面的用法是错误的。

```dart
// app.dart

import 'server/database.dart';
```

同样，间接依赖也可能引发问题。

```text
app.dart
└── profile_page.dart
    └── profile_card.dart
        └── database.dart
```

即使 `app.dart` 没有直接导入 `database.dart` 文件，也会通过依赖链访问到该文件。

## 5. DependencyCheck 与安全检查

为了降低服务器专用代码被意外包含进客户端编译的风险，Tutisella! 使用了一个名为 `DependencyCheck` 的依赖检查机制。

该机制通过 AST 检查 Dart 源代码。

### 什么是 AST？

AST 是 **Abstract Syntax Tree** 的缩写，中文可译为抽象语法树。

它能够以结构化的方式表示使用某种编程语言编写的源代码。

例如，来看下面这段 Dart 代码。

```dart
import 'database.dart';

void main() {
  connectDatabase();
}
```

这段代码的一个高度简化的 AST 表示可以理解如下。

```text
CompilationUnit
├── ImportDirective
│   └── database.dart
└── FunctionDeclaration
    ├── main
    └── MethodInvocation
        └── connectDatabase
```

在依赖检查期间，Tutisella! 会重点检查以下 Dart 指令。

- `import`
- `export`
- `part`
- 条件导入与条件导出

完成检查后，会分别生成服务器和客户端的依赖列表。

```text
服务器依赖项
         │
         ├── database.dart
         ├── authentication.dart
         └── book.dart
                   │
                   └── 共享依赖
                   │
客户端依赖项
         │
         ├── book.dart
         ├── home_page.dart
         └── profile_page.dart
```

Tutisella! 会结合自身的框架共享依赖以及允许共享的文件，对这两个依赖列表进行比较。

如果检测到不被允许的冲突，编译过程将被取消。

此外，无法在客户端使用的 SDK 库也会被检查。

例如，由于下面的库可以访问服务器文件系统和操作系统资源，因此无法在客户端代码中使用。

```dart
import 'dart:io';
```

> 依赖检查在安全性方面只是一种辅助机制，它无法自动判断某个变量是否包含密码或 API 密钥。将敏感数据保存在正确的运行环境中，是开发者的责任。

[查看源码 | DependencyCheck](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/dependency_check.dart)

## 6. 使用 SharedFiles 共享代码

在某些情况下，我们可能需要在服务器端和客户端同时使用相同的数据模型或辅助函数。

例如，来看下面这个表示图书的 Dart 类。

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

假设我们将这个类保存在以下路径。

```text
bin/
├── my_app.dart
├── app.dart
└── shared/
    └── book.dart
```

我们可以通过 `sharedFiles` 允许该文件同时在服务器端和客户端使用。

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'shared/book.dart',
  ],
);
```

文件路径是相对于服务器入口文件所在目录进行解析的。

### 哪些文件可以共享？

| 文件内容 | 是否适合共享？ |
|---|---|
| 数据模型 | 是 |
| 数学计算 | 是 |
| 日期格式化函数 | 是 |
| 通用校验函数 | 是 |
| 公开的常量值 | 是 |
| 数据库连接信息 | 否 |
| 私密 API 密钥 | 否 |
| 用于加密的密钥 | 否 |
| 服务器专用的身份验证服务 | 否 |

`sharedFiles` 参数只是允许某个文件被共享使用，并不会隐藏或加密文件中的信息。

当你遇到依赖错误时，在直接将相关文件添加到 `sharedFiles` 列表之前，务必先检查其内容和依赖项。

## 7. 同一个包如何在两个不同环境中运行？

你可能已经注意到，我们在服务器端和客户端都使用了下面这个包。

```dart
import 'package:tutisella/tutisella.dart';
```

那么同一个包是如何管理两个截然不同的运行环境中的特性的呢？

为此，Tutisella! 利用了 Dart 的 **Conditional Exports**，即条件导出特性。

例如，在源代码中，`Client` 类按如下方式导出。

```dart
export 'src/utils/network/client_server.dart'
    if (dart.library.js_interop)
        'src/utils/network/client_web.dart';
```

系统会根据编译环境选择不同的文件。

```text
                 Client
                    │
        ┌───────────┴───────────┐
        ▼                       ▼
     服务器                   浏览器
        │                       │
client_server.dart       client_web.dart
```

在浏览器端，`Client.send()` 会发起真实的 HTTP 请求。

而在服务器端的对应实现则会提示该方法只能在浏览器中使用，并返回 `null`。

以下结构中也采用了类似的做法。

- `Navigator`
- `State`
- `Session`
- `Assets`
- `TutisellaDB`
- 选择器系统
- 动画系统

借助这一机制，通过同一套 Dart 接口即可自动选择适配不同运行环境的实现。

[查看源码 | Tutisella! 条件导出](https://github.com/Welverus/Tutisella/blob/main/lib/tutisella.dart)

[Dart | 条件导入与条件导出](https://dart.dev/tools/pub/create-packages#conditionally-importing-and-exporting-library-files)

## 8. 首次页面请求时会发生什么？

假设用户首次访问我们的网站。

```text
http://localhost:8884/profile
```

浏览器会向该地址发送一个 HTTP 请求。

服务器评估该请求，找到对应的页面，并运行 `builder` 函数来生成 HTML 文档。

这种方法被称为 **Server-Side Rendering (SSR)**（服务端渲染）。

```text
浏览器
    │
    │ GET /profile
    ▼
Tutisella! 服务器
    │
    ├── handle()
    ├── 页面匹配
    ├── builder(data)
    ├── Block.toHTML()
    └── HTML 文档
            │
            ▼
         浏览器
```

浏览器收到 HTML 文档后，会加载其中的 JavaScript 文件。

```html
<script defer src="/main.js"></script>
```

在实际应用中，文件地址后还可能附带构建 ID。

当 JavaScript 执行时，Tutisella! 会在客户端执行以下初始化操作。

1. 校验 HTML 文档与 JavaScript 输出的构建 ID。
2. 读取服务器发送的页面数据。
3. 重新评估当前页面的 Block 结构。
4. 将事件监听器绑定到相应的 HTML 元素。
5. 初始化导航系统。
6. 如果定义了 `pageStarted` 函数，则执行该函数。

将服务器生成的 HTML 文档在客户端变为可交互状态的过程，通常被称为 **hydration**（水合）。

### 为什么 builder 函数会执行多次？

来看下面这个示例。

```dart
Page(
  path: '/',
  builder: (data) {
    print('正在构建页面。');

    return [
      Block.h1('首页'),
    ];
  },
)
```

这个函数既可能在服务器生成 HTML 文档时执行，也可能在客户端准备界面时执行。

此外，在调用 `setState()` 以及应用内页面切换期间，它也可能会被重新评估。

因此，你应当避免在 `builder` 中执行以下具有副作用的操作。

- 向数据库插入新记录。
- 发起支付操作。
- 发送电子邮件。
- 不断创建新的定时器。
- 在每次评估时发送 HTTP 请求。

`builder` 函数的核心职责是根据现有数据构建用户界面。

[查看源码 | 服务器端 HTML 生成](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart)

[查看源码 | 客户端初始化机制](https://github.com/Welverus/Tutisella/blob/main/lib/client.dart)

[查看源码 | 响应式客户端](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart)

## 9. 从服务器向客户端传递数据

我们可以使用 `Server.getPage()` 方法将在服务器端获取的数据传递给页面。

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

接着，我们可以在 `app.dart` 中使用这些数据。

```dart
Page(
  path: '/profile',
  builder: (data) => [
    Block.h1(data['username']),
    Block.p('等级：${data['level']}'),
  ],
)
```

那么这些数据是如何在服务器和客户端之间传递的呢？

Tutisella! 首先会将传给页面的 `data` 对象转换为 JSON 格式。

```dart
final json = jsonEncode(data);
```

然后应用 UTF-8 和 Base64 编码。

```dart
final encodedData = base64Encode(
  utf8.encode(json),
);
```

得到的值会被添加到 HTML 文档的 `head` 部分。

```html
<meta
  name="tutisella-page-data"
  content="..."
>
```

当客户端启动时，会读取该数据，解码后再将其转换回 Dart `Map` 对象。

```dart
final data = jsonDecode(
  utf8.decode(
    base64Decode(encodedData),
  ),
);
```

这样一来，服务器和客户端就可以基于同一份页面数据构建界面。

### Base64 安全吗？

**Base64 只是一种编码方式，并不能提供密码学意义上的保密性。**

发送到浏览器的 Base64 数据可以很容易被解码还原。

下面的用法会导致严重的安全问题。

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': 'JeaFriday',
    'password': 'secret-password',
    'privateApiKey': 'secret-key',
  },
);
```

即使你在 `builder` 中只显示了 `username` 的值，其他字段依然会被包含在 HTML 文档中。

因此，你只应该发送客户端真正需要的字段。

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': user.username,
    'profileImage': user.profileImage,
  },
);
```

此外，所发送的数据必须能够转换为 JSON 格式。

## 10. 使用 Client.send 向服务器发送请求

用户访问页面后，可能需要再次与服务器通信。

例如：

- 查询商品的库存状态。
- 更新用户信息。
- 将图书添加到收藏夹。
- 执行用户登录。
- 获取搜索结果。

Tutisella! 为这些操作提供了三个核心方法。

| 方法 | 运行环境 | 职责 |
|---|---|---|
| `Client.send()` | 客户端 | 向服务器发送 JSON 数据。 |
| `Server.read()` | 服务器 | 校验 HTTP 请求并读取数据。 |
| `Server.reply()` | 服务器 | 生成 JSON 格式的响应。 |

通信流程如下所示。

```text
客户端                             服务器
   │                                  │
   │ Client.send()                    │
   │─────────────────────────────────►│
   │          HTTP POST               │
   │                                  │
   │                          Server.read()
   │                                  │
   │                            业务处理
   │                                  │
   │                         Server.reply()
   │◄─────────────────────────────────│
   │          JSON 响应               │
   │                                  │
   ▼                                  ▼
更新界面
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

该操作会向同源地址发送一个 HTTP `POST` 请求。

请求体为 JSON 格式。

```json
{
  "id": "42"
}
```

Tutisella! 会自动生成所需的 HTTP 请求头。

```http
Content-Type: application/json; charset=utf-8
Accept: application/json
X-Tutisella-Request: 1
```

### Server.read()

到达服务器的请求可以在 `handle` 中读取。

```dart
final data = await Server.read(request);

if (data == null) return null;

final id = data['id'];
```

当校验失败时，`Server.read()` 会返回 `null`。Tutisella! 会自动生成相应的错误响应。

### Server.reply()

用于将服务器上执行操作的结果发送回客户端。

```dart
return Server.reply({
  'success': true,
  'title': '《鹪鹩》',
});
```

在客户端，成功的响应会作为一个 `Map<String, dynamic>` 返回。

```dart
if (result != null) {
  print(result['title']);
}
```

当出现失败的 HTTP 响应、连接错误或无效的 JSON 响应时，`Client.send()` 会记录错误并返回 `null`。

[查看源码 | Client.send](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/client_web.dart)

[查看源码 | Server.read 与 Server.reply](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/server.dart)

## 11. 实战示例：图书库存查询

假设我们正在开发一个图书销售应用。

服务器中保存着图书的名称、编号以及仓库中的总库存数量。

我们希望用户能够了解某本书是否有现货，但仓库中具体有多少本属于企业内部信息。

下面通过这个示例来了解服务器与客户端之间的数据共享方式。

### 服务器 | my_app.dart

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

const book = (
  id: '42',
  title: '《鹪鹩》',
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
      {'error': '无效的图书编号。'},
      statusCode: 400,
    );
  }

  if (id != book.id) {
    return Server.reply(
      {'error': '未找到该图书。'},
      statusCode: 404,
    );
  }

  return Server.reply({
    'available': book.stock > 0,
  });
}
```

### 客户端 | app.dart

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      Block.h1(data['title'] as String),

      Block.button(
        text: '查询库存状态',
        onClick: (details) async {
          final result = await Client.send(
            '/api/stock',
            {
              'id': data['id'],
            },
          );

          if (result == null) {
            State('status').setText(
              '无法获取库存信息。',
            );

            return;
          }

          State('status').setText(
            result['available'] == true
                ? '有现货。'
                : '暂无库存。',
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

### 分析数据流

当用户访问首页时，服务器会发送以下页面数据。

```json
{
  "id": "42",
  "title": "《鹪鹩》"
}
```

当用户点击库存查询按钮时，客户端会发送如下数据。

```json
{
  "id": "42"
}
```

服务器在内部评估自己的库存数量。

```dart
book.stock > 0
```

随后仅将计算结果发送给客户端。

```json
{
  "available": true
}
```

在这个示例中，我们在服务器持有的数据与客户端可访问的数据之间建立了清晰的边界。

| 信息 | 服务器 | 客户端 |
|---|---|---|
| 图书编号 | `42` | `42` |
| 图书名称 | 《鹪鹩》 | 《鹪鹩》 |
| 库存数量 | `7` | 未发送 |
| 库存状态 | `true` | `true` |

在实际应用中，可以用从数据库查询到的记录替代 `book` 变量，而通信的基本原则保持不变。

## 12. 应该如何保存敏感信息？

开发应用时，你可能会需要以下类型的敏感信息。

- 数据库用户名和密码
- 私密 API 密钥
- 邮件服务的访问凭据
- 支付系统密钥
- 签名与加密密钥

这些信息不应被包含在客户端编译中。

### 错误用法

```dart
// app.dart

const apiKey = 'PRIVATE_API_KEY';
```

如果该值被用于客户端操作，它就会被打包进输出的 JavaScript 文件中。

将变量定义为私有也无法解决这个问题。

```dart
const _apiKey = 'PRIVATE_API_KEY';
```

Dart 中的 `_` 字符只提供库级别的访问限制，并不能保证编译后应用中某个值的机密性。

### 使用服务器环境变量

你可以从服务器的运行环境中获取敏感信息。

```dart
// server/configuration.dart

import 'dart:io';

class ServerConfig {
  static String? get apiKey {
    return Platform.environment['PRIVATE_API_KEY'];
  }
}
```

该文件应当只在服务器端使用。

```dart
// my_app.dart

import 'server/configuration.dart';
```

在发起服务调用之前，可以先检查必要的配置是否存在。

```dart
final apiKey = ServerConfig.apiKey;

if (apiKey == null || apiKey.isEmpty) {
  return Server.reply(
    {'error': '服务不可用。'},
    statusCode: 503,
  );
}
```

客户端向自己的服务器通知想要执行的操作。服务器使用所需的私密密钥与外部服务通信，并且只向客户端返回允许公开的结果。

```text
浏览器
    │
    │ 操作请求
    ▼
Tutisella! 服务器
    │
    │ 私密 API 密钥
    ▼
外部服务
    │
    │ 服务响应
    ▼
Tutisella! 服务器
    │
    │ 可共享的结果
    ▼
浏览器
```

[Dart | Platform.environment](https://api.dart.dev/dart-io/Platform/environment.html)

### 注意 assets 目录

Tutisella! 项目中的 `assets` 目录用于存放面向浏览器的公开资源。

```text
assets/
├── images/
├── fonts/
├── docs/
└── config.json
```

例如，`config.json` 文件可以通过以下地址访问。

```text
http://localhost:8884/assets/config.json
```

因此，不应将私密配置文件、数据库备份、`.env` 文件或私密密钥保存在 `assets` 目录中。

即使你只在服务器上使用 `Assets.readFile()` 或 `Assets.readJson()` 读取某个文件，也并不会使该文件变成私有文件。

## 13. 信任来自客户端的数据

在服务器与客户端通信中，一项重要的安全原则是验证所有来自客户端的数据。

假设在购物应用中发送了如下请求。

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

用户可以篡改从浏览器发送的这一请求。

如果服务器仅凭客户端传来的价格信息就认可其正确性，就可能按照错误的价格完成交易。

更合理的做法是让客户端只声明想要购买的商品和数量。

```dart
await Client.send(
  '/api/purchase',
  {
    'productId': '42',
    'quantity': 1,
  },
);
```

而服务器则自行完成以下操作。

1. 验证用户身份。
2. 从数据库中查找对应商品。
3. 检查请求数量的有效性。
4. 从可信数据源获取最新价格。
5. 检查库存状态。
6. 计算总金额。
7. 验证用户的操作权限。
8. 在满足所有条件时执行交易。

同样的原则也适用于用户角色和访问权限。

```dart
if (isAdmin) {
  // 显示管理面板
}
```

在客户端隐藏一个管理按钮，并不意味着对应的服务器操作已对未授权用户关闭。

**授权决策必须始终由服务器作出。**

## 14. Tutisella! 的通信校验

在 Tutisella! 中，`Client.send()` 和 `Server.read()` 会按照特定的通信规则工作。

| 校验项 | 默认行为 |
|---|---|
| HTTP 方法 | `POST` |
| 内容类型 | `application/json` |
| 请求体 | JSON 对象 |
| 客户端请求大小限制 | 1 MiB |
| 服务器读取大小限制 | 1 MiB |
| 客户端超时时间 | 20 秒 |
| 服务器读取超时时间 | 10 秒 |
| 客户端请求来源 | 同源 |
| HTTP 重定向 | 由 `Client.send()` 拒绝。 |

服务器端的部分校验错误会通过以下 HTTP 状态码表示。

| HTTP 状态码 | 说明 |
|---|---|
| `400` | 无效的 JSON 或数据结构 |
| `403` | 不允许的请求来源或缺少请求头 |
| `404` | 未找到相应操作 |
| `405` | 不支持的 HTTP 方法 |
| `408` | 请求读取超时 |
| `413` | 请求大小超出限制 |
| `415` | 不支持的内容类型 |
| `500` | 意外的服务器错误 |

这些校验规范了数据传输并会拦截特定的无效请求。

但是，存在 `X-Tutisella-Request` 请求头或请求符合预期的 JSON 结构，并不能证明用户的身份。

身份验证、会话管理、访问权限以及特定于应用的业务数据校验仍需单独实现。

## 15. 推荐的项目架构

随着 Tutisella! 应用规模的增长，将服务器、客户端和共享代码分别组织到不同目录中有助于提升开发效率。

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

该目录结构仅作架构建议，Tutisella! 并不强制要求你按此方式组织应用的所有子目录。

真正重要的是正确管理文件之间的依赖关系。

```text
          服务器             客户端
             │                  │
             │                  │
             └───────┬──────────┘
                     ▼
                  共享代码
```

共享代码可以同时被服务器和客户端使用。客户端代码不得导入服务器专用的依赖项。

## 总结

Tutisella! 允许你使用同一种编程语言同时开发服务器和客户端应用。尽管如此，两个运行环境之间仍然存在明确的安全边界。

开发 Tutisella! 应用时，你应当遵循以下原则。

1. 牢记 `app.dart` 文件会同时在服务器和客户端中使用。
2. 将服务器专用操作放在入口文件或服务器模块中执行。
3. 不要在客户端依赖中包含敏感信息。
4. 仅对明确打算共享的文件使用 `sharedFiles` 参数。
5. 假定所有通过 `Server.getPage()` 和 `Server.reply()` 发送的数据都可被用户读取。
6. 在服务器端校验来自客户端的数据。
7. 在服务器上执行身份验证和权限校验决策。
8. 在 `assets` 目录中只存放可公开共享的文件。
9. 不要将敏感信息包含在错误消息或日志记录中。
10. 在生产环境中通过 HTTPS 进行客户端与服务器之间的通信。

## 源代码

如果你想更深入地了解 Tutisella! 的服务器与客户端架构，可以参考以下源文件。

| 源文件 | 职责 |
|---|---|
| [initialize.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/services/initialize.dart) | 启动服务器及管理 HTTP 请求 |
| [compile.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile.dart) | 将 Dart 代码编译为 JavaScript |
| [compile_debug.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile_debug.dart) | 开发模式下的重新编译 |
| [dependency_check.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/dependency_check.dart) | 基于 AST 的依赖检查 |
| [page_renderer.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart) | HTML 生成与页面数据传递 |
| [client.dart](https://github.com/Welverus/Tutisella/blob/main/lib/client.dart) | 客户端初始化与日志系统 |
| [reactive_web.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart) | 客户端界面与 DOM 管理 |
| [server.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/server.dart) | HTTP 请求的读取与响应 |
| [client_web.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/client_web.dart) | 从浏览器向服务器发送数据 |
| [tutisella.dart](https://github.com/Welverus/Tutisella/blob/main/lib/tutisella.dart) | 特定于平台的条件导出 |
