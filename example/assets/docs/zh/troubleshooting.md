# 常见错误

开发过程中遇到的许多错误，都源于 Tutisella! 的服务端与客户端分离架构及其响应式运行机制。在本页面中，你可以按主题查找最常见的错误消息及其解决方案。

## 1. 编译与安全错误

### `你必须在 app.dart 中定义你的页面。`

编译器会在你的入口文件（例如 `bin/example.dart`）同级目录中查找 `app.dart` 文件及其中的 `pages()` 函数。请将 `app.dart` 放在与入口文件相同的文件夹中，并导出 `List<Page> pages()` 函数。

### `[SECURITY] 冲突文件` 与 `安全检查失败`

这表示同一个文件同时被服务端（`main`）和客户端（`app.dart`）导入。为了防止敏感的服务端信息泄漏到浏览器，Tutisella! 会停止编译。

- 如果该文件仅在服务端使用，请移除 `app.dart` 或页面中的导入。
- 如果该文件是两端都会使用的数据模型或辅助工具，请将其添加到 `sharedFiles` 列表中。

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'app/shared/models.dart',
  ],
);
```

路径相对于入口文件所在目录解析。如果入口文件为 `bin/my_app.dart`，则应使用 `app/shared/models.dart` 指向 `bin/app/shared/models.dart`。

### 客户端出现 `dart:io` 或 `shelf` 错误

`app.dart` 和页面文件会被编译为 JavaScript，因此这些文件中不能使用 `dart:io`、`shelf`、`File` 或 `FileUpload`。请将服务端操作移至 `handle` 中，并通过浏览器端的 `Client.send(...)` 进行调用。

## 2. 状态与界面错误

### 计数器不递增或变量未更新

你可能将状态变量定义在了 `builder` 函数内部。每次调用 `setState()` 时，`builder` 都会重新执行，导致变量被重置。请将变量移到 `builder` 外部。

### 变量已更改但界面未更新

你可能忘记在更改后调用 `setState()`。仅更新变量本身并不会刷新界面。

### `State('id')` 没有任何效果

- 你可能没有为块传递 `id` 参数。
- 你提供的 `id` 可能拼写错误，或者该块当前不在页面上。请使用 `State('id').exists()` 进行检查。

### 调用了 `setState()`，但通过 `State` 修改的文本没有恢复原状

通过 `State` 所做的更改具有持久性，并且会覆盖 `builder` 的输出。如需将块恢复为初始状态，请调用 `State('id').reset()`。

### 页面卡死或浏览器无响应

你可能直接在 `builder` 内部调用了 `setState()`。这会触发无限重绘循环。`setState()` 仅应在按钮点击、输入事件或 `pageStarted` 中的异步操作完成后调用。

### 提交表单时整个页面重新加载

你可能忘记在 `.form` 的 `onSubmit` 处理程序第一行添加 `details.preventDefault()`。

## 3. 服务端、请求与导航错误

### `getPage 只能在 handle 内部使用。`

`Server.getPage(...)` 只能在 `Tutisella().init(..., handle: (request) { ... })` 内部调用。

### `请求路径与页面地址不匹配。`（`400`）

当你在 `handle` 中调用 `Server.getPage('/baska-yol')` 时，该路径必须与传入请求的地址一致。如需跳转到其他地址，请在浏览器端使用 `Navigator.goPage('/baska-yol')`，或使用 HTTP 重定向（`Response.found(...)`）。

### `[NAVIGATOR] Navigator 只能在浏览器中使用。`

你可能在服务端代码或 `builder` 执行期间调用了 `Navigator.goPage`、`Navigator.backPage` 等方法。请仅在点击事件或 `pageStarted` 中使用它们。

### `页面与 JavaScript 版本不匹配。`

这表示浏览器中保留的旧 HTML 页面与新编译的 `main.js` 发生了冲突。请在浏览器中强制刷新页面（`Ctrl + Shift + R`）。

## 4. 会话与存储错误

### `Session.setSession` 未向浏览器写入数据

出于安全考虑，`Session.setSession` 和 `Session.removeSession` 仅在 `POST`、`PUT`、`PATCH` 和 `DELETE` 请求中有效。使用 `GET` 打开页面时不会写入会话。请从客户端通过 `Client.send(...)` 发送 `POST` 请求，并在 `handle` 中执行写入操作。

### `Session.getSession` 在浏览器中始终返回 `null`

`Session` Cookie 已被标记为 `HttpOnly`，浏览器中的代码无法读取该 Cookie。请在服务端的 `handle` 中读取该值，并通过 `Server.getPage(..., data: ...)` 传递给页面。

### `TutisellaDB` 在服务端返回空值并发出警告

`TutisellaDB` 使用浏览器的 `IndexedDB` 数据库，无法在服务端运行。请在 `pageStarted` 中读取数据，并通过 `setState()` 反映到界面上。

## 5. 文件上传与资源

### 访问已上传的文件时收到 `403`

`UploadApproval()` 默认使用 `FileAccess.conditional`。如果文件应公开访问，请传入 `UploadApproval(access: .public)`；如果需要条件访问控制，请在 `FileUpload` 中添加 `onAccess` 函数。

### `pickFile()` 或 `showFilePicker()` 返回 `null`

- 用户可能取消了文件选择窗口。
- 文件扩展名不在 `allowedExtensions` 中，或位于 `FileRules.defaultBlocked` 中。
- 文件大小超过了 `maxFileSize` 限制。
- 服务端未定义 `FileUpload`，或被 `onAuthorize` / `onApprove` 拒绝。

### `上传目录与公开文件目录冲突。`

你可能将 `assets` 或 `assets` 内的某个文件夹传给了 `FileUpload.directory`。请改用独立的文件夹名称，例如 `.uploads`。

### 找不到 `Assets.read` 或图片文件

项目中的静态文件必须存放在项目根目录的 `assets/` 文件夹中。在页面中使用时，请使用不含 `assets/` 前缀的格式（如 `Assets.get('images/logo.png')`），或直接提供 `/assets/...` 路径。

## 6. SEO、静态导出与发布

### `/sitemap.xml` 返回 `404`

当前开启了 `isDebugMode: true`，或者未在全局 `Seo` 中定义有效的 `siteUrl`（`https://...`）。

### `robots.txt` 中始终显示 `Disallow: /`

当 `isDebugMode: true` 时，系统会自动禁止搜索引擎抓取。在生产环境中请设置 `isDebugMode: false`。

### 未生成 `build/static`

必须设置 `isDebugMode: false`，并在需要导出的页面上定义 `exportStatic: true`。动态路由（`/docs/:id`）无法进行静态导出。

### 无法从网络或其他设备访问服务器

当 `isDebugMode: true` 时，服务器仅在 `127.0.0.1` 上监听。如需允许外部访问，请使用 `isDebugMode: false`。

## 总结

| 现象 | 首要排查点 |
|---|---|
| 编译停止（`SECURITY`） | 服务端文件泄漏到客户端与 `sharedFiles` |
| 界面不更新 | `builder` 外部的变量与 `setState()` |
| `Session` 未写入 | `POST` 请求与 `Client.send()` |
| 文件返回 `403` | `FileAccess.public` 或 `onAccess` |
| Sitemap 与发布问题 | `isDebugMode: false` 与 `Seo.siteUrl` |
