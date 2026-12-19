# 使用 Handle 捕获请求

当你访问一个网站时，浏览器会向对应的服务器发送一个 HTTP 请求。服务器会对该请求进行评估，并返回一个 HTTP 响应。

这个响应可以是一份 HTML 文档、JSON 数据、图片、文件，或直接是一段文本。

当你在 Tutisella! 中定义一个 `Page` 时，诸如评估传入请求和生成相应 HTML 文档之类的操作都会自动完成。

但在某些情况下，你可能希望在生成页面之前从数据库获取信息、检查用户权限，或直接返回一个 API 响应。

你可以通过 `handle` 函数来完成这些操作。

## 1. 什么是 Handle？

`handle` 是一个让你能够在应用层面处理发送到 Tutisella! 服务器的 HTTP 请求的函数。

在启动应用时，它作为参数传递给 `Tutisella().init()` 方法。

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

在这个示例中，我们将到达 `handle` 函数的每个请求路径都打印到服务器控制台中。

当你在浏览器中访问 `http://localhost:8884/about` 时，可以在控制台中看到类似下面的输出。

```text
about
main.js
```

请记住，当你访问一个网页时，浏览器可能会发送多个 HTTP 请求。JavaScript 文件、图片和其他资源可能会通过单独的 HTTP 请求获取。

### Handle 函数的定义

在 Tutisella! 源代码中，`handle` 的定义如下。

```dart
FutureOr<Response?> Function(Request request)? handle
```

从这个定义中，我们可以得出四个重要结论。

- `handle` 的使用是可选的。
- 它接收一个 `Request` 对象作为参数。
- 它可以同步或异步运行。
- 它可以返回一个 `Response` 对象或 `null`。

