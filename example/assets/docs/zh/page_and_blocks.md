# Tutisella! 中的一切

我们来思考一下构成 Web 应用的基本要素：用户可以访问的页面，这些页面上的标题、文本、图片、按钮，以及决定它们如何排列的布局。

Tutisella! 围绕两个核心类来组织所有这些结构。

- **Page** 表示一个 Web 页面。
- **Block** 表示构成页面界面的组件。

在使用 Tutisella! 开发应用时，你遇到的大多数结构都会直接或间接地与这两个类相关。因此，首先需要理解它们的职责以及彼此之间的关系。

## 1. 什么是 Page？

除了我们在屏幕上看到的内容之外，一个 Web 页面还拥有地址、标题、描述、主题以及各种行为。

在 Tutisella! 中，所有这些特性都在 `Page` 类中定义。

```dart
Page(
  path: '/',
  seo: const Seo(
    title: '首页',
    description: '我的网站首页。',
  ),
  builder: (data) {
    return [
      Block.h1('你好，世界！'),
      Block.p('欢迎来到我的网站。'),
    ];
  },
)
```

在这个示例中有三个互不相同的职责。

| 属性 | 职责 |
|---|---|
| `path` | 决定页面将在哪个地址下展示。 |
| `seo` | 定义页面的标题、描述及其他元数据。 |
| `builder` | 构建页面的界面。 |

例如，我们在 `Seo` 中定义的 `title` 决定了浏览器标签页中显示的页面标题。而 `Block.h1()` 则会在页面主体中创建一个向用户展示的标题。

尽管两者都是标题，但它们在 HTML 文档中承担着不同的职责。

```html
<html>
  <head>
    <title>首页</title>
  </head>
  <body>
    <h1>你好，世界！</h1>
    <p>欢迎来到我的网站。</p>
  </body>
</html>
```

上面的 HTML 是该示例的简化对应结果。

你可以在 [Tutisella! 源码中的 page.dart 文件](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page.dart) 中查看 `Page` 类所拥有的全部属性。

## 2. 什么是 Block？

`Block` 是 Tutisella! 的基本界面单元。它可以定义 HTML 元素的类型、内容、外观、属性以及所具备的交互行为。

例如，假设我们想要创建一个段落。

```dart
Block(
  tag: 'p',
  text: '你好，世界！',
)
```

该定义生成的 HTML 元素基本对应如下。

```html
<p>你好，世界！</p>
```

我们也可以使用 Tutisella! 提供的现成方法来完成相同的操作。

```dart
Block.p('你好，世界！')
```

这两种写法都会创建一个 `Block` 对象。

以下是 `Block` 类的一些核心属性。

| 属性 | 说明 |
|---|---|
| `tag` | 要生成的 HTML 元素类型。 |
| `id` | 组件的唯一标识。 |
| `text` | 组件的文本内容。 |
| `contents` | 包含在该组件内部的其他组件。 |
| `decoration` | 组件的视觉样式属性。 |
| `attributes` | HTML 属性与事件定义。 |
| `className` | 组件的 CSS 类名。 |
| `onClick` | 发生点击时执行的函数。 |

这里有一个重要细节。Tutisella! 中的 `Block` 概念与 CSS 中的 `display: block` 属性无关。`span`、`button`、`img` 或 `input` 元素在 Tutisella! 中同样以 Block 的形式表示。

你可以在 [block.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/block.dart) 文件中找到相关源码。

## 3. 为什么一切都是 Block？

标题、按钮和图片各自拥有截然不同的特性。尽管如此，它们仍需要在界面中共存，并能够通过相同的方式进行管理。

让我们来看下面的示例。

```dart
List<Block> contents = [
  Block.h1('我的个人资料'),
  Block.image('/assets/profile.png'),
  Block.p('JeaFriday'),
  Block.button(
    text: '编辑资料',
    onClick: (details) {
      print('已开始编辑。');
    },
  ),
];
```

