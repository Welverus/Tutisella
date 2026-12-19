# 会话与存储

保存在变量中的数据在页面完全刷新后会丢失。为了保持用户登录状态、保存购物车或记住主题偏好，你需要持久化存储。

Tutisella! 为此提供了两套独立的系统。

| 系统 | 运行位置 | 用途 |
|---|---|---|
| `Session` | 服务器 | 登录信息、会话密钥及用户专属的安全数据。 |
| `TutisellaDB` | 客户端（浏览器） | 偏好设置、缓存、草稿及需要保留在浏览器中的数据。 |

## 1. 服务器端 Session

`Session` 通过 HTTP Cookie（`Cookie`）工作。数据采用 `HttpOnly` 和 `SameSite=Lax` 保护进行存储，也就是说浏览器中的 JavaScript 代码无法访问这些值。

### 基本操作

```dart
Session.setSession('user', 'ali', duration: Duration(days: 7));
final user = Session.getSession('user');
Session.removeSession('user');
```

| 方法 | 返回值 | 说明 |
|---|---|---|
| `Session.isAvailable` | `bool` | 当前是否处于有效的服务器请求中？ |
| `Session.getSession(key)` | `String?` | 读取会话值。若不存在则返回 `null`。 |
| `Session.setSession(key, value, {duration})` | `bool` | 写入会话值。若成功则返回 `true`。 |
| `Session.removeSession(key)` | `bool` | 删除会话值。若成功则返回 `true`。 |

如果未提供 `duration`，会话将一直有效，直到用户关闭浏览器。若提供，则至少必须为 1 秒。

### 重要安全规则

`Session` 会执行严格规则以防止误用。

- **写入和删除仅在 `POST`、`PUT`、`PATCH`、`DELETE` 请求中生效。** 如果在页面加载等 `GET` 请求中调用 `setSession` 或 `removeSession`，操作将被拒绝并返回 `false`。
- **读取（`getSession`）在所有请求中均可使用。** 你可以在页面请求期间的 `handle` 中调用 `getSession`，并通过 `Server.getPage(..., data: ...)` 将结果传递给页面。
- **执行同源检查。** 不允许来自其他网站的请求修改会话。
- **键名规则：** 键名只能包含字母、数字、`_` 和 `-`，且长度必须在 1 到 100 个字符之间。
- **大小限制：** 生成的 Cookie 最大只能为 4096 字节。请将大型数据保存在服务器数据库中，而不是 Cookie 中，Cookie 中只保存一个会话密钥即可。
- **生产环境：** 当 `isDebugMode: false` 时，Cookie 会带有 `Secure` 和 `__Host-tutisella-` 前缀发送（在 HTTPS 连接中有效）。在开发模式（`isDebugMode: true`）下，为了能在本地 `http://localhost` 上运行，会取消 `Secure` 强制要求。

### 示例：登录流程

在服务器 `handle` 中进行登录、读取和退出登录的示例：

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

检查 `setSession` 和 `removeSession` 的返回值。操作被拒绝时返回 `403` 和 `ok: false`；仅当操作返回 `true` 时才发送成功响应。

在客户端，则通过登录按钮使用 `Client.send` 向服务器发送 `POST` 请求。

```dart
.button(
  text: '登录',
  onClick: (details) async {
    final result = await Client.send('/api/login', {
      'user': 'ali',
      'pass': '1234',
    });
    if (result != null && result['ok'] == true) {
      await Navigator.goPage('/profile');
    } else {
      showErrorToast('登录失败。');
    }
  },
)
```

> 使用了 `Session` 的响应，其缓存头会自动设为 `private, no-store`。这样可以防止将某个用户的私有页面从缓存中提供给其他人。

> 请始终在服务器上进行安全验证。Cookie 值仅在配合你的身份验证机制时才具有意义。

## 2. 浏览器端 TutisellaDB

`TutisellaDB` 是基于浏览器内置 `IndexedDB` 数据库运行的持久化存储工具。即使刷新页面或关闭再打开浏览器，数据仍会保留在用户的设备上。

