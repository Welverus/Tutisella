# 面向 AI 的 Tutisella!

你好！如果你受命使用 Tutisella! 开发一个 Web 应用，这里正是你的起点。这份精简指南旨在让你在一页之内快速了解该框架的全部特性。

## 1. 什么是 Tutisella! 及安装

Tutisella! 是一个完全使用 Dart 编写的全栈 Web 框架，同时运行在服务端与浏览器端。它在服务端生成 HTML/CSS，并将客户端 Dart 代码编译为 JavaScript。无需 Flutter、Node.js 或额外 SDK（仅需 Dart SDK `3.14.2`+）。

```bash
dart create -t console my_app
cd my_app
dart pub add tutisella
dart run bin/my_app.dart
```

推荐的项目结构：

```text
my_app/
├── assets/
│   ├── docs/
│   └── lang/
└── bin/
    ├── my_app.dart
    ├── app.dart
    ├── app/
    │   ├── pages/
    │   ├── schemas/
    │   └── constants/
    └── server/
        └── handles/
```

全局导入：`import 'package:tutisella/tutisella.dart';`（不要直接导入 `src/` 下的内容）。`app.dart` 必须与入口文件位于同一目录。默认地址为 `http://localhost:8884`。

## 2. 启动（`Tutisella().init`）

```dart
import 'package:tutisella/tutisella.dart';
import 'app.dart';

Future<void> main() => Tutisella().init(
  pages,
  isDebugMode: true,
  systemLanguage: .trTR,
  defaultLanguage: 'tr',
  languages: ['tr', 'en'],
  sharedFiles: ['app/constants/shared.dart'],
  seo: const Seo(title: '我的应用', description: '描述', language: 'tr'),
  handle: (request) async => null,
);
```

- 向 `init()` 传入 `pages` 函数本身，而不是 `pages()` 的返回值。
- `isDebugMode: true`：500 ms 文件监听、自动重新编译、通过 `/_tutisella/version` 实现实时刷新，以及向搜索引擎输出 `noindex`。
- `isDebugMode: false`（或 `TUTISELLA_CONTAINER=1`）：生产模式。
- 其他重要参数：`fileUpload`、`generateDocker`、`gzip`、请求队列（`RequestQueue`）、`onClientLOG`、`onClientError`。

## 3. `Page` 与 `Block`

每个页面都是 `Page` 对象，每个界面元素都是 `Block` 对象。当上下文为 `Block` 时，可以使用 Dart 点简写语法（`.h1()`、`.column()`）。

```dart
Page homePage() => Page(
  path: '/',
  exportStatic: true,
  cacheEnabled: true,
  preloadEnabled: true,
  cacheDuration: const Duration(minutes: 5),
  pageStarted: () {},
  pageClosed: () {},
  builder: (data) => [
    .column(
      mainAlignment: .center,
      crossAlignment: .center,
      gap: .px(12),
      contents: [
        .h1('欢迎！'),
        .p('Tutisella Framework'),
        .button(text: '继续', onClick: (_) => Navigator.goPage('/about')),
      ],
    ),
  ],
);
```

主要组件：

| 类别 | 组件 |
|---|---|
| 布局 | `.row`, `.column`, `.stack`, `.positioned`, `.wrap`, `.grid`, `.center`, `.spacer`, `.sizedBox` |
| 文本 | `.h1`–`.h6`, `.p`, `.span`, `.strong`, `.code`, `.pre`, `.rich`, `.markdown` |
| 媒体 | `.image`, `.video`, `.audio`, `.icon`, `.svg`, `.canvas`, `.iframe` |
| 表单 | `.form`, `.inputText`, `.password`, `.email`, `.checkbox`, `.select`, `.textarea` |
| 按钮 | `.button`, `.submit`, `.reset` |
| 列表与表格 | `.ordered`, `.unordered`, `.item`, `.listView`, `.table`, `.tableRow`, `.tableCell`, `.tableHeader` |
| 导航 | `.link`, `.nav`, `.download` |

如需自定义标签，可使用 `Block(tag: 'section', id: 'hero', contents: [...])`；如需可复用片段，可编写返回 `Block` 或 `List<Block>` 的 Dart 函数。

## 4. `Decoration`、`TutisellaTheme` 与响应式设计

使用 `Decoration` 将 CSS 规则定义为 Dart 对象：

