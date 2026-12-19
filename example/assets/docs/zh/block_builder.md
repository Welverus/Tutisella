# Block 结构与 Block 组件

在 Tutisella! 中构建用户界面时，最常使用的类是 `Block`。从标题到复杂的表单结构，从图片到带动画的组件，所有的界面元素都通过这个类来表示。

Tutisella! 除了提供 110 个（甚至更多！）内置组件方法之外，还支持 Markdown 以及可用于创建自定义 HTML 元素的通用 Block 结构。

在本节中，我们将了解内置组件、它们的使用方式，以及它们在底层经历的处理流程。

## 1. Block 类的结构

创建 Block 对象最基本的方式，是直接调用 `Block` 类的构造函数。

```dart
Block(
  tag: 'div',
  id: 'welcome',
  className: 'welcome-container',
  decoration: Decoration(
    padding: .px(16),
    backgroundColor: Color(0x171717),
    borderRadius: .px(12),
  ),
  contents: [
    .h1('你好，世界！'),
    .p('欢迎来到我的 Tutisella 应用。'),
  ],
)
```

在这个示例中，我们创建了一个 HTML `div` 元素，定义了它的外观，并在其中放置了两个不同的组件。

### Block 参数

| 参数 | 类型 | 说明 |
|---|---|---|
| `tag` | `String` | 指定要创建的 HTML 标签。 |
| `id` | `String` | 指定组件的唯一标识。 |
| `text` | `String?` | 指定组件的文本内容。 |
| `contents` | `List<Block>?` | 包含子组件列表。 |
| `decoration` | `Decoration?` | 定义 CSS 样式属性。 |
| `attributes` | `Attributes?` | 定义 HTML 属性和事件。 |
| `className` | `String?` | 指定 CSS 类名。 |
| `title` | `String?` | 提供关于组件的附加提示信息。 |
| `role` | `String?` | 指定组件的无障碍角色。 |
| `tabindex` | `String?` | 控制键盘聚焦行为。 |
| `lang` | `String?` | 指定内容的语言。 |
| `dir` | `String?` | 指定文本的书写方向。 |
| `dataName` | `String?` | 为 HTML 元素添加 `data-name` 属性。 |
| `onClick` | `EventCallback?` | 处理点击事件。 |

通用 `Block` 构造函数唯一必需的参数是 `tag`。而内置组件则可能会根据其用途具有不同的必需参数。

[查看源码 | Block 类](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/block.dart)

## 2. 内置 Block 是如何工作的？

Tutisella! 提供了多种辅助方法，使你无需手动创建每一个 HTML 元素。

例如，假设我们要创建一个标题。

```dart
Block(
  tag: 'h1',
  text: '你好，世界！',
)
```

我们也可以使用以下写法创建相同的组件。

```dart
Block.h1('你好，世界！')
```

查看 `Block` 类的源码时，我们会看到如下定义。

```dart
static const h1 = Text.h1;
static const p = Text.p;
static const row = Layout.row;
static const column = Layout.column;
static const button = Button.create;
static const image = Media.image;
```

这里利用了 Dart 将函数作为值来引用的特性。`Block.h1` 直接引用了 `Text.h1` 函数。

因此，以下三种写法是完全等价的。

```dart
Block first = Block.h1('你好！');
Block second = Text.h1('你好！');
Block third = .h1('你好！');
```

第三种写法利用了 Dart 的 **dot shorthand**（点简写）特性。由于已知预期的数据类型，因此无需重复写出类名。

### buildBlock 函数

按钮、表单元素、媒体组件和表格等许多内置组件，在底层都会使用一个名为 `buildBlock()` 的公共辅助函数。

例如：

```dart
Block.button(
  text: '保存',
  disabled: false,
  onClick: (details) {
    print('点击了保存按钮。');
  },
)
```

这次调用会经过以下阶段。

```text
Block.button()
      │
      ▼
Button.create()
      │
      ▼
buildBlock()
      │
      ├── 准备 HTML 属性
      ├── 映射事件回调函数
      ├── 传递视觉属性
      └── 创建 Block 对象
```

并非所有组件都必须使用这个辅助函数。例如，文本和布局组件拥有各自的构建机制。

`buildBlock()` 用于框架的内部机制。开发应用时，只需使用通用的 `Block` 类和内置方法即可。

