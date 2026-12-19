# JSON 请求与错误处理

并非每次交互都需要重新加载页面或返回一个全新的 `Page`。要在后台提交表单、添加点赞、拉取搜索结果或进行登录，你可以直接从客户端向服务器发送 JSON 数据并接收响应。

Tutisella! 为此在浏览器端提供 `Client.send`，在服务器端提供 `Server.read` 和 `Server.reply`。

## 1. 从客户端发送请求（`Client.send`）

`Client.send` 用于从浏览器向你自己的服务器安全地发送 JSON `POST` 请求，并解析服务器返回的 JSON 对象。

```dart
.button(
  text: '保存',
  onClick: (details) async {
    final res = await Client.send('/api/profile', {
      'name': 'Ada',
      'role': '开发者',
    });
    if (res != null && res['ok'] == true) {
      showSuccessToast('个人资料已更新。');
    } else {
      showErrorToast('操作未能完成。');
    }
  },
)
```

### 参数

| 参数 | 类型 | 默认值 | 说明 |
|---|---|---|---|
| `path` | `String` | 必填 | 以 `/` 开头的同源服务器路径。 |
| `data` | `Map<String, dynamic>` | 必填 | 将作为 JSON 发送的数据映射。 |
| `timeout` | `Duration` | `20 秒` | 如果请求未在指定时间内完成，则会被取消（`408`）。 |
| `maxBytes` | `int` | `1048576` (1 MB) | 发送的 JSON 请求体的最大字节数。 |

> `Client.send` 不允许向外部地址（`https://...` 或 `//...`）发起请求，并且会自动在发送的请求中添加 `X-Tutisella-Request: 1` 请求头。

## 2. 在服务器端读取并响应请求

在服务器端的 `handle` 中，使用 `Server.read(request)` 读取传入的 JSON 请求体，并使用 `Server.reply(...)` 返回 JSON 响应。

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
        return Server.reply({'error': '名称不能为空。'}, statusCode: 400);
      }
      return Server.reply({'ok': true, 'savedName': name});
    }
    return null;
  },
);
```

### `Server.read` 会自动检查哪些内容？

调用 `Server.read` 时，它不仅会读取请求体，还会自行执行基础的安全性与格式检查：

- 要求请求方法为 `POST`（否则返回 `405`）。
- 验证 `X-Tutisella-Request: 1` 请求头和 `same-origin` 来源（不匹配则返回 `403`）。
- 要求 `Content-Type` 请求头为 `application/json`（否则返回 `415`）。
- 防止请求体大小超过 `maxBytes` 限制以及读取时间超过 `timeout` 限制（分别为 `413` 和 `408`）。
- 强制要求 JSON 请求体为一个 `Map<String, dynamic>` 对象（否则返回 `400`）。

如果违反其中任意一条规则，`Server.read` 会返回 `null`，并在退出 `handle` 时由 Tutisella! 自动发送带有相应 HTTP 状态码的 `{"error": "..."}` JSON 响应。

### `Server.read` 与 `Server.reply` 参数

| 方法 | 参数 | 默认值 | 说明 |
|---|---|---|---|
| `Server.read` | `maxBytes` | `1048576` (1 MB) | 可接受的最大 JSON 请求体大小。 |
| `Server.read` | `timeout` | `10 秒` | 流读取超时时间。 |
| `Server.read` | `allowedOrigin` | `null` | 如有需要，可指定自定义的来源地址验证。 |
| `Server.reply` | `data` | 必填 | 将写入响应体的 JSON 映射。 |
| `Server.reply` | `statusCode` | `200` | HTTP 状态码。 |

## 3. 使用返回值处理错误

服务函数可以在失败时返回 `null`。调用方检查结果，并通过 `Server.reply` 返回错误消息和 HTTP 状态码；`return` 会停止当前操作。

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
    return Server.reply({'error': '需要用户 ID。'}, statusCode: 400);
  }
  return Server.reply(user);
}
```

在 `init()` 中通过 `handle: handleUser` 注册该处理函数。请求 `/api/user` 时，如果 `id` 为空，则返回错误消息和状态码 `400`。对于其他路径，返回 `null` 会继续正常路由。这样即可显式处理应用错误，无需抛出异常。

## 4. `Client.send` 返回错误时会发生什么？

如果服务器返回非 `2xx` 的 HTTP 状态码或网络连接中断，`Client.send` 不会抛出异常，而是以 `[STATUS] 消息` 的格式向客户端控制台写入错误日志，并返回 `null`。这样你就可以通过 `if (res == null)` 检查向用户显示安全的提示信息。

## 5. 服务器端与客户端

`Client.send` 仅在浏览器中有意义；如果在服务器端调用，会输出警告并返回 `null`。而 `Server.read` 和 `Server.reply` 只能在服务器端 `handle` 内部使用。

如果一个 `X-Tutisella-Request: 1` 请求未被任何 `handle` 分支处理并返回了 `null`，服务器会自动返回状态码为 `404` 的 `{"error": "未找到操作。"}` JSON 响应。

## 总结

| 需求 | 用法 |
|---|---|
| 从浏览器向服务器发送 JSON | `await Client.send('/api/yol', {...})` |
| 在服务器端读取 JSON 请求体 | `await Server.read(request)` |
| 从服务器返回 JSON 响应 | `Server.reply({...}, statusCode: 200)` |
| 在处理流程中带 HTTP 错误退出 | `return Server.reply({'error': '需要用户 ID。'}, statusCode: 400);` |