```dart
Decoration(
  width: .pxResponsive(isDesktop: 960, isTablet: 680, isMobile: 340),
  padding: .pxResponsive(isDesktop: 24, isMobile: 12),
  backgroundColor: Color(0x171717),
  color: Colors.white,
  borderRadius: .px(12),
  cursor: .pointer,
  raw: {'user-select': 'none'},
)
```

- 尺寸单位：`.px()`、`.percent()`、`.vw()`、`.vh()`，以及基于像素的类中使用的 `.pxResponsive(isDesktop: ..., isTablet: ..., isMobile: ...)`。
- 丰富的样式工具：`Colors`、`Gradient`、`ScrollBar`、`boxShadow`、`backdropFilter`、`transition`、`transform`、`copyWith()`、`merge()`。
- 页面全局主题：将 `TutisellaTheme(background: ..., primary: ..., surface: ..., textColor: ..., colorScheme: .dark)` 对象传入 `Page.theme` 参数。
- `Page.info` 断点：`isMobile`（`<768`）、`isTablet`（`768..1023`）、`isDesktop`（`>=1024`）。此外还有 `width`、`height`、`isPortrait`、`isBrowser`、`isDebugMode`、`isStatic`、`path`、`queryParameters`、`prefersDarkMode`、`seo`。服务端默认视口为 `1024x768`。

## 5. `Attributes` 与事件

HTML 属性和事件可通过 `attributes: Attributes(...)` 传入，或在支持的块上通过直接参数（`onClick`、`onInput` 等）传入：

```dart
Block.inputText(
  id: 'username',
  placeholder: '用户名',
  attributes: Attributes(
    onMouseEnter: HtmlOnMouseEnter((_) => print('悬停中')),
  ),
  onInput: (details) => print(details.value),
)
```

通过 `EventDetails` 可访问 `value`、`checked`、`key`、`clientX`、`clientY`、`target`、`currentTarget` 和 `preventDefault()`。

## 6. 状态管理（`setState` 与 `State`）

- `setState()`：无参数调用；在 Dart 变量更改后重新评估页面树并更新发生变化的 DOM 节点。
- `State(id)`：直接管理具有固定 ID 的单个组件：`setText()`、`setValue()`、`getValue()`、`getText()`、`setVisible()`、`setDecoration()`、`setAttributes()`、`setContents()`、`setBlock()`、`setChecked()`、`setEnabled()`、`addContent()`、`removeContent()`、`getWidth()`、`getHeight()`、`focus()`、`blur()`、`remove()`、`reset()`。

## 7. 路由与 `handle`

将页面添加到 `pages()` 列表中。动态路由（`/product/:id` -> `data['routeParams']['id']`）在静态路由之后进行匹配。

- 导航：`Navigator.goPage()`、`replacePage()`、`backPage()`、`forwardPage()`、`reloadPage()`、`preloadPage()`、`clearPageCache()` 以及 `.link()`。
- `handle(request)`：用于在服务端返回自定义 API 或动态页面响应。返回 `null` 以继续正常流程。
- `Server.getPage('/product/123', data: {...})`：仅在 `handle` 内部使用；传入的地址必须与请求地址匹配。由于 `data` 会发送到浏览器，切勿放入敏感信息。

## 8. 服务端与客户端通信及安全

```dart
final result = await Client.send('/api/hello', {'name': 'JeaFriday'});
```

服务端使用 `Server.read(request)`（校验请求方法、来源、内容类型、大小和超时）以及 `Server.reply({...})`。数据传输错误可使用 `TransferException` 处理。

安全与隔离：