- [Block 方法定义](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/block.dart#L351-L460)
- [buildBlock 函数源码](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/block_builder.dart)

## 3. 文本组件

文本组件定义在 `Text` 类中。

Tutisella! 让你能够在保留 HTML 语义结构的同时，创建适用于不同场景的文本元素。

| Block | 用途 |
|---|---|
| `.h1()` – `.h6()` | 不同级别的标题 |
| `.p()` | 段落 |
| `.span()` | 行内文本分组 |
| `.b()` | 视觉上突出的文本 |
| `.strong()` | 重要内容 |
| `.i()` | 不同的表述或术语 |
| `.em()` | 语义强调 |
| `.u()` | 文本下划线标记 |
| `.s()` | 已过时或失效的内容 |
| `.small()` | 附注说明和小号文本 |
| `.mark()` | 高亮文本 |
| `.del()` | 已删除的内容 |
| `.ins()` | 后续新增的内容 |
| `.sub()` | 下标 |
| `.sup()` | 上标 |
| `.code()` | 源代码 |
| `.pre()` | 预格式化文本 |
| `.blockquote()` | 块级引用 |
| `.q()` | 行内引用 |
| `.cite()` | 作品名称或来源标题 |
| `.abbr()` | 缩写 |
| `.kbd()` | 键盘输入 |
| `.samp()` | 程序输出示例 |
| `.variable()` | 变量或数学表达式 |
| `.dfn()` | 所定义的术语 |
| `.time()` | 日期或时间 |
| `.address()` | 联系信息 |
| `.label()` | 标签 |
| `.a()` | HTML 链接元素 |
| `.br()` | 换行 |
| `.wbr()` | 可选换行点 |
| `.rich()` | 组合多个文本组件 |

例如：

```dart
Block.column(
  contents: [
    .h1('Tutisella!'),
    .h2('安装'),
    .p('请在终端中运行以下命令。'),
    .code('dart pub add tutisella'),
    .small('需要 Dart SDK。'),
  ],
)
```

### 富文本

当你只想为文本中的某一部分赋予不同的外观或语义时，可以使用 `.rich()`。

```dart
Block.rich(
  contents: [
    .span('此操作'),
    .strong('无法撤销'),
    .span('。确定要继续吗？'),
  ],
)
```

### 代码高亮

通过 `Decoration` 中的 `highlightLanguage` 属性，可以根据语法对源代码进行高亮显示。

```dart
Block.pre(
  '''
void main() {
  print("你好，世界！");
}
''',
  decoration: Decoration(
    highlightLanguage: 'dart',
    backgroundColor: Color(0x171717),
    padding: .px(16),
    borderRadius: .px(8),
  ),
)
```

支持 Dart、Java、Kotlin、JavaScript、TypeScript、Python、HTML、CSS、SQL、JSON、YAML、Bash、PowerShell、C、C++ 和 CSV 等格式。

- [Text 源码](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/text.dart)
- [代码高亮机制](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/highlight_text.dart)

## 4. 布局组件

布局组件用于决定其他 Block 对象在页面中的排列方式。

这些组件定义在 `Layout` 类中，主要基于 CSS Flexbox 和 Grid 特性实现。

| Block | 说明 |
|---|---|
| `.row()` | 水平排列组件。 |
| `.column()` | 垂直排列组件。 |
| `.stack()` | 将组件叠加放置。 |
| `.positioned()` | 指定组件的绝对定位。 |
| `.wrap()` | 当空间不足时将组件换行排列。 |
| `.grid()` | 根据指定列数创建网格布局。 |
| `.center()` | 将组件水平和垂直居中。 |
| `.spacer()` | 创建弹性空白间距。 |
| `.sizedBox()` | 创建具有固定尺寸的区域。 |

### Row 与 Column

```dart
Block.column(
  gap: .px(16),
  contents: [
    .h1('用户资料'),
    .row(
      gap: .px(8),
      contents: [
        .image('/assets/profile.png', width: 48),
        .strong('JeaFriday'),
        .spacer(),
        .button(text: '编辑'),
      ],
    ),
  ],
)
```

在 `Row` 和 `Column` 中最常遇到的参数如下。

| 参数 | 说明 |
|---|---|
| `mainAlignment` | 指定主轴方向上的对齐方式。 |
| `crossAlignment` | 指定交叉轴方向上的对齐方式。 |
| `gap` | 指定组件之间的间距。 |
| `scrollable` | 启用主轴方向上的滚动。 |
| `isExpanded` | 使组件在弹性布局中填充可用空间。 |

对于 `Row`，主轴是水平方向；对于 `Column`，主轴是垂直方向。这一点会直接影响对齐参数的行为表现。

### Grid

```dart
Block.grid(
  columns: 3,
  gap: .px(12),
  contents: [
    .p('第一'),
    .p('第二'),
    .p('第三'),
    .p('第四'),
    .p('第五'),
    .p('第六'),
  ],
)
```

该示例会创建一个三列布局。

```text
┌───────────┬───────────┬───────────┐
│ 第一      │ 第二      │ 第三      │
├───────────┼───────────┼───────────┤
│ 第四      │ 第五      │ 第六      │
└───────────┴───────────┴───────────┘
```

### Stack 与 Positioned

```dart
Block.stack(
  contents: [
    .image('/assets/product.png', width: 300),
    .positioned(
      top: 10,
      right: 10,
      content: .strong('新品'),
    ),
  ],
)
```

`Stack` 会将子组件放置在同一个 CSS Grid 区域中。而 `Positioned` 则会修改传入组件的 CSS 定位属性。

将这两个组件配合使用，可以在图片上方叠加标签、按钮或说明文字。

### content 与 contents 的区别

在 Tutisella! 中，这两个参数代表不同的数据类型。

```dart
Block.center(
  content: .p('单个组件'),
)
```

```dart
Block.column(
  contents: [
    .p('第一个组件'),
    .p('第二个组件'),
  ],
)
```

`content` 接收单个 Block，而 `contents` 接收一个 `List<Block>`。

[查看源码 | Layout](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/layout.dart)

## 5. 按钮组件

按钮组件定义在 `Button` 类中。

| Block | 说明 |
|---|---|
| `.button()` | 创建通用、可自定义的按钮。 |
| `.normal()` | 创建标准按钮。 |
| `.submit()` | 触发表单提交操作。 |
| `.reset()` | 将表单元素重置为初始值。 |

```dart
Block.button(
  text: '保存',
  onClick: (details) {
    showSuccessToast('已保存。');
  },
)
```

你也可以在按钮内部使用其他组件。

```dart
Block.button(
  contents: [
    .row(
      gap: .px(8),
      contents: [
        .icon(Icons.user, size: 20),
        .span('我的资料'),
      ],
    ),
  ],
  onClick: (_) {
    Navigator.goPage('/profile');
  },
)
```

`.button()` 方法的默认 HTML 类型为 `button`。因此，将其放入表单中时，不会自动触发表单提交。

[查看源码 | Button](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/button.dart)

## 6. 输入组件

输入组件用于从用户处获取各种类型的数据。

| Block | 用途 |
|---|---|
| `.input()` | 直接指定 HTML 输入类型 |
| `.inputText()` | 单行文本 |
| `.password()` | 密码输入 |
| `.email()` | 电子邮箱地址 |
| `.number()` | 数值输入 |
| `.checkbox()` | 复选框 |
| `.radio()` | 从一组选项中进行单选 |
| `.range()` | 通过滑块选择数值 |
| `.file()` | 文件选择 |
| `.date()` | 日期选择 |
| `.color()` | 颜色选择 |
| `.hidden()` | 隐藏的表单字段 |
| `.textarea()` | 多行文本 |
| `.select()` | 下拉选择列表 |
| `.option()` | 下拉列表中的选项 |
| `.optionGroup()` | 对选项进行分组 |

### 文本输入

```dart
Block.inputText(
  id: 'username',
  name: 'username',
  placeholder: '您的用户名',
  maxLength: 32,
  isRequired: true,
  onInput: (details) {
    print(details.value);
  },
)
```

之后也可以通过 ID 读取用户输入的值。

```dart
final username = State('username').getValue();
```

### 选择列表

```dart
Block.select(
  id: 'language',
  contents: [
    .option('Türkçe', value: 'tr'),
    .option('English', value: 'en'),
    .option('Deutsch', value: 'de'),
  ],
  onChange: (details) {
    print(details.value);
  },
)
```

### 复选框

```dart
Block.checkbox(
  id: 'agreement',
  checked: false,
  onChange: (details) {
    print(details.checked);
  },
)
```

文本输入框的值可以通过 `details.value` 读取，而可勾选元素的状态则可以通过 `details.checked` 读取。

输入组件在浏览器端执行的校验能够提升用户体验。发送到服务端的数据仍需在服务端再次进行校验。

[查看源码 | Input](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/input.dart)

## 7. 表单组件

表单用于将彼此相关的用户输入组织成一个逻辑整体。

| Block | 对应的 HTML 标签 | 说明 |
|---|---|---|
| `.form()` | `form` | 创建表单。 |
| `.fieldset()` | `fieldset` | 将相关字段分组。 |
| `.legend()` | `legend` | 为字段组添加标题。 |
| `.formLabel()` | `label` | 将说明性标签绑定到输入元素。 |
| `.output()` | `output` | 显示某个操作的结果。 |

让我们创建一个简单的图书搜索表单。

```dart
Block.form(
  onSubmit: (details) {
    details.preventDefault();

    final name = State('book-name').getValue();

    if (name == null || name.trim().isEmpty) {
      showWarningToast('请输入书名。');
      return;
    }

    State('result').setText('搜索的图书：$name');
  },
  contents: [
    .column(
      gap: .px(12),
      contents: [
        .formLabel(
          '书名',
          forId: 'book-name',
        ),
        .inputText(
          id: 'book-name',
          isRequired: true,
        ),
        .submit('搜索'),
        .p('', id: 'result'),
      ],
    ),
  ],
)
```

`details.preventDefault()` 会阻止浏览器的默认表单提交行为，从而让我们可以通过 Dart 来处理表单数据。

`formLabel` 中的 `forId` 参数会在标签和对应的输入字段之间建立语义关联。这种关联对于使用键盘和屏幕阅读器的访问者非常重要。

[查看源码 | Form](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/form.dart)

## 8. 媒体组件

Tutisella! 通过 `Media` 类管理图片、音频、视频以及矢量图形。

| Block | 用途 |
|---|---|
| `.icon()` | 内置矢量图标 |
| `.image()` | 图片 |
| `.video()` | 视频播放器 |
| `.audio()` | 音频播放器 |
| `.source()` | 备选媒体源 |
| `.track()` | 字幕和文本轨道 |
| `.picture()` | 适配不同条件的图片源 |
| `.iframe()` | 外部 HTML 文档 |
| `.canvas()` | 编程绘图区域 |
| `.svg()` | 矢量图形 |
| `.svgPath()` | SVG 绘图路径 |

### 使用图片

```dart
Block.image(
  Assets.get('images/book.png'),
  alt: '图书封面',
  width: 240,
  lazy: true,
  decoration: Decoration(
    borderRadius: .px(12),
  ),
)
```

`alt` 参数提供图片的替代文本说明。`lazy` 属性允许浏览器延迟加载图片。

### 使用图标

```dart
Block.icon(
  Icons.user,
  size: 32,
  color: Colors.turquoise,
  label: '用户资料',
)
```

Tutisella! 的内置图标会作为 SVG 组件生成。你可以通过 `IconWeight` 选择支持的不同图标粗细。

### 使用视频

```dart
Block.video(
  controls: true,
  contents: [
    .source(
      Assets.get('videos/example.mp4'),
      type: 'video/mp4',
    ),
    .track(
      Assets.get('videos/subtitles.vtt'),
      lang: 'tr',
      label: 'Türkçe',
    ),
  ],
)
```

- [Media 源码](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/media.dart)
- [图标系统](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/icons/icon.dart)
- [内置图标列表](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/icons/icons.dart)

## 9. 列表组件

HTML 中有用于创建有序列表、无序列表和描述列表的不同元素。Tutisella! 通过 `ListView` 类提供这些元素。

| Block | 对应的 HTML 标签 |
|---|---|
| `.ordered()` | `ol` |
| `.unordered()` | `ul` |
| `.item()` | `li` |
| `.description()` | `dl` |
| `.term()` | `dt` |
| `.definition()` | `dd` |

### 有序列表

```dart
Block.ordered(
  contents: [
    .item(text: '完成 Dart SDK 的安装。'),
    .item(text: '创建一个新项目。'),
    .item(text: '添加 Tutisella 依赖包。'),
  ],
)
```

### 动态列表

利用 Dart 的集合构造语法，你可以直接将数据列表转换为界面组件。

```dart
final languages = [
  'Dart',
  'Java',
  'Kotlin',
  'Python',
];

final list = Block.unordered(
  contents: [
    for (final language in languages)
      .item(text: language),
  ],
);
```

### 描述列表

```dart
Block.description(
  contents: [
    .term('Page'),
    .definition('表示一个网页。'),
    .term('Block'),
    .definition('表示一个界面组件。'),
  ],
)
```

[查看源码 | ListView](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/list_view.dart)

## 10. 表格组件

表格用于展示具有行和列关系的数据。

| Block | 对应的 HTML 标签 | 作用 |
|---|---|---|
| `.table()` | `table` | 创建表格。 |
| `.tableHead()` | `thead` | 创建表头部分。 |
| `.tableBody()` | `tbody` | 创建数据主体部分。 |
| `.tableFoot()` | `tfoot` | 创建表尾部分。 |
| `.tableRow()` | `tr` | 创建行。 |
| `.tableCell()` | `td` | 创建数据单元格。 |
| `.tableHeader()` | `th` | 创建表头单元格。 |

```dart
Block.table(
  caption: '图书列表',
  headers: [
    .tableRow(
      contents: [
        .tableHeader(text: '书名', scope: 'col'),
        .tableHeader(text: '作者', scope: 'col'),
      ],
    ),
  ],
  rows: [
    .tableRow(
      contents: [
        .tableCell(text: 'Çalıkuşu'),
        .tableCell(text: 'Reşat Nuri Güntekin'),
      ],
    ),
    .tableRow(
      contents: [
        .tableCell(text: 'İnce Memed'),
        .tableCell(text: 'Yaşar Kemal'),
      ],
    ),
  ],
)
```

生成的表格将显示以下数据。

| 书名 | 作者 |
|---|---|
| Çalıkuşu | Reşat Nuri Güntekin |
| İnce Memed | Yaşar Kemal |

`Block.table()` 方法会使用 `headers`、`rows` 和 `footer` 参数自动生成对应的 HTML 部分。

你可以使用 `colSpan` 和 `rowSpan` 属性来合并单元格。

[查看源码 | Table](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/table.dart)

## 11. 导航组件

导航组件用于帮助用户访问不同页面以及下载文件。

| Block | 说明 |
|---|---|
| `.link()` | 创建超链接。 |
| `.nav()` | 对导航链接进行分组。 |
| `.download()` | 创建文件下载链接。 |

```dart
Block.nav(
  label: '主菜单',
  contents: [
    .row(
      gap: .px(16),
      contents: [
        .link('/', text: '首页'),
        .link('/books', text: '图书'),
        .link('/about', text: '关于我们'),
      ],
    ),
  ],
)
```

`Block.link()` 会生成真正的 HTML `a` 元素。符合条件的链接可以由 Tutisella! 的客户端导航系统接管处理。

当你希望使用浏览器默认的跳转行为时，可以启用 `native` 参数。

```dart
Block.link(
  'https://dart.dev',
  text: 'Dart 文档',
  target: '_blank',
  native: true,
)
```

创建文件下载链接：

```dart
Block.download(
  Assets.get('documents/guide.pdf'),
  text: '下载指南',
  fileName: 'guide.pdf',
)
```

[查看源码 | Navigation](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/navigation.dart)

## 12. Markdown 组件

Tutisella! 可以直接将 Markdown 格式的文本转换为 Block 树。

```dart
Block.markdown('''
# Tutisella!

这是一个 **Markdown** 示例。

- 第一项
- 第二项
- 第三项
''')
```

处理 Markdown 内容时会依次执行以下步骤。

1. Markdown 解析器读取文本。
2. 解析标题、段落、列表和其他内容。
3. 将受支持的元素转换为 Block 对象。
4. 检查链接和图片地址。
5. 对指定了语言信息的代码块应用语法高亮。

Markdown 支持借助了 GitHub Flavored Markdown 扩展。Tutisella! 会将解析出的元素限制在自身支持的标签范围内。

你也可以使用 `Assets.readFile()` 读取 Markdown 文件。

```dart
final content = await Assets.readFile(
  'docs/introduction.md',
);
```

然后可以将获取到的文本渲染到界面上。

```dart
Block.markdown(content)
```

由于读取文件是异步操作，不应在同步执行的 `Page.builder` 内部直接调用此操作。

[查看源码 | Markdown 机制](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/block.dart#L221-L327)

## 13. 动画组件

Tutisella! 提供了带动画的 Block 方法，用于在状态变化期间为组件的视觉属性创建过渡效果。

| Block | 控制的属性 |
|---|---|
| `.animatedOpacity()` | 不透明度 |
| `.animatedScale()` | 缩放 |
| `.animatedRotation()` | 旋转 |
| `.animatedSlide()` | 水平和垂直位移 |
| `.animatedPadding()` | 内边距 |
| `.animatedContainer()` | 多个视觉属性 |
| `.animatedPositioned()` | 位置和尺寸 |
| `.animatedAlign()` | 对齐方式 |
| `.animatedSwitcher()` | 内容切换 |
| `.animatedSize()` | 随内容变化的尺寸过渡 |
| `.animatedCrossFade()` | 两个组件之间的透明度交叉渐变 |

让我们创建一个简单的透明度动画。

```dart
bool visible = true;

Block animationExample() {
  return .column(
    gap: .px(12),
    contents: [
      .animatedOpacity(
        opacity: visible ? 1.0 : 0.0,
        content: .h2('你好，世界！'),
      ),
      .button(
        text: '切换可见性',
        onClick: (_) {
          visible = !visible;
          setState();
        },
      ),
    ],
  );
}
```

当 `visible` 变量更新时，`setState()` 会重新计算界面。透明度发生变化的组件会根据定义的过渡属性播放动画。

动画的持续时间和过渡行为可以通过 `Motion` 类进行配置。

- [AnimatedBlocks 源码](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/animated_blocks.dart)
- [Motion 源码](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/motion.dart)

## 14. 游戏画布

Tutisella! 提供了专用的游戏画布，用于开发二维游戏和实时绘图。

```dart
Block.gameSurface(
  id: 'game',
  width: 800,
  height: 600,
)
```

该组件会创建一个带有游戏引擎可识别的特殊属性的 HTML Canvas 元素。

游戏循环通过 `startGame()` 函数启动。

```dart
startGame(
  'game',
  update: (game, delta) {
    // 更新游戏状态。
  },
  draw: (game) {
    game.canvas.clear('#171717');

    game.canvas.circle(
      400,
      300,
      40,
      color: '#40E0D0',
    );
  },
);
```

`update` 函数负责处理游戏逻辑，`draw` 函数负责处理绘制操作。你可以在游戏画布创建之后调用该函数，例如在 `pageStarted` 中调用。

[查看源码 | GameSurface](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_surface.dart)

## 15. Block 是如何转换为 HTML 的？

Tutisella! 界面构建机制的核心在于 `toHTML()` 方法。

```dart
final block = Block.p(
  'Dart & HTML',
  id: 'example',
);

print(block.toHTML());
```

生成的输出如下。

```html
<p id="example" data-tutisella-id="0">Dart &amp; HTML</p>
```

这里有几个需要注意的重要处理步骤。

### 生成 ID

当组件未指定 ID 时，Tutisella! 会根据该组件在树中的位置自动生成一个 ID。

```dart
Block.column(
  contents: [
    .h1('标题'),
    .p('说明'),
    .button(text: '保存'),
  ],
)
```

假设该结构为第一个顶层组件，则自动生成的 ID 如下。

```text
tutisella-auto-0
├── tutisella-auto-0-0
├── tutisella-auto-0-1
└── tutisella-auto-0-2
```

`data-tutisella-id` 属性表示组件在树中的位置。框架在将事件监听器与对应的 HTML 元素关联时会使用此信息。

当组件的顺序发生变化时，自动生成的 ID 也可能随之改变。对于需要使用 `State` 进行管理的组件，应当自行指定唯一且固定的 ID。

### 文本处理

当在文本内容中使用了在 HTML 中具有特殊含义的字符时，它们会被转义为对应的 HTML 字符实体。

例如：

```dart
Block.p('<strong>你好</strong>')
```

这种写法会直接向用户显示 HTML 标签文本。要创建粗体文本，应当使用相应的组件。

```dart
Block.strong('你好')
```

此外，对于包含换行符、制表符或连续空格的文本，Tutisella! 会在需要时自动添加 `white-space: pre-wrap` 样式。

### 生成子组件

如果一个 Block 内部包含其他 Block 对象，则会依次调用每一个子组件的 `toHTML()` 方法。

源码中的实现方式如下。

```dart
String content = "";

for (int i = 0; i < (contents?.length ?? 0); i++) {
  content += contents![i].toHTML(path: "$path-$i");
}
```

这一过程会持续进行，直到所有子组件都被构建完成。

如果向 `img`、`input`、`br` 和 `source` 等不接受内容的 HTML 元素传入了文本或子组件，框架会发出警告并忽略相应内容。

[查看源码 | Block.toHTML()](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/block.dart#L66-L185)

## 16. 复制与转换 Block 对象

`Block` 类提供了多种方法，用于基于现有组件创建新组件，以及将组件数据表示为不同格式。

### copyWith()

通过修改现有 Block 对象的特定属性来创建一个新的 Block。

```dart
final original = Block.p(
  '第一段文本',
  decoration: Decoration(
    color: Colors.white,
    fontSize: .px(16),
  ),
);

final modified = original.copyWith(
  text: '第二段文本',
);
```

`original` 对象的文本不会发生变化。而 `modified` 对象则在保留相同外观属性的同时使用新的文本。

### toMap()

将 Block 对象中受支持的属性转换为 `Map<String, dynamic>` 结构。

```dart
final block = Block.h1(
  '你好',
  id: 'title',
);

final map = block.toMap();
```

得到的数据为：

```json
{
  "tag": "h1",
  "id": "title",
  "text": "你好"
}
```

### toJson()

将 `toMap()` 生成的数据转换为 JSON 格式的 String。

```dart
final json = block.toJson();
```

事件函数等可执行的 Dart 代码不会被包含在此转换中。因此，JSON 输出不会保存组件的全部运行时行为。

## 17. Block 与状态管理之间的关系

当你创建一个 Block 时，实际上是在定义界面应该呈现的样子。而在浏览器中显示的组件，则是根据该定义创建的 DOM 元素。

Tutisella! 通过响应式状态管理来维护这两种结构之间的关系。

例如，让我们创建一个可复用的图书卡片。

```dart
Block bookCard(
  String id,
  String title,
  String author,
) {
  return Block(
    tag: 'article',
    id: 'book-$id',
    decoration: Decoration(
      padding: .px(16),
    ),
    contents: [
      .h2(title),
      .p(
        '尚未显示作者。',
        id: 'author-$id',
      ),
      .button(
        text: '显示作者',
        onClick: (_) {
          State('author-$id').setText(author);
        },
      ),
    ],
  );
}
```

让我们在页面中使用这个组件。

```dart
Page(
  path: '/',
  builder: (_) => [
    .h1('我的书架'),

    bookCard(
      '42',
      'Çalıkuşu',
      'Reşat Nuri Güntekin',
    ),

    bookCard(
      '57',
      'İnce Memed',
      'Yaşar Kemal',
    ),
  ],
)
```

虽然每个图书卡片都是由同一个函数创建的，但它们拥有不同的 ID。当用户点击第一个卡片的按钮时，只有 ID 为 `author-42` 的组件文本会被更新。

整体工作流程如下。

```text
Block 定义
       │
       ▼
生成 HTML
       │
       ▼
浏览器 DOM 树
       │
       ▼
绑定事件监听器
       │
       ▼
用户交互
       │
       ├── setState()
       │     └── 重新计算页面树
       │
       └── State(id)
             └── 更新对应组件
                      │
                      ▼
                   DOM 更新
```

调用 `setState()` 时，页面的 Block 树会被重新计算并与当前的 DOM 进行比较。而通过 `State(id)` 进行的变更，则只会作用于对应的组件并在需要时处理其子组件。

这种差异在决定使用哪种状态管理方式时非常重要，尤其是在包含大量组件的页面中。

你可以从以下文件中查看相关机制的源码。

- [响应式界面与 DOM 更新系统](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart)
- [基于 Block 执行的状态操作](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/state_operations.dart)
- [输入字段的状态管理](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/input_state.dart)
