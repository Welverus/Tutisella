# 调试

查看浏览器中运行的代码会产生什么结果、在出错时立即收到通知，以及在修改代码后无需手动刷新页面，这些都直接影响开发效率。

Tutisella! 会将浏览器中的错误和 `print()` 输出直接转发到服务器终端；在开发模式下还会监听文件变化并自动刷新页面。

| 工具 | 作用 |
|---|---|
| `isDebugMode: true` | 监听文件变化、自动重新编译并刷新浏览器。 |
| `onClientLOG` | 在服务器端捕获来自浏览器的 `print()` 日志。 |
| `onClientError` | 在服务器端捕获浏览器中未捕获的错误。 |
| `systemLanguage` | 设置框架日志的语言（`trTR` 或 `enEN`）。 |

## 1. 开发模式（isDebugMode）

在本地开发时，你可以在 `Tutisella().init()` 中传入 `isDebugMode: true`。

```dart
import 'package:tutisella/tutisella.dart';
import 'app.dart';

void main(List<String> arguments) {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
  );
}
```

开启 `isDebugMode: true` 后，将启用以下功能：

- **文件监听：** Tutisella! 每隔 500 毫秒检查一次项目中的 `.dart` 文件。检测到更改时，会重新编译客户端代码。
- **实时刷新：** 编译成功后版本号会递增。已打开的浏览器标签页会通过 `/_tutisella/version` 检测到该变化，并自动刷新页面。
- **错误保护：** 如果发生普通的编译错误，终端会显示红色错误提示，但先前可正常运行的 `main.js` 会保留。如果依赖检查失败，出于安全考虑将停止提供 JavaScript（`503`）。
- **搜索引擎保护：** 页面会添加 `noindex`，且 `robots.txt` 会禁止所有抓取。

> 部署上线时请记得将 `isDebugMode: false` 设置好。此外，如果存在环境变量 `TUTISELLA_CONTAINER=1`，`isDebugMode` 会自动变为 `false`。

## 2. 客户端日志与 print()

你在浏览器端（事件函数、`pageStarted` 等）编写的每一次 `print(...)` 调用以及框架内部警告，都会由浏览器通过 `navigator.sendBeacon('/_tutisella/log', ...)` 自动发送到服务器。

```dart
.button(
  text: '测试',
  onClick: (details) {
    print('按钮已被点击。');
  },
)
```

该行代码执行时，会同时在浏览器开发者控制台和服务器终端中以 `[CLIENT]` 标签显示。

### 日志前缀

客户端发送的日志会根据前缀在终端中以不同颜色显示：

| 前缀 | 服务器终端中的显示效果 |
|---|---|
| `[ERROR] ` | 红色错误（`[CLIENT]`） |
| `[WARNING] ` | 黄色警告（`[CLIENT]`） |
| `[INFO] ` | 蓝色/青色信息（`[CLIENT]`） |
| `[SUCCESS] ` | 绿色成功（`[CLIENT]`） |
| 无前缀纯文本 | 蓝色客户端日志（`[CLIENT]`） |

### 日志限制

为了防止日志接口过载，服务器实施了三项限制：

- 单条日志最大为 `8192` 字节。超出则返回 `413`。
- 每秒最多接收 `100` 条日志。超出限制则返回 `429`。
- 仅接受来自同源（`same-origin`）的 `POST` 请求。

### 静态页面中的情况

如果页面通过 `exportStatic: true` 静态生成，其背后没有 Tutisella! 服务器。因此浏览器不会发送 `sendBeacon` 请求，仅会将以 `[ERROR] ` 开头的错误输出到浏览器自身的错误控制台（`console.error`）。

## 3. onClientLOG 与 onClientError

你可能不仅想将来自浏览器的日志和错误打印到终端，还希望保存到文件、发送通知或写入数据库。为此，可以使用 `onClientLOG` 和 `onClientError` 回调。

```dart
import 'dart:io';
import 'package:tutisella/tutisella.dart';
import 'app.dart';

void main(List<String> arguments) {
  Tutisella().init(
    pages,
    isDebugMode: true,
    onClientLOG: (log) {
      File('client.log').writeAsStringSync(
        '${DateTime.now()} $log\n',
        mode: FileMode.append,
      );
    },
    onClientError: (error) {
      File('client_errors.log').writeAsStringSync(
        '${DateTime.now()} 错误: $error\n',
        mode: FileMode.append,
      );
    },
  );
}
```

### 未捕获的错误

客户端代码运行在 `runZonedGuarded` 中。也就是说，如果在按钮点击或异步操作中抛出未捕获的错误，应用不会静默失败；错误会以 `[ERROR] ...` 前缀发送到服务器，并触发 `onClientError`。

传入 `onClientError` 的文本中，开头的 `[ERROR] ` 部分会被自动清除。

## 4. 框架输出语言（PrintLang）

Tutisella! 的终端输出和错误消息支持土耳其语或英语。默认语言为 `PrintLang.enEN`。如需土耳其语输出，请传入 `systemLanguage: .trTR`。

```dart
Tutisella().init(
  pages,
  systemLanguage: .trTR,
);
```

## 5. 逐步排查错误

1. **浏览器页面空白或显示旧内容：** 检查服务器终端是否有红色编译错误。编译失败时，`DebugCompiler` 不会生成新的输出。
2. **页面修改未生效：** 检查是否开启了 `isDebugMode: true`。此外，请确保你编辑的文件确实被 `app.dart` 使用。
3. **版本不匹配错误：** 如果在浏览器控制台中看到版本不匹配提示（如 `Sayfa ve JavaScript sürümleri uyuşmuyor`），请硬刷新页面（`Ctrl + Shift + R`）。HTML 与缓存中的 `main.js` 可能属于不同次编译。
4. **点击按钮没有任何反应：** 查看终端中是否出现 `[CLIENT]` 红色错误行，并检查浏览器开发者工具的“网络”（`Network`）选项卡。

## 6. 常见问题

**`onClientLOG` 执行了，但 `onClientError` 没有触发。**
编写 `print('Hata: ...')` 不算错误，它会进入 `onClientLOG`。仅当真正抛出错误（或收到带 `[ERROR] ` 前缀的日志）时，才会触发 `onClientError`。

**我在终端中看到了 `print` 输出，但浏览器里看不到。**
`print` 会在两个不同的地方运行：当 `builder` 首次在服务器运行时，仅在服务器终端中显示。在事件函数中运行的 `print` 则会同时显示在浏览器控制台和服务器终端中。

**我做了修改，但 `DebugCompiler` 没有检测到。**
`DebugCompiler` 仅监听 `.dart` 扩展名的文件（不包括 `build`、`assets` 以及以 `.` 开头的目录）。当 HTML、JSON 或资源（`assets`）文件更改时，可能需要重启服务器。

**我在 `onClientLOG` 和 `onClientError` 中写了非客户端的服务器端代码，会有问题吗？**
这两个回调位于 `Tutisella().init()` 中，因此只在服务器端运行。你可以在这里安全地执行文件写入和数据库操作。

## 总结

| 需求 | 使用方式 |
|---|---|
| 自动编译与实时刷新 | `isDebugMode: true` |
| 将框架消息设为土耳其语 | `systemLanguage: .trTR` |
| 处理客户端日志 | `onClientLOG: (log) { ... }` |
| 捕获客户端错误 | `onClientError: (error) { ... }` |
| 从浏览器向服务器发送日志 | 在客户端事件中使用 `print(...)` |