### 初始化与容器（box）机制

数据按两层组织：`box`（容器）和 `tag`（标签）。

```dart
final db = TutisellaDB('my_app');
```

如果未提供数据库名称，默认使用 `'default'`。由于所有操作都是异步的，因此需要使用 `await` 等待完成。

### 写入和读取数据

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

作为 `value`，你可以存储所有可转换为 JSON 的基本类型（`String`、`int`、`double`、`bool`、`List`、`Map`）。如果使用相同的 `box` 和 `tag` 再次调用 `add`，则会覆盖旧值。

### 所有方法

| 方法 | 返回值 | 说明 |
|---|---|---|
| `add(box:, tag:, value:)` | `Future<void>` | 添加或更新记录。 |
| `get(box:, tag:)` | `Future<dynamic>` | 读取单条记录。若不存在则返回 `null`。 |
| `getBox(box:)` | `Future<Map<String, dynamic>>` | 返回容器中的所有标签及其对应的值。 |
| `contains(box:, tag:)` | `Future<bool>` | 检查容器中是否存在指定标签。 |
| `existsBox(box:)` | `Future<bool>` | 检查容器中是否至少存在一条记录。 |
| `remove(box:, tag:)` | `Future<void>` | 从容器中删除单条记录。 |
| `removeBox(box:)` | `Future<void>` | 删除整个容器。 |
| `clear()` | `Future<void>` | 清空数据库中的所有数据。 |

### 示例：记住主题偏好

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
        .p('当前外观: $activeMode'),
        .button(
          text: '切换外观',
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

## 3. 服务器与客户端区分

这两套系统运行在互为相反的环境中。

| 调用 | 在服务器上 | 在客户端上 |
|---|---|---|
| 读取 `Session` | 从 Cookie 中读取。 | 返回 `null`。 |
| 写入或删除 `Session` | 在 `POST/PUT/PATCH/DELETE` 请求中写入。 | 记录警告日志，返回 `false`。 |
| `TutisellaDB` 方法 | 记录警告日志，返回空值。 | 在浏览器 `IndexedDB` 上运行。 |

因此，请将 `Session` 调用放在 `handle`（或服务器端专用代码）中，并将 `TutisellaDB` 调用放在事件函数或 `pageStarted` 中。

## 4. 常见错误

**我在 `handle` 中调用了 `Session.setSession`，但没有写入浏览器。**
你可能尝试在页面导航之类的 `GET` 请求中进行写入。写入和删除仅允许在 `POST`、`PUT`、`PATCH` 或 `DELETE` 请求中执行。请从浏览器通过 `Client.send(...)` 发送 `POST` 请求并在服务器上写入。

**在浏览器中 `Session.getSession` 始终返回 `null`。**
`Session` Cookie 被标记为 `HttpOnly`，对浏览器代码不可见。请在服务器上读取该值，并通过页面数据（`data`）或 `Server.reply` 发送给客户端。

**我使用 `TutisellaDB` 保存了一个值，但页面打开时没有显示。**
`builder` 首次在服务器上运行时无法访问浏览器数据库。请在 `pageStarted` 中读取已保存的数据，然后调用 `setState()` 更新界面。

**我向 `TutisellaDB` 传入了自定义 Dart 类，结果报错了。**
值以 JSON 格式存储。请在保存自定义类之前，先将其转换为 `Map<String, dynamic>` 格式。

**我传入了 `duration: Duration.zero`，但会话没有被删除。**
`setSession` 中的持续时间至少必须为 1 秒。要删除会话，请使用 `Session.removeSession('key')`。

## 总结

| 需求 | 使用方法 |
|---|---|
| 在服务器上读取会话 | `Session.getSession(key)` |
| 在服务器上通过 `POST` 请求写入会话 | `Session.setSession(key, value, duration: ...)` |
| 在服务器上关闭会话 | `Session.removeSession(key)` |
| 在浏览器中保存持久化数据 | `TutisellaDB` 中的 `add` 和 `get` |
| 获取或删除容器中的所有数据 | `getBox`、`removeBox`、`clear` |
