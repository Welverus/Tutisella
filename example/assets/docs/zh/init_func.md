# 初始化函数

Dart 应用程序的入口点是 `main()` 函数。而在 Tutisella! 应用中，我们会在该函数内创建一个 `Tutisella` 对象并调用 `init()` 方法。

`init()` 方法承担了从应用配置、客户端代码编译，到启动 HTTP 服务器以及处理传入请求等多项任务。

在本节中，我们将介绍 `init()` 方法的参数以及应用启动过程中执行的操作。

## 1. 启动应用

启动 Tutisella! 应用最基本的方式如下所示。

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

void main() {
  Tutisella().init(pages);
}
```

在这种用法下，Tutisella! 会为所有配置选项使用默认值。

在开发过程中，我们通常建议你使用如下配置。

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

`init()` 是一个异步运行并返回 `Future<void>` 的方法。如果你希望等待初始化操作完成，可以使用 `await`。

```dart
Future<void> main() async {
  await Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
  );
}
```

[查看源代码 | Tutisella 类与 init 方法](https://github.com/Welverus/Tutisella/blob/main/lib/src/services/initialize.dart)

## 2. Init 参数

`init()` 方法在源代码中的定义如下所示。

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

这些参数中只有第一个是必需的。其他参数可以根据应用需求进行配置。

| 参数 | 默认值 | 作用 |
|---|---|---|
| `pages` | 必需 | 提供应用页面列表的函数。 |
| `systemLanguage` | `.enEN` | 设置系统消息的语言。 |
| `languages` | `[]` | 应用支持的语言。空列表表示关闭多语言路由。 |
| `defaultLanguage` | `null` | 应用的默认语言。未指定或不受支持时，使用列表中的第一种语言。 |
| `iWorkJustDesign` | `false` | 用于使用先前编译结果的旧版配置选项。 |
| `isDebugMode` | `false` | 控制开发模式。 |
| `sharedFiles` | `[]` | 指定允许在服务器与客户端之间共享的文件。 |
| `seo` | `Seo()` | 设置应用的全局 SEO 配置。 |
| `manifestData` | `{}` | 自定义 Web 应用清单（Manifest）。 |
| `generateDocker` | `true` | 控制是否生成 Docker 配置文件。 |
| `dockerImage` | `null` | 指定 Docker 基础镜像。 |
| `fileUpload` | `null` | 配置文件上传系统。 |
| `maxConcurrentRequests` | `100` | 设置可同时处理的请求数量。 |
| `maxQueuedRequests` | `1000` | 设置可在队列中等待的请求数量。 |
| `requestQueueTimeout` | `5 秒` | 设置请求在队列中等待的最长时间。 |
| `gzipEnabled` | `true` | 控制 Gzip 压缩。 |
| `gzipLevel` | `6` | 设置压缩级别。 |
| `gzipMinSize` | `1024` | 以字节为单位设置进行压缩的最小响应大小。 |
| `handle` | `null` | 用于处理传入的 HTTP 请求。 |
| `onClientError` | `null` | 捕获客户端上报的错误。 |
| `onClientLOG` | `null` | 捕获客户端传来的其他日志记录。 |

## 3. Pages 函数

`init()` 方法的第一个参数具有如下类型。

```dart
List<Page> Function() pages
```

该表达式表示一个不接收任何参数并返回 `List<Page>` 的函数。

它可以在 `app.dart` 中按如下方式定义。

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      .h1('首页'),
    ],
  ),
  Page(
    path: '/about',
    builder: (data) => [
      .h1('关于我们'),
    ],
  ),
];
```

这里有一个需要注意的重要细节。

```dart
Tutisella().init(pages);
```

上述用法是正确的。

```dart
Tutisella().init(pages());
```

而这种用法会导致类型不匹配。

| 表达式 | 类型 |
|---|---|
| `pages` | `List<Page> Function()` |
| `pages()` | `List<Page>` |

`pages` 表示函数本身，而 `pages()` 表示调用该函数后得到的列表。

Tutisella! 会接收函数本身，以便在需要时重新构建页面列表。

因此，你应当避免在 `pages()` 内部执行诸如建立数据库连接或创建文件等只希望执行一次的操作。

此外，Tutisella! 在编译客户端代码时会导入入口文件所在目录中的 `app.dart` 文件，并使用其中的 `pages` 函数。因此，该文件的名称、位置以及函数的名称都十分重要。