这个列表中包含四个不同的 HTML 元素。但从 Dart 的角度来看，它们各自的返回类型都是 `Block`，因此我们可以将它们全部存储在同一个列表中。

得益于这种统一的结构：

- 不同的组件可以保存在同一个数据结构中。
- 组件可以相互嵌套。
- 界面可以通过 Dart 函数实现复用。
- 所有组件都可以经过统一的 HTML 生成流程。
- 状态管理可以应用于不同类型的组件。

这种方式减少了框架为每种组件类型单独开发一套完全独立界面管理系统的需求。

### 现成组件是如何工作的？

在 Tutisella! 中使用 `Block.h1()`、`Block.image()` 或 `Block.button()` 等写法时，底层会调用创建对应组件的辅助方法。

例如，`Block` 类中包含如下定义。

```dart
static const h1 = Text.h1;
static const p = Text.p;
static const row = Layout.row;
static const column = Layout.column;
static const button = Button.create;
static const image = Media.image;
```

因此，以下两种写法会创建完全相同的组件。

```dart
Block.h1('你好，世界！')
```

```dart
Text.h1('你好，世界！')
```

Tutisella! 通过 `Block` 为划分到不同类别的组件提供了统一的访问入口。

你可以通过以下源码文件了解这些结构是如何实现的。

- [Text | 文本组件](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/text.dart)
- [Layout | 布局组件](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/layout.dart)
- [Button | 按钮组件](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/button.dart)
- [Media | 媒体组件](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/media.dart)
- [Input | 输入组件](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/input.dart)

## 4. Block 树

Web 页面中的元素通常具有层级关系。一张卡片内部可能包含图片、标题和说明文字，而卡片本身也可能位于另一个布局元素之中。

在 Tutisella! 中，这种关系通过 `contents` 属性建立。

```dart
Block.column(
  contents: [
    Block.h1('我的书架'),
    Block.row(
      contents: [
        Block.image(
          '/assets/book.png',
          width: 100,
        ),
        Block.column(
          contents: [
            Block.h2('穿貂皮大衣的麦当娜'),
            Block.p('萨巴哈丁·阿里'),
          ],
        ),
      ],
    ),
  ],
)
```

我们可以以树形结构展示这段代码所构建的界面结构。

```text
Column
├── H1
└── Row
    ├── Image
    └── Column
        ├── H2
        └── P
```

在这个结构中，包含其他组件的组件称为父组件，而位于其内部的组件称为子组件。

一个 Block 的 `contents` 属性同样是 `List<Block>` 类型。这样一来，就可以按需要构建任意深度的界面。

不过 HTML 规则依然适用。例如 `img`、`input` 和 `br` 等 HTML 元素不能包含子元素。