- `DependencyCheck`：使用 AST 扫描服务端和客户端依赖树；如果在 `app.dart` 中检测到 `dart:io`、`dart:isolate`、`dart:ffi`、`shelf` 或服务端模块，将中止编译。
- 共享的纯常量/模型文件通过 `sharedFiles` 指定。
- `Assets.readFile` / `Assets.readJson` 仅读取 `assets/` 下的内容；会拒绝包含 `..`、`.`、`\`、`:` 的路径。

## 9. 多语言（`Lang`）

- `assets/lang/<语言>.json` 文件（`tr.json`、`en.json`...）保存键值对字典（支持 `{name}` 占位符）。
- 在 `init()` 中传入 `languages` 和 `defaultLanguage` 后，路由会自动加上 `/<语言>/...` 前缀，根路径 `/` 会重定向到默认语言，并且 `sitemap.xml` 会为每种语言生成条目。
- 在客户端和服务端均可使用：`Lang.current`、`Lang.defaultCode`、`Lang.supported`、`Lang.get('key')`、`Lang.set('en')`。
- 控制台语言（`systemLanguage`）：`.trTR`、`.enEN`、`.deDE`、`.frFR`、`.zhCN`、`.ptPT`、`.arSA`、`.hiIN`、`.azAZ`、`.koKR`、`.jaJP`。

## 10. 资源、导入、Markdown 与代码

- `Assets.get('logo.png')`、`await Assets.readFile('...')`、`await Assets.readJson('...')`。
- `Page.imports`：`Import.googleFont('Ubuntu Mono')`、`Import.css('/assets/style.css')`、`Import.js('/assets/script.js')`。
- `Block.markdown(text)` 与 `Block.code(source, decoration: Decoration(highlightLanguage: 'dart'))`。

## 11. 会话与存储

- 服务端基于 Cookie 的 `Session`：`Session.setSession()`、`Session.getSession()`、`Session.removeSession()`（鉴权时务必进行服务端验证）。
- 浏览器端基于 IndexedDB 的 `TutisellaDB('my_app')`：`add()`、`get()`、`getBox()`、`contains()`、`remove()`、`removeBox()`、`clear()`。

## 12. 内置系统、文件上传与图标

| 需求 | API |
|---|---|
| 通知 | `showToast`, `showSuccessToast`, `showErrorToast`, `showWarningToast`, `showInfoToast` |
| 对话框与模态框 | `showDialog`, `closeDialog`, `showModal`, `modalButton`, `closeModal` |
| 剪贴板 | `Clipboard.copy`, `Clipboard.paste`, `Clipboard.clear` |
| 选择器 | `showColorPicker`, `showDatePicker`, `showTimePicker`, `showDateTimePicker`, `showDateRangePicker`, `showNumberPicker`, `showItemPicker`, `showMultiItemPicker`, `showDurationPicker`, `showFilePicker`, `showFilesPicker`, `showImagePicker` |
| 文件上传 | `pickFile`, `FileUpload` (`onAuthorize`, `onApprove`, `onAccess`), `FileRules` |
| 图标 | `Block.icon`, `Icons`, `IconWeight` |

## 13. 动画与游戏引擎

- 过渡块：`animatedOpacity`、`animatedScale`、`animatedRotation`、`animatedSlide`、`animatedContainer`，行为配置使用 `Motion`。
- 时间轴：`animate()`、`MotionFrame`、`MotionTimeline`。
- 2D 游戏：`gameSurface()`、`startGame()`、`GameLoop`、`PhysicsWorld`、`PhysicsBody`、`ParticleEmitter`。

## 14. SEO、部署与调试

- `Seo`：标题、描述、canonical URL、favicon、Open Graph、Twitter 卡片、robots 和 JSON-LD（`Tutisella().init()` 为全局配置，`Page` 为单页配置）。
- 输出产物：`robots.txt`、`sitemap.xml`、`manifest.json`、静态导出（`exportStatic: true` -> `build/static/`，仅限静态路由）、Docker（`generateDocker`）、健康检查（`/_tutisella/health`）。
- 调试：浏览器中的 `print()` 和错误会通过 `/_tutisella/log` 转发到服务端终端（`[CLIENT]`）；可通过 `onClientLOG` 和 `onClientError` 捕获。

## 15. 内部架构与 AI 关键规则

- **流程：** 服务端（`Shelf` -> `RequestQueue` -> `SessionMiddleware` -> `Server.dispatch` -> `Page.find` -> `Block.toHTML`，使用 Dart `Zone` 进行请求隔离）和客户端（`DependencyCheck` -> `Dart->JS` -> `initClient` -> `initReactiveClient` -> DOM diff）。
- 不要使用 Flutter widget（`BuildContext`、`StatelessWidget`、`StatefulWidget`）。
- 不要在 `app.dart` 中添加 `dart:io` 或服务端专用代码。
- `Page.builder` 是同步的；不要在其中使用 `await`、持续性 HTTP 请求或定时器（请在 `handle`、`pageStarted` 或事件中加载数据）。
- `setState()` 不带参数；请为 `State` 提供唯一的固定 ID。
- 不要将用户私有数据存储在服务端全局变量中。
- 不要修改 `/_tutisella/` 路径或生成的 `main.js` 文件。
- 不要编造未知的 API；请核对签名并使用 `dart analyze` 验证代码。