[Dart | 函数与函数类型](https://dart.dev/language/functions)

[查看源代码 | 客户端编译器](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile.dart)

## 4. 开发模式与发布模式

Tutisella! 拥有两种基本运行模式。使用哪种模式由 `isDebugMode` 参数决定。

### 开发模式

```dart
Tutisella().init(
  pages,
  isDebugMode: true,
);
```

启用开发模式后，Tutisella! 会监听项目中 Dart 文件的变化。

当检测到变化时，客户端代码会被重新编译。编译成功后，浏览器会检测到新版本并刷新页面。

这一机制称为 **Live Reload**（实时重载）。

Tutisella! 每隔 500 毫秒检查一次文件变更。

若你在服务器端运行的 `handle`、`init()` 配置或其他服务器代码中进行了修改，则需要重启应用才能生效。

### 发布模式

```dart
Tutisella().init(
  pages,
  isDebugMode: false,
);
```

发布模式是默认的运行模式。在此模式下，客户端代码会被编译，部署文件会被生成；如果启用了相关选项，还会生成静态页面输出。

| 特性 | 开发模式 | 发布模式 |
|---|---|---|
| `isDebugMode` | `true` | `false` |
| 服务器地址 | `127.0.0.1` | `0.0.0.0` |
| 端口 | `8884` | `8884` |
| JavaScript 编译 | 有 | 有 |
| 自动重新编译 | 有 | 无 |
| Live Reload | 有 | 无 |
| 静态页面生成 | 无 | 可选 |
| Docker 文件生成 | 无 | 可选 |
| 强制 `noindex` | 有 | 无 |

`0.0.0.0` 地址使服务器能够监听所有可用的 IPv4 网络接口。因此，在发布模式下，应用能否通过网络访问取决于你的防火墙和网络配置。

### iWorkJustDesign

```dart
iWorkJustDesign: true,
```

该参数目前仍保留在源代码中。但在当前版本中，出于安全原因，不再允许复用先前的 JavaScript 编译结果。

即使启用了该参数，在发布模式下仍会执行一次全新的编译。

[查看源代码 | DebugCompiler](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile_debug.dart)

## 5. 系统语言

`systemLanguage` 用于指定 Tutisella! 生成的系统消息以何种语言显示。

```dart
Tutisella().init(
  pages,
  systemLanguage: PrintLang.trTR,
);
```

可用的语言选项如下。

| 值 | 语言 |
|---|---|
| `PrintLang.trTR` | 土耳其语 |
| `PrintLang.enEN` | 英语 |

你也可以利用 Dart 基于上下文的简写语法按如下方式使用。

```dart
systemLanguage: .trTR,
```

该参数会影响编译消息、警告、错误提示以及其他受支持的系统日志。

而你网站的内容语言则可以通过 `Seo` 类的 `language` 参数来设置。

## 6. SEO 与 Manifest 配置

Tutisella! 允许你通过 `init()` 定义适用于应用所有页面的通用 SEO 信息。

```dart
Tutisella().init(
  pages,
  seo: const Seo(
    siteUrl: 'https://example.com',
    siteName: '我的书库',
    title: '我的书库',
    description: '我的个人藏书。',
    language: 'tr',
    locale: 'tr_TR',
    author: 'JeaFriday',
    favicon: '/assets/images/favicon.png',
    faviconType: 'image/png',
  ),
);
```

这里定义的信息构成了应用的全局 SEO 配置。

如果某个页面有其自身的 SEO 信息，Tutisella! 会将全局配置与页面配置合并。页面级别定义的值具有更高的优先级。

### Manifest

Web 应用清单（Manifest）是一个 JSON 文档，用于向浏览器提供应用名称、图标、起始地址以及显示方式等信息。

```dart
Tutisella().init(
  pages,
  manifestData: {
    'name': '我的书库',
    'short_name': '书库',
    'start_url': '/',
    'display': 'standalone',
    'background_color': '#FFFFFF',
    'theme_color': '#171717',
  },
);
```

Tutisella! 会根据 SEO 配置生成清单所需的基本值。你在 `manifestData` 中提供的值会覆盖对应的默认字段。

在初始化过程中，系统会自动生成以下文件。

```text
build/
├── main.js
├── manifest.json
├── robots.txt
└── sitemap.xml
```

| 文件 | 作用 |
|---|---|
| `main.js` | 包含在浏览器中运行的已编译 Dart 代码。 |
| `manifest.json` | 包含 Web 应用的清单信息。 |
| `robots.txt` | 包含针对搜索引擎爬虫的规则。 |
| `sitemap.xml` | 包含提供给搜索引擎的页面地址。 |

[查看源代码 | SEO 配置](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/seo.dart)

[查看源代码 | 部署文件生成](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/deployment_files.dart)

## 7. SharedFiles 与依赖检查

在 Tutisella! 应用中，Dart 代码可以在两种不同的运行环境中使用。

- 运行在服务器上的 Dart 代码。
- 编译为 JavaScript 并在浏览器中运行的 Dart 代码。

这两种环境可访问的资源彼此不同。例如，将服务器端使用的数据库连接或私有 API 密钥包含进客户端代码中，可能会引发严重的安全问题。

Tutisella! 在编译期间会检查服务器与客户端的依赖关系，以发现不被允许的文件共享。

不过，有时你可能希望在两种环境中同时使用某些文件。

```text
bin/
├── my_app.dart
├── app.dart
├── server/
│   └── database.dart
└── shared/
    └── book.dart
```

例如，假设我们在 `book.dart` 中定义了一个将在服务器和客户端同时使用的数据模型。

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

我们可以明确允许该文件在这两个环境之间共享。

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'shared/book.dart',
  ],
);
```

文件路径会相对于应用入口文件所在的目录进行解析。

你必须确保添加到 `sharedFiles` 中的文件适合在浏览器环境中运行，并且不包含敏感信息。

[查看源代码 | DependencyCheck](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/dependency_check.dart)

## 8. 请求队列与并发

Web 服务器可能会同时收到大量 HTTP 请求。为了控制服务器的资源消耗，Tutisella! 内置了请求队列机制。

```dart
Tutisella().init(
  pages,
  maxConcurrentRequests: 100,
  maxQueuedRequests: 1000,
  requestQueueTimeout: const Duration(seconds: 5),
);
```

在此配置下，服务器最多同时处理 100 个请求。

当处理容量已满时，新请求会被放入队列。队列中最多可等待 1000 个请求。

当队列已满或某个请求的等待时间超过 5 秒时，服务器会返回 `503 Service Unavailable` 响应。

```text
传入的 HTTP 请求
         │
         ▼
     处理容量
         │
    ┌────┴────┐
    │         │
   空闲      已满
    │         │
    ▼         ▼
   处理     加入队列
              │
         ┌────┴────┐
         │         │
      容量空闲   超时或
                 队列已满
         │         │
         ▼         ▼
        处理      503