这种层级化的方式与浏览器用于表示 HTML 文档的 [文档对象模型（DOM）](https://developer.mozilla.org/en-US/docs/Web/API/Document_Object_Model/Introduction) 结构直接相关。

## 5. 创建你自己的组件

你可能会希望在应用的不同部分复用相同的界面。例如，在书店网站中，每本书都会有一个相似的卡片设计。

在 Tutisella! 中，只需编写一个返回 `Block` 的 Dart 函数即可创建自己的组件。

```dart
Block bookCard({
  required String title,
  required String author,
}) {
  return Block.column(
    gap: .px(8),
    decoration: Decoration(
      padding: .px(16),
      backgroundColor: Color(0x171717),
      borderRadius: .px(12),
    ),
    contents: [
      .h2(title),
      .p(author),
    ],
  );
}
```

现在我们可以传入不同的数据，任意多次地使用这个组件。

```dart
Page(
  path: '/books',
  builder: (data) {
    return [
      .h1('我的书架'),
      .column(
        gap: .px(12),
        contents: [
          bookCard(
            title: '穿貂皮大衣的麦当娜',
            author: '萨巴哈丁·阿里',
          ),
          bookCard(
            title: '鹪鹩',
            author: '雷沙德·努里·京泰金',
          ),
          bookCard(
            title: '校时研究所',
            author: '艾哈迈德·哈姆迪·坦珀纳尔',
          ),
        ],
      ),
    ];
  },
)
```

当需要修改卡片的外观时，只需编辑 `bookCard()` 函数即可。

### 返回多个 Block

在某些情况下，你可能希望直接把多个组件放在一起使用，而无需将它们放进一个新的容器元素中。

为此，你可以创建一个返回 `List<Block>` 的函数。

```dart
List<Block> pageHeader() {
  return [
    .h1('我的书架'),
    .p('请选择你想阅读的书籍。'),
    .sizedBox(height: 20),
  ];
}
```

你可以使用 Dart 的扩展运算符将这个函数返回的列表添加到当前列表中。

```dart
Page(
  path: '/books',
  builder: (data) {
    return [
      ...pageHeader(),
      bookCard(
        title: '鹪鹩',
        author: '雷沙德·努里·京泰金',
      ),
    ];
  },
)
```

`...` 运算符会将返回列表中的元素逐一插入所在位置。这样就不会生成多余的 HTML 容器。

如需了解更多相关信息，可以查阅 [Dart 集合与扩展运算符](https://dart.dev/language/collections#spread-operators) 文档。

## 6. Page 和 Block 是如何转换为 HTML 的？

在生成页面时，Tutisella! 首先会确定对应的 `Page` 对象，然后运行页面的 `builder` 函数以获得一个 `List<Block>`。

每个 Block 都拥有能够生成自身对应 HTML 的 `toHTML()` 方法。

```dart
final block = Block.h1('你好，世界！');

print(block.toHTML());
```

如果一个 Block 内部还包含其他 Block 对象，它们的 `toHTML()` 方法也会被调用。这个过程会一直持续到树最底层的组件为止。

在计算机科学中，这种方法被称为[递归（recursion）](https://developer.mozilla.org/en-US/docs/Glossary/Recursion)。

我们可以简化地表达这一生成过程。

```text
Page
  │
  └── builder(data)
        │
        └── List<Block>
              │
              ├── Block.toHTML()
              ├── Block.toHTML()
              │     ├── Block.toHTML()
              │     └── Block.toHTML()
              └── Block.toHTML()
                        │
                        ▼
                  HTML 文档
```

服务端会将生成的 HTML 内容与页面的 SEO 信息、主题、外部资源以及所需的 JavaScript 文件组合在一起发送给浏览器。

而在客户端，相同的界面定义则用于绑定事件监听器以及将状态变化应用到 DOM 上。

你可以通过以下文件查看该流程的源码。

| 源码 | 职责 |
|---|---|
| [page.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page.dart) | 页面定义与内容构建 |
| [block.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/block.dart) | 组件定义与 HTML 转换 |
| [page_renderer.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart) | 生成 HTML 文档 |
| [reactive_web.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart) | 客户端交互与 DOM 更新 |

## 7. 何时使用 Page，何时使用 Block？

在开发界面时，你需要判断所要构建的结构是一个独立页面，还是现有页面的一部分。

| 要构建的结构 | 使用的类型 |
|---|---|
| 首页 | `Page` |
| 用户个人资料页 | `Page` |
| 商品详情页 | `Page` |
| 导航栏 | `Block` |
| 用户资料卡片 | `Block` |
| 商品卡片 | `Block` |
| 登录表单 | `Block` |
| 多个独立界面元素 | `List<Block>` |

例如，在一个购物应用中，`/products` 地址由一个 Page 表示，而该页面中展示的每个商品卡片都可以作为 Block 来构建。当用户选择某个商品时访问的 `/products/:id` 地址，也可以定义为另一个独立的 Page。

这种区分使你能够将应用的路由结构与界面组件相互独立地进行开发。页面构成应用中可寻址的各个部分，而 Block 对象则构成这些部分的内容。
