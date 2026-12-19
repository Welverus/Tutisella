# 快速开始

欢迎来到 Tutisella! 快速开始指南。在本节中，你将配置开发环境、创建你的第一个 Web 应用，并了解 Tutisella! 的基本工作原理。

在本指南中，我们将创建一个简单的网页，调整页面外观，并开发一个可响应用户交互的计数器。

## 1. 环境要求

要使用 Tutisella!，你只需在计算机上安装 [Dart SDK](https://dart.dev/get-dart) 即可。无需安装 Flutter、Node.js 或任何额外的 Web 开发环境。

开始之前，请在终端中检查 Dart 版本。

```bash
dart --version
```

使用 Tutisella! 至少需要 Dart 3.14.2 版本。

如果你还不熟悉 Dart 编程语言，建议先阅读 [Dart 语言入门](https://dart.dev/language) 文档。

## 2. 创建你的第一个项目

打开终端并依次运行以下命令。

```bash
dart create -t console my_app
cd my_app
dart pub add tutisella
```

通过这些命令，我们依次完成了以下操作：

1. 创建了一个名为 `my_app` 的新 Dart 项目。
2. 进入了新建项目的目录。
3. 将 Tutisella! 包添加到了项目依赖中。

你可能已经注意到，虽然我们正在开发一个 Web 应用，但使用的却是 `console` 模板。这是因为我们的应用是通过 Dart HTTP 服务器启动的。浏览器所需的 HTML、CSS 和 JavaScript 输出将由 Tutisella! 负责生成。

如需了解更多关于 Dart 项目创建与包管理的信息，可以查阅 [dart create](https://dart.dev/tools/dart-create) 和 [dart pub add](https://dart.dev/tools/pub/cmd/pub-add) 文档。

## 3. 准备项目结构

你会看到项目的 `bin` 目录中已经生成了一个名为 `my_app.dart` 的文件。请在同一目录下创建一个名为 `app.dart` 的新文件。

本阶段我们将用到的文件如下。

```text
my_app/
├── bin/
│   ├── my_app.dart
│   └── app.dart
└── pubspec.yaml
```

| 文件 | 作用 |
|---|---|
| `my_app.dart` | 应用的入口文件。服务器在此处启动。 |
| `app.dart` | 用于定义页面和用户界面的文件。 |
| `pubspec.yaml` | 包含项目信息、SDK 要求和依赖项。 |

Tutisella! 在编译客户端代码时，会在入口文件所在目录中查找 `app.dart` 文件。因此，该文件的名称和位置非常重要。

## 4. 配置服务器

将 `bin/my_app.dart` 文件的现有内容替换为以下代码。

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

在 Dart 应用中，`main()` 函数是程序开始执行的入口点。在这里，我们创建了一个 `Tutisella` 对象，并通过 `init()` 方法启动应用。

让我们看看所使用参数的含义。

| 参数 | 说明 |
|---|---|
| `pages` | 返回应用中所有页面的函数。 |
| `isDebugMode` | 启用开发模式。 |
| `systemLanguage` | 指定框架生成的系统消息所使用的语言。 |

此时我们尚未定义 `pages` 函数。在下一步中，我们将创建这个函数。

## 5. 创建你的第一个页面

将以下代码添加到 `bin/app.dart` 文件中。

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) {
      return [
        Block.h1('你好，世界！'),
        Block.p('欢迎来到我的第一个 Tutisella 应用。'),
      ];
    },
  ),
];
```

在这个示例中，我们接触到了 Tutisella! 的三个核心概念。

### Page

`Page` 代表一个网页。页面的地址、内容、主题、SEO 信息以及生命周期等属性都通过此类进行管理。

`path: '/'` 表示我们创建的页面将显示在应用的根路径下。

### Builder

`builder` 是用于构建页面内容的函数。它接收传递给页面的数据作为参数，并返回一个 `List<Block>`。

当需要构建或重新计算页面时，Tutisella! 会运行此函数。

### Block

`Block` 是构成用户界面的基本结构单元。标题、段落、按钮、图片以及布局元素都是 Block 对象。

例如，下面这行 Dart 代码：

```dart
Block.h1('你好，世界！')
```

在 HTML 端基本对应如下结构。

```html
<h1>你好，世界！</h1>
```

此外，Tutisella! 还会自动生成用于管理组件所需的标识和样式信息。

## 6. 运行应用

在项目根目录中运行以下命令。

```bash
dart run bin/my_app.dart
```

首次运行时，Tutisella! 会检查依赖项、将客户端代码编译为 JavaScript，并启动 HTTP 服务器。

操作完成后，在浏览器中访问 [http://localhost:8884](http://localhost:8884)。

你应该就能看到自己创建的标题和段落了。

只要开发模式处于启用状态，Tutisella! 就会监听 Dart 文件中的更改。当客户端代码成功重新编译后，浏览器中的页面会自动刷新。如需使服务器端的更改生效，则可能需要重启应用。

## 7. 布局与界面样式

构建网页时，我们需要确定组件的外观以及它们彼此之间的排列位置。

在 Tutisella! 中，用于布局的是创建 `Row`、`Column` 和 `Grid` 等布局的 Block 方法，而用于设置视觉样式的则是 `Decoration` 类。

让我们按如下方式更新 `app.dart` 文件。

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) {
      return [
        Block.column(
          mainAlignment: .center,
          crossAlignment: .center,
          gap: .px(12),
          decoration: Decoration(
            minHeight: .vh(100),
            backgroundColor: Color(0x171717),
          ),
          contents: [
            Block.h1(
              '你好，世界！',
              decoration: Decoration(
                color: Colors.turquoise,
                fontSize: .px(36),
              ),
            ),
            Block.p(
              '我的第一个 Tutisella 应用。',
              decoration: Decoration(
                color: Colors.white,
              ),
            ),
          ],
        ),
      ];
    },
  ),
];
```