[查看源代码 | Tutisella! 服务器配置](https://github.com/Welverus/Tutisella/blob/main/lib/src/services/initialize.dart)

## 2. Request 和 Response

Tutisella! 使用 Dart 生态中的 [Shelf](https://pub.dev/packages/shelf) 包来管理 HTTP 请求和响应。

因此，你可以直接通过 Tutisella! 使用 `Request` 和 `Response` 类。

### Request

`Request` 表示从客户端发送到服务器的 HTTP 请求。

假设访问了以下地址。

```text
http://localhost:8884/books/42?lang=tr&view=detail
```

我们可以通过以下方式访问该请求的各类信息。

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

| 属性 | 示例值 |
|---|---|
| `request.method` | `GET` |
| `request.url.path` | `books/42` |
| `request.url.pathSegments` | `[books, 42]` |
| `request.url.queryParameters` | `{lang: tr, view: detail}` |
| `request.requestedUri` | `http://localhost:8884/books/42?lang=tr&view=detail` |
| `request.headers` | HTTP 请求头 |

这里有一个需要特别注意的细节。

`request.url.path` 的值不以 `/` 字符开头。而在 `Page` 类中使用的 `path` 值则以 `/` 字符开头。

```dart
// Request
request.url.path == 'books/42'

// Page
Page(path: '/books/42')
```

对于发往首页的请求，`request.url.path` 将是一个空 `String`。

[Dart Shelf | Request 文档](https://pub.dev/documentation/shelf/latest/shelf/Request-class.html)

### Response

`Response` 表示服务器将要发送给客户端的 HTTP 响应。

让我们创建一个简单的示例。

```dart
handle: (request) async {
  if (request.url.path == 'hello') {
    return Response.ok('你好，世界！');
  }

  return null;
},
```

现在当你访问 `http://localhost:8884/hello` 时，将会看到以下文本。

```text
你好，世界！
```

为了完成这个操作，我们并不需要定义任何 `Page`。

`Response` 类提供了对应不同 HTTP 状态码的多种构造方法。

| 用法 | HTTP 状态码 | 说明 |
|---|---|---|
| `Response.ok()` | `200` | 请求已成功处理。 |
| `Response.movedPermanently()` | `301` | 资源已永久移动。 |
| `Response.found()` | `302` | 客户端被重定向到另一个地址。 |
| `Response.badRequest()` | `400` | 无效请求。 |
| `Response.forbidden()` | `403` | 没有访问权限。 |
| `Response.notFound()` | `404` | 未找到资源。 |
| `Response.internalServerError()` | `500` | 服务器内部发生错误。 |

你也可以创建自定义的 HTTP 响应。

```dart
return Response(
  201,
  body: '记录已成功创建。',
  headers: {
    'Content-Type': 'text/plain; charset=utf-8',
  },
);
```

[Dart Shelf | Response 文档](https://pub.dev/documentation/shelf/latest/shelf/Response-class.html)

## 3. Return null 是什么意思？

为了理解 `handle` 函数的工作原理，我们需要明白 `return null` 语句的作用。

```dart
handle: (request) async {
  if (request.url.path == 'hello') {
    return Response.ok('你好！');
  }

  return null;
},
```

在这个示例中，我们自行响应发送到 `/hello` 地址的请求，而将其他请求的处理交给 Tutisella!。

| 返回值 | 行为 |
|---|---|
| `Response` | 将准备好的 HTTP 响应发送给客户端。 |
| `Server.getPage()` | 生成对应的页面并返回 HTTP 响应。 |
| `Server.reply()` | 返回 JSON 格式的 HTTP 响应。 |
| `null` | 对于常规 HTTP 请求，继续执行 Tutisella! 的默认处理流程。 |

例如，下面的用法可能会阻止应用正常运行。

```dart
handle: (request) async {
  if (request.url.path == 'hello') {
    return Response.ok('你好！');
  }

  return Response.notFound('未找到。');
},
```

因为我们向 `/hello` 以外的所有地址都返回了 `404` 响应。这也包括已注册的页面、`/main.js` 文件以及通过 `/assets/` 提供的资源。

对于你不做特殊处理的请求，通常应当使用 `return null`。

> 对于通过 `Client.send()` 发送且找不到对应处理逻辑的专用 Tutisella! 请求，服务器会自动生成状态码为 `404` 的 JSON 错误响应。

## 4. 检查 HTTP 方法

在评估 HTTP 请求时，除了请求地址之外，我们还可以检查请求是通过哪种方法发送的。

| HTTP 方法 | 常见用途 |
|---|---|
| `GET` | 读取资源 |
| `POST` | 发送数据或创建新资源 |
| `PUT` | 完整更新资源 |
| `PATCH` | 部分更新资源 |
| `DELETE` | 删除资源 |
| `HEAD` | 获取资源的响应头 |

可以在同一个地址上执行不同的操作。

```dart
handle: (request) async {
  if (request.url.path == 'api/books') {
    switch (request.method) {
      case 'GET':
        return Response.ok('已列出图书。');

      case 'POST':
        return Response.ok('已收到添加图书请求。');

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

在这个示例中，`/api/books` 地址仅接受 `GET` 和 `POST` 方法。

当使用不受支持的方法时，将返回 `405 Method Not Allowed` 响应。

## 5. 使用 Server.getPage 返回页面

假设我们想要创建一个图书详情页面。

当用户访问 `/books/42` 地址时，我们希望服务器找到对应的图书，并使用该图书的信息生成页面。

首先，在 `app.dart` 中定义我们的页面。

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/books/:id',
    builder: (data) {
      return [
        .h1(data['title'] as String),
        .p(data['author'] as String),
        .p('图书编号：${data['routeParams']['id']}'),
      ];
    },
  ),
];
```

现在，在启动应用的文件中创建一个示例数据源。

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

const books = {
  '42': {
    'title': '鹪鹩',
    'author': '雷沙特·努里·君泰金',
  },
  '43': {
    'title': '穿皮大衣的麦当娜',
    'author': '萨巴哈丁·阿里',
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
          return Response.notFound('未找到图书。');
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

现在当我们访问 `/books/42` 时，将会生成以下内容。

```text
鹪鹩
雷沙特·努里·君泰金
图书编号：42
```

### 后台发生了什么？

1. 浏览器向 `/books/42` 地址发送了一个 HTTP 请求。
2. `handle` 函数评估了请求的地址。
3. 通过 `pathSegments` 获取了 `42` 这个值。
4. 在数据源中找到了对应的图书。
5. 将图书信息传递给 `Server.getPage()` 方法。
6. Tutisella! 找到了 `/books/:id` 页面。
7. 执行了页面的 `builder` 函数。
8. 将生成的 HTML 文档发送给了浏览器。

通过这些步骤，`builder` 函数接收到的 `data` 对象具有以下结构。

```json
{
  "title": "鹪鹩",
  "author": "雷沙特·努里·君泰金",
  "routeParams": {
    "id": "42"
  }
}
```

`title` 和 `author` 的值由我们传递。而 `routeParams` 字段则由 Tutisella! 根据动态页面路径自动生成。

在实际应用中，你可以用数据库、文件系统或外部服务来替代示例中的 `books` 变量。

[查看源代码 | Server.getPage](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/server.dart)

[查看源代码 | 页面的生成](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart)

## 6. 返回页面与执行重定向

使用 `Server.getPage()` 时，有一条重要规则需要注意。

Tutisella! 强制要求传入请求的地址与要生成的页面地址相匹配。

例如，对于发往 `/books/42` 的请求，以下用法是正确的。

```dart
return Server.getPage(
  '/books/42',
  data: book,
);
```

但以下用法会导致地址不匹配。

```dart
return Server.getPage('/books/:id');
```

```dart
return Server.getPage('/404');
```

在这种情况下，Tutisella! 会返回状态码为 `400` 的响应。

在处理动态地址时，你可以使用当前的请求路径。

```dart
return Server.getPage(
  '/${request.url.path}',
  data: book,
);
```

如果你确实希望将用户重定向到另一个地址，可以使用 HTTP 重定向。

```dart
handle: (request) async {
  if (request.url.path == 'old-profile') {
    return Response.found('/profile');
  }

  return null;
},
```

浏览器收到 `302` 响应后，会向 `/profile` 地址发送一个新的请求。

[查看源代码 | 页面地址验证](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/services/initialize.dart#L164-L183)

## 7. 读取 Query 参数

Query 参数是在 URL 中 `?` 字符之后传递的附加信息。

```text
/search?q=dart&page=2&limit=10
```

你可以通过 `request.url.queryParameters` 访问这些参数。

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

随后我们可以在对应的页面中使用这些数据。

```dart
Page(
  path: '/search',
  builder: (data) => [
    .h1('搜索结果'),
    .p('搜索关键词：${data['query']}'),
    .p('页码：${data['page']}'),
    .p('结果数量上限：${data['limit']}'),
  ],
)
```

Query 参数获取到的类型是 `String`。在处理数值时，应当进行类型转换，并额外验证其是否处于可接受的取值范围内。

## 8. 使用 Server.reply 生成 JSON 响应

你可以在 Tutisella! 中创建自己的 API 服务。

`Server.reply()` 方法会将传入的 `Map<String, dynamic>` 对象转换为 JSON 格式，并附带合适的 HTTP 头一起发送给客户端。

```dart
handle: (request) async {
  if (request.url.path == 'api/status' &&
      request.method == 'GET') {
    return Server.reply({
      'success': true,
      'message': '服务器运行中。',
      'version': '1.0.0',
    });
  }

  return null;
},
```

访问 `/api/status` 时，我们会收到以下 JSON 响应。

```json
{
  "success": true,
  "message": "服务器运行中。",
  "version": "1.0.0"
}
```

你也可以自行指定 HTTP 状态码。

```dart
return Server.reply(
  {
    'success': false,
    'error': '未找到图书。',
  },
  statusCode: 404,
);
```

`Server.reply()` 默认使用 `200` 状态码，并生成以下 HTTP 头。

```http
Content-Type: application/json; charset=utf-8
Cache-Control: no-store
X-Content-Type-Options: nosniff
```

## 9. 使用 Server.read 从客户端接收数据

为了在客户端与服务器之间实现基于 JSON 的数据交换，Tutisella! 提供了三个相互配合的方法。

| 方法 | 运行环境 | 职责 |
|---|---|---|
| `Client.send()` | 客户端 | 向服务器发送数据。 |
| `Server.read()` | 服务器 | 验证传入请求并读取 JSON 数据。 |
| `Server.reply()` | 服务器 | 向客户端发送 JSON 响应。 |

让我们使用前面图书示例中创建的 `books` 数据源，准备一个图书查询服务。

### 服务器端

```dart
handle: (request) async {
  if (request.url.path == 'api/books/find') {
    final body = await Server.read(request);

    if (body == null) return null;

    final id = body['id'];

    if (id is! String || id.isEmpty) {
      return Server.reply(
        {'error': '无效的图书编号。'},
        statusCode: 400,
      );
    }

    final book = books[id];

    if (book == null) {
      return Server.reply(
        {'error': '未找到图书。'},
        statusCode: 404,
      );
    }

    return Server.reply(book);
  }

  return null;
},
```

### 客户端

```dart
Block.button(
  text: '获取图书',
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

点击按钮时，客户端会向服务器发送一个 `POST` 请求。服务器验证请求、找到对应的图书，并以 JSON 格式返回结果。

```json
{
  "title": "鹪鹩",
  "author": "雷沙特·努里·君泰金"
}
```

在此过程中无需重新加载页面。

当请求失败或服务器返回非成功的 HTTP 状态码时，`Client.send()` 会记录错误并返回 `null`。

### Server.read 会执行哪些检查？

`Server.read()` 在读取传入数据之前会执行多项验证。

| 检查项 | 默认行为 |
|---|---|
| HTTP 方法 | 仅接受 `POST`。 |
| 内容类型 | 必须为 `application/json`。 |
| Tutisella! 请求头 | 检查是否存在 `X-Tutisella-Request: 1`。 |
| 请求来源 | 执行来源与同源检查。 |
| 最大数据大小 | 1 MiB |
| 超时时间 | 10 秒 |
| 数据结构 | 必须为 JSON 对象。 |

你可以根据需要调整部分参数。

```dart
final body = await Server.read(
  request,
  maxBytes: 524288,
  timeout: const Duration(seconds: 5),
);
```

当验证失败时，`Server.read()` 的结果为 `null`。Tutisella! 会自动准备相应的 HTTP 错误响应。

因此，在执行读取操作后，你应当进行如下检查。

```dart
if (body == null) return null;
```

这些检查不能替代用户身份验证或权限校验操作。

[查看源代码 | Server.read 和 Server.reply](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/server.dart)

[查看源代码 | Client.send](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/client_web.dart)

## 10. Handle 在后台是如何工作的？

我们可以将 Tutisella! 服务器的总体请求处理顺序简化为如下流程。

```text
HTTP 请求
    │
    ├── 健康检查
    │
    ├── 请求队列
    │
    ├── 会话管理
    │
    ├── Tutisella! 内置服务
    │
    ├── Server.dispatch()
    │       │
    │       └── handle(request)
    │               │
    │               ├── Response -> 发送响应
    │               │
    │               └── null -> 默认处理流程
    │
    ├── 发布配置文件
    │
    ├── /assets/
    │
    ├── /main.js
    │
    └── 页面匹配与 HTML 生成
```

Tutisella! 的内置服务（例如文件上传、客户端日志和开发版本检查）可能会在 `handle` 函数之前进行评估。

而应用层面的请求处理则由 `Server.dispatch()` 方法管理。

该方法利用 Dart 的 [Zone](https://api.dart.dev/dart-async/Zone-class.html) 机制，为每个请求创建一个专属的运行上下文。

这样一来，像 `Server.getPage()` 和 `Server.read()` 这样的静态方法就能访问当前正在处理的请求信息。

此外，当 `handle` 内部出现未捕获的异常时，`Server.dispatch()` 会记录该错误并尝试生成合适的 HTTP 错误响应。

[查看源代码 | Server.dispatch 算法](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/network/server.dart#L124-L156)

## 11. 组织服务器代码

随着应用不断扩大，把所有操作都直接定义在 `init()` 内部会降低代码的可读性。

你可以将 `handle` 函数迁移到单独的文件中。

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

这样你就可以在不同的文件中分别管理服务器端操作与用户界面。

## 12. 安全性注意事项

`handle` 函数运行在服务器端。因此，数据库连接、私有 API 密钥、身份验证和权限校验操作都可以在此处或仅限服务器端使用的文件中完成。

但请务必记住，发送给客户端的所有数据都可以被用户查看。

例如，以下用法是不安全的。

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': 'JeaFriday',
    'password': 'secret-password',
    'apiKey': 'secret-api-key',
  },
);
```

Tutisella! 会将传递给页面的数据转换为 JSON 格式，使用 Base64 编码，并添加到生成的 HTML 文档中。

Base64 并不是一种加密方式。即使是不在界面中展示的数据，用户也依然可以读取。

你应当只发送客户端真正需要的信息。

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': 'JeaFriday',
  },
);
```

此外，还应注意遵循以下规则。

- 在服务器端验证来自客户端的所有数据。
- 检查用户是否拥有执行相应操作的权限。
- 不要通过 `Server.reply()` 或 `Server.getPage()` 发送敏感信息。
- 不要从 `app.dart` 中导入仅限服务器端的文件。
- 不要直接向用户展示数据库错误或内部错误详情。

Tutisella! 还内置了一套机制，用于在构建期间检查服务器端与客户端的依赖关系。

[查看源代码 | 依赖检查](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/dependency_check.dart)

## 总结

`handle` 使你能够以编程方式管理 Tutisella! 应用的 HTTP 请求。

| 需求 | 可用方式 |
|---|---|
| 获取请求地址 | `request.url.path` |
| 获取路径分段 | `request.url.pathSegments` |
| 读取 Query 参数 | `request.url.queryParameters` |
| 获取 HTTP 方法 | `request.method` |
| 返回文本响应 | `Response.ok()` |
| 生成页面 | `Server.getPage()` |
| 读取 JSON 数据 | `Server.read()` |
| 返回 JSON 响应 | `Server.reply()` |
| 重定向到其他地址 | `Response.found()` |
| 继续默认处理流程 | `return null` |

借助这一结构，你可以在同一个 Tutisella! 应用中生成动态网页、执行数据库操作并开发自己的 HTTP API 服务。