```

`requestQueueTimeout` 仅限制请求在队列中等待的时间，不会限制已经开始处理的请求的总运行时间。

你可以根据服务器的处理器性能、内存容量以及应用所执行的操作来调整这些值。

[查看源代码 | RequestQueue](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/request_queue.dart)

## 9. Gzip 压缩

Gzip 是一种用于减小通过 HTTP 传输的数据体积的压缩方法。

在 Tutisella! 中，该功能默认处于启用状态。

```dart
Tutisella().init(
  pages,
  gzipEnabled: true,
  gzipLevel: 6,
  gzipMinSize: 1024,
);
```

| 参数 | 说明 |
|---|---|
| `gzipEnabled` | 启用或禁用压缩。 |
| `gzipLevel` | 设置压缩级别。 |
| `gzipMinSize` | 设置可进行压缩的最小响应大小。 |

HTML、CSS、JavaScript、JSON、XML 和 SVG 等内容均适合进行压缩。

在压缩响应之前，Tutisella! 会检查浏览器是否支持 Gzip、内容类型、响应大小以及各种 HTTP 请求头。

例如，在默认配置下，小于 1024 字节的响应不会被压缩。包含 Cookie 或授权头的请求也会被排除在压缩范围之外。

[查看源代码 | GzipMiddleware](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/gzip.dart)

## 10. HTTP 请求与客户端日志

你可以通过 `init()` 捕获发送到服务器的请求以及来自客户端的日志记录。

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
    print('客户端错误: $error');
  },
  onClientLOG: (log) {
    print('客户端日志: $log');
  },
);
```

### handle

允许你在应用级别处理传入的 HTTP 请求。通过该函数，你可以构建页面、返回 API 响应以及执行用户鉴权。

