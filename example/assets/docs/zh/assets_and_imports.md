# 资源与导入

一个网站不仅包含 Dart 代码，图片、JSON 文档、Markdown 文件、字体以及外部 CSS/JS 文件也是应用的重要组成部分。

Tutisella! 提供了用于读取和发布项目文件的 `Assets` 类，以及用于将外部或本地资源添加到页面 `head` 部分的 `Import` 类。

## 1. 发布静态文件（Assets.get）

当服务器启动时，项目根目录下的 `assets/` 文件夹会自动通过 `/assets/...` 地址对外开放访问。

```dart
Block.image(
  '/assets/images/logo.png',
  alt: 'Logo',
)
```

如果文件名中包含空格或特殊字符，可以使用 `Assets.get` 辅助方法来对地址进行安全编码。

```dart
final url = Assets.get('images/kapak görseli.png');
```

该调用会生成 `/assets/images/kapak%20g%C3%B6rseli.png` 地址。

## 2. 读取文件与 JSON（`readFile` 与 `readJson`）

`Assets` 提供了两个异步方法，用于读取 `assets/` 文件夹中的文本和 JSON 文件。

```dart
final markdown = await Assets.readFile('docs/quick_started.md');
final items = await Assets.readJson('docs.json') as List;
```

| 方法 | 返回值 | 说明 |
|---|---|---|
| `Assets.get(path)` | `String` | 为指定文件路径生成安全的 `/assets/...` 地址。 |
| `Assets.readFile(path)` | `Future<String>` | 以文本形式读取文件。 |
| `Assets.readJson(path)` | `Future<dynamic>` | 读取文件并使用 `jsonDecode` 解析。 |

> 出于安全考虑，路径中不允许包含 `..`、`.`、`\` 或 `:`；传入无效路径时会抛出 `ArgumentError`。

### 服务端与客户端中的 `Assets` 差异

`Assets.readFile` 和 `Assets.readJson` 在两种环境下均可工作，但底层采用不同的实现方式：

- **在服务端：** 直接从文件系统读取 `assets/` 文件夹并作出响应。在渲染页面之前通过 `handle` 读取数据，并使用 `Server.getPage(..., data: ...)` 传入，不仅速度更快，还能为搜索引擎提供包含完整内容的初始 HTML。
- **在客户端（浏览器中）：** 向 `/assets/...` 地址发送 `GET` 请求（`fetch`）来下载文件。

为避免客户端每次重绘页面时都重复发起 `fetch`，应当在 `initState` 中执行读取并调用 `setState()`，或者直接在服务端的 `handle` 中通过 `data` 传递数据。

## 3. 内置包资源（`getTutisellaAsset`）

若要在服务端访问 Tutisella! 包自身附带的徽标或内置资源，可以使用 `getTutisellaAsset`。

```dart
final path = await getTutisellaAsset('images/logo/tutisella-logo-4096x4096.svg');
```

在浏览器端，这些内置文件会通过 `/_tutisella/assets/...` 前缀提供访问。例如，默认徽标地址可通过 `/_tutisella/assets/images/logo/tutisella-logo-4096x4096.svg` 访问。

## 4. 向页面添加资源（`Import`）

若要为页面添加自定义 Google 字体、本地字体、外部 CSS、JavaScript 或图标，可以使用 `Page` 中的 `imports` 列表。

```dart
Page(
  path: '/',
  imports: [
    Import.googleFont('Ubuntu Mono', weights: [400, 700]),
    Import.localFont('OzelFont', 'fonts/ozel.woff2', weight: 600),
    Import.css('/assets/styles/custom.css'),
    Import.js('/assets/scripts/analytics.js'),
    Import.favicon('/assets/favicon.ico'),
  ],
  builder: (_) => [
    .h1('自定义资源'),
  ],
)
```

| 构造函数 | 说明 |
|---|---|
| `Import.googleFont(name, {weights})` | 通过 Google Fonts 以 `display=swap` 方式加载字体。 |
| `Import.localFont(name, path, {weight, italic})` | 为 `assets/` 中的本地字体文件生成 `@font-face`。 |
| `Import.css(url)` | 为页面引入外部或本地 CSS 样式表。 |
| `Import.js(url, {defer = true})` | 引入 JavaScript 文件，默认添加 `defer`。 |
| `Import.favicon(url)` | 为页面添加自定义标签页图标。 |

`Import.localFont` 的第二个参数接收相对于 `assets/` 文件夹的文件路径（例如 `fonts/ozel.woff2`），并自动通过 `Assets.get` 生成地址。

## 5. 常见错误

**我写了 `Assets.readFile('/assets/docs/a.md')`，但提示找不到文件。**
`Assets.readFile` 和 `Assets.readJson` 默认已从 `assets/` 文件夹内部开始查找。因此不应在前面加上 `/assets/`，而应直接写为 `'docs/a.md'` 或 `'docs.json'`。

**`Assets.readJson` 调用在浏览器中每次点击都会重新执行。**
如果把读取逻辑直接写在 `builder` 主体中，每次调用 `setState()` 时都会重新发起网络请求。应当在服务端 `handle` 中读取后通过 `data` 传入，或在 `initState` 中加载一次。

**我已经添加了 `Import.localFont`，但字体没有生效。**
`Import.localFont` 仅负责向页面声明字体文件。要让文本实际使用该字体，还必须在 `TutisellaTheme` 或 `Decoration` 中添加 `fontFamily: .named('OzelFont')` 配置。

**我在 `assets/` 文件夹中放入了新图片，但服务器返回 404。**
服务器启动时必须已经存在 `assets/` 文件夹。请确保新增的子文件夹已被识别，并且 `assets/` 之后的路径拼写和大小写完全正确。

## 总结

| 需求 | 使用方式 |
|---|---|
| 生成图片或媒体地址 | `Assets.get('images/a.png')` |
| 读取文本或 Markdown 文件 | `await Assets.readFile('docs/giris.md')` |
| 读取 JSON 数据 | `await Assets.readJson('data.json')` |
| 查找包内内置资源路径 | `await getTutisellaAsset('...')` |
| 加载 Google Fonts | `Import.googleFont('...')` |
| 加载本地字体 | `Import.localFont('名称', 'fonts/a.woff2')` |
| 添加自定义 CSS 或 JS | `Import.css(...)` / `Import.js(...)` |