在这个示例中，我们使用了 `Block.column()` 来垂直排列组件。

- `mainAlignment` 决定主轴方向上的对齐方式。
- `crossAlignment` 决定交叉轴方向上的对齐方式。
- `gap` 决定组件之间的间距。
- `contents` 包含子组件。
- `decoration` 定义组件的视觉属性。

`.px(12)` 表示 12 像素，而 `.vh(100)` 表示浏览器视口高度的 100%。

Tutisella! 的布局系统基于 CSS 属性。为了更好地理解布局行为，建议了解 [CSS Flexbox](https://developer.mozilla.org/en-US/docs/Web/CSS/CSS_flexible_box_layout/Basic_concepts_of_flexbox) 和 [CSS 长度单位](https://developer.mozilla.org/en-US/docs/Web/CSS/length) 的相关知识。

## 8. 用户交互与状态管理

现在让我们创建一个简单的计数器，每当用户点击按钮时，它的数值就会增加。

将 `app.dart` 文件的内容替换为以下代码。

```dart
import 'package:tutisella/tutisella.dart';

int counter = 0;

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) {
      return [
        .column(
          mainAlignment: .center,
          crossAlignment: .center,
          gap: .px(12),
          decoration: Decoration(
            minHeight: .vh(100),
          ),
          contents: [
            .h1('计数器'),
            .p('当前值：$counter'),
            .button(
              text: '增加',
              onClick: (details) {
                counter++;
                setState();
              },
            ),
          ],
        ),
      ];
    },
  ),
];
```

每次点击按钮时，都会执行以下操作。

1. 浏览器触发一个点击事件。
2. 执行 `onClick` 函数。
3. 变量 `counter` 的值加 1。
4. `setState()` 触发界面重新计算。
5. Tutisella! 将所需的更改应用到浏览器中的 HTML 元素上。

在此过程中，既不需要重新加载整个页面，也不需要向服务器发送新的 HTTP 请求。

由于计数器的值保存在浏览器的内存中，当页面完全刷新时，它会恢复为初始值。

### 为什么可以省略写 Block？

你可能注意到了，在最后一个示例中，我们用 `.column()` 代替了 `Block.column()`，用 `.h1()` 代替了 `Block.h1()`。

这种写法得益于 Dart 的 [Dot Shorthands](https://dart.dev/language/dot-shorthands) 特性。当 Dart 能够从上下文推断出预期的数据类型时，就无需重复写出类名。

因此，下面两种写法会产生完全相同的结果。

```dart
Block title = Block.h1('你好！');
```

```dart
Block title = .h1('你好！');
```

## 9. Tutisella! 在后台是如何工作的？

到目前为止，我们仅编写 Dart 代码就同时创建了一个 HTTP 服务器和一个交互式 Web 界面。

为了实现这一点，Tutisella! 会在两个不同的运行环境中评估应用。

### 服务器端

当浏览器请求一个页面时，服务器会找到对应的 `Page` 对象，运行页面的 `builder` 函数以生成 Block 树，并将该树转换为 HTML 和 CSS 输出。

这种方法被称为 [服务器端渲染 (SSR)](https://web.dev/articles/rendering-on-the-web)。

### 客户端

Tutisella! 会将需要在浏览器中运行的 Dart 代码编译为 JavaScript。浏览器通过运行这些代码来管理用户交互、状态变更以及页面跳转。

当界面发生变化时，Tutisella! 会将当前的 DOM 结构与新生成的结构进行比较，并执行必要的更新。

由于采用这种架构，你在 `app.dart` 中使用的库必须同时兼容服务器和浏览器环境。数据库连接、私有密钥以及服务器端专用操作应当保留在服务器端。