### onClientError

允许你捕获通过 Tutisella! 客户端日志系统上报给服务器的错误。

### onClientLOG

允许你捕获由客户端发送给服务器的除错误之外的其他日志记录。

你可以利用这些函数搭建自己的日志记录系统，或将应用接入外部错误追踪服务。

## 11. Docker 与文件上传配置

Tutisella! 可以自动生成应用在 Docker 环境中运行所需的配置文件。

```dart
Tutisella().init(
  pages,
  generateDocker: true,
);
```

在满足条件的情况下，发布模式会生成以下文件。

```text
my_app/
├── .dockerignore
├── Dockerfile
└── docker-compose.yml
```

Tutisella! 不会覆盖已有的 Docker 配置文件。

默认情况下，系统会选择与当前所用 Dart SDK 版本相匹配的 Docker 镜像。如有需要，你也可以自行指定基础镜像。

```dart
Tutisella().init(
  pages,
  generateDocker: true,
  dockerImage: 'dart:3.14.2-sdk',
);
```

如果不希望自动生成 Docker 文件，可以将 `generateDocker` 参数设置为 `false`。

### FileUpload

`fileUpload` 参数用于配置 Tutisella! 内置的文件上传与文件分发机制。

由于其默认值为 `null`，文件上传系统在初始状态下处于禁用状态。

该参数接收一个 `FileUpload` 对象。文件上传目录和访问规则均通过该类进行配置。

[查看源代码 | FileUpload](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/file_upload_server.dart)

## 12. Init 在后台是如何工作的？

当我们调用 `Tutisella().init()` 方法时，系统会执行一系列初始化准备工作。

我们可以将该过程简化并展示如下。

```text
main()
  │
  └── Tutisella().init()
          │
          ├── 设置系统语言
          ├── 校验配置值
          ├── 创建请求队列
          ├── 准备 SEO 配置
          ├── 准备静态资源
          ├── 启动文件上传系统
          ├── 生成构建 ID
          ├── 检查依赖关系
          ├── 将客户端代码编译为 JavaScript
          ├── 生成部署文件
          ├── 如有需要则生成静态页面
          ├── 准备 HTTP 请求处理器
          ├── 配置会话管理
          ├── 配置 Gzip 压缩
          └── 启动 HTTP 服务器
```

初始化成功完成后，应用将开始通过 `8884` 端口提供服务。

此外，Tutisella! 还提供了一个内置的健康检查地址，方便你检查服务器是否正在运行。

```text
http://localhost:8884/_tutisella/health
```

如果服务器正在运行，向该地址发送 `GET` 请求会返回以下响应。

```text
OK
```

该地址尤其适用于 Docker 健康检查和服务器监控系统。

[查看源代码 | Tutisella! 初始化算法](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/services/initialize.dart#L24-L256)

## 13. 启动配置示例

让我们把学到的一部分特性组合起来，为一个书库应用创建一个启动配置。

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

Future<void> main() async {
  await Tutisella().init(
    pages,

    // 常规配置
    systemLanguage: .trTR,
    isDebugMode: true,

    // SEO
    seo: const Seo(
      siteName: '我的书库',
      title: '我的书库',
      description: '我的个人藏书。',
      language: 'tr',
      locale: 'tr_TR',
    ),

    // Manifest
    manifestData: {
      'name': '我的书库',
      'short_name': '书库',
      'theme_color': '#171717',
    },

    // 请求管理
    maxConcurrentRequests: 100,
    maxQueuedRequests: 1000,
    requestQueueTimeout: const Duration(seconds: 5),

    // 压缩
    gzipEnabled: true,
    gzipLevel: 6,
    gzipMinSize: 1024,

    // HTTP 请求
    handle: (request) async {
      if (request.url.path == 'api/status' &&
          request.method == 'GET') {
        return Server.reply({
          'online': true,
        });
      }

      return null;
    },

    // 客户端日志
    onClientError: (error) {
      print('客户端错误: $error');
    },
    onClientLOG: (log) {
      print('客户端日志: $log');
    },
  );
}
```

并非在每个应用中都需要定义所有这些参数。Tutisella! 会为未使用的选项提供默认值。

在开发小型应用时，你可以先从 `pages`、`isDebugMode` 和 `systemLanguage` 参数入手，随着应用需求的增长再逐步使用其他配置选项。