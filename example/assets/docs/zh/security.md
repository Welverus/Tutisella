# 安全与隔离

在同一个项目中同时用 Dart 编写服务器端和客户端代码时，最大的风险就是服务器端的私密密钥、数据库驱动或管理员逻辑混入客户端的 JavaScript 文件中。

Tutisella! 不会让这种泄露存在任何侥幸。在应用启动之前，它会对整个依赖树进行静态分析，一旦发现危险的交叉引用就会取消编译。

## 1. 依赖检查如何工作？

运行 `Tutisella().init(...)` 时，编译器会构建两棵独立的依赖树：

1. **服务器树：** 从主入口文件（`main`）开始，扫描除 `app.dart` 之外的所有服务器端导入。
2. **客户端树：** 扫描将要编译给浏览器使用的 `app.dart` 文件及其所有导入所可达的文件。

如果这两棵树之间存在文件交叉，或者客户端使用了被禁止的 Dart 库，控制台就会出现 `[SECURITY]` 错误，并且服务器不会启动。

### 客户端主要禁止的库

无法在浏览器环境中运行或会越过安全边界的 SDK 库都会被拦截：

- `dart:io`（文件系统、套接字、环境变量）
- `dart:isolate` 和 `dart:ffi`
- `shelf`、`shelf_static` 以及仅用于服务器端的数据库驱动

```text
SERVER: bin/my_app.dart -> bin/server/db.dart
CLIENT: bin/app.dart -> bin/server/db.dart
[SECURITY] 冲突文件: .../bin/server/db.dart
[SECURITY] 安全检查失败。编译已取消。
```

## 2. 冲突文件与 `sharedFiles`

在某些情况下，服务器端和客户端可能需要使用同一份纯数据文件（例如支持的语言代码列表或常量 `enum` 文件）。

如果这样的文件在两侧都被导入，安全检查默认会拒绝它。要声明该文件确实是安全的共享资源，可以使用 `sharedFiles` 参数。

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'constants/langs.dart',
  ],
);
```

填入 `sharedFiles` 的文件路径会相对于入口文件进行解析。

> 仅向 `sharedFiles` 列表中添加纯常量、模型或辅助类。切勿将包含 `dart:io` 或持有敏感信息的任何文件放入该列表。

此外，在编译期间还会通过 `verifyUnchanged` 步骤再次验证被分析的文件在磁盘上未被修改；如果在编译过程中文件路径或内容发生变动，操作将被取消。

## 3. 文件系统与路径安全

### `Assets.readFile` 保护

`Assets.readFile` 和 `Assets.readJson` 只能读取项目根目录下 `assets/` 文件夹中的文件。

- 包含 `..`、`.`、`\` 或 `:` 字符的路径会被立即拒绝。
- 在服务器端解析符号链接后，还会再次验证真实文件路径是否仍然位于 `assets/` 目录内部。

### `FileUpload` 保护

接收用户上传的文件时，危险的可执行文件默认会被拦截（`apk`、`exe`、`sh`、`bat`、`dll`、`jar` 及类似扩展名）。

此外，上传文件夹不允许与 `assets/`、`bin/` 或 `build/` 等公开或敏感目录冲突；如果存在冲突，服务器将无法启动。

## 4. 网络、会话与注入防护

Tutisella! 内置了针对常见 Web 攻击的默认防护措施：

| 层级 | 应用的防护 |
|---|---|
| `Session` | `HttpOnly`、`SameSite=Lax`、生产环境中的 `Secure` 以及 `__Host-tutisella-` 前缀。 |
| `Client.send` 与 `Server.read` | `same-origin` 强制校验、`X-Tutisella-Request: 1` 验证、大小与超时限制。 |
| HTML 与 `Import` | 专用 HTML 转义（`HtmlEscape`）以及 CSS 文本安全编码。 |
| 日志速率限制 | `/_tutisella/log` 端点会限制每个浏览器每秒的日志数量。 |

## 5. 常见错误

**我遇到了 `[SECURITY] 客户端禁止的库: dart:io` 错误。**
`app.dart` 或其导入的某个页面/组件模板文件直接或间接地使用了 `dart:io`。请沿着控制台打印的导入链排查，并将服务器端代码移至 `server/` 文件夹。

**我收到了 `[SECURITY] 冲突文件` 错误，但文件里并没有服务器端代码。**
如果存在两侧都会使用的常量文件，请将其添加到 `Tutisella().init(..., sharedFiles: ['dosya_yolu.dart'])` 列表中。

**如果我把私密 API 密钥写在 `app.dart` 的 `if (!Page.info.isBrowser)` 里面，它会被隐藏吗？**
不会。`app.dart` 中的所有代码都会被编译进 `main.js`，任何打开浏览器的人都可以读取它。请仅将私密密钥保存在 `my_app.dart` 和 `server/` 文件夹中。

**我把上传文件夹设为 `assets/uploads`，但服务器没有启动。**
`assets/` 是一个直接对外公开的静态文件夹。为了保护用户上传的文件，请在项目根目录下指定一个像 `uploads` 这样的独立文件夹。

## 总结

| 需求 | 解决方案 |
|---|---|
| 分离服务器端与客户端代码 | 将服务器端代码放在 `server/` 中，界面放在 `app/` 中 |
| 安全地共享公共常量 | `Tutisella().init(..., sharedFiles: ['...'])` |
| 保护私密密钥 | 仅在 `handle` 或服务器端服务中使用 |
| 确保上传安全 | 使用 `FileUpload` 指定独立的上传目录与扩展名规则 |
| 保护 JSON 端点 | 使用 `Client.send` 和 `Server.read` |
