# 主题

在 Web 应用中，如果为每个标题、每个按钮和每张卡片逐一重复编写相同的颜色和字体，不仅繁琐，还会让维护变得困难。每当你想修改颜色时，就不得不更新数十个文件。

Tutisella! 通过 `TutisellaTheme` 类解决了这个问题。你可以在一个地方统一管理页面的背景色、主色调、字体、深色或浅色模式，以及所有基础区块的通用外观。

## 1. 创建主题并应用到页面

最基本的方式是定义一个主题，并通过 `theme` 参数将其传递给页面。

```dart
import 'package:tutisella/tutisella.dart';

final theme = TutisellaTheme(
  background: Color(0x0A0A0A),
  primary: Colors.turquoise,
  onPrimary: Color(0x171717),
  surface: Color(0x171717),
  secondSurface: Color(0x262626),
  textColor: Color(0xFAFAFA),
  secondaryTextColor: Color(0xA1A1A1),
  colorScheme: .dark,
);
```

接着，你可以在任意需要的地方使用这个主题。

```dart
Page(
  path: '/',
  theme: theme,
  builder: (_) => [
    .h1('首页'),
    .p('主题颜色会自动应用。'),
    .button(text: '继续'),
  ],
)
```

你可以将主题定义在公共文件中或 `app.dart` 里，然后传递给所有页面。这样只需修改一处颜色，就能应用到整个应用。

## 2. 颜色参数

`TutisellaTheme` 提供了八个用于构建应用配色方案的基础颜色参数。

| 参数 | 类型 | 说明 |
|---|---|---|
| `background` | `Color?` | 页面背景颜色。 |
| `primary` | `Color?` | 主强调色。用于按钮和链接。 |
| `onPrimary` | `Color?` | 主强调色上的文本颜色。 |
| `surface` | `Color?` | 卡片、弹窗和通知的背景颜色。 |
| `secondSurface` | `Color?` | 次级区域、代码块和高亮行的背景颜色。 |
| `textColor` | `Color?` | 主文本颜色。 |
| `secondaryTextColor` | `Color?` | 辅助文本和占位符颜色。 |
| `borderColor` | `Color?` | 边框和分隔线颜色。 |

这些值会作为 CSS 变量添加到页面中。如果你不传入任何值，Tutisella! 会使用同时适配浅色和深色模式的默认值。

| 参数 | 生成的 CSS 变量 |
|---|---|
| `background` | `--tutisella-background` |
| `primary` | `--tutisella-primary` |
| `onPrimary` | `--tutisella-on-primary` |
| `surface` | `--tutisella-surface` |
| `secondSurface` | `--tutisella-second-surface` |
| `textColor` | `--tutisella-text` |
| `secondaryTextColor` | `--tutisella-secondary-text` |
| `borderColor` | `--tutisella-border` |

如果需要，你也可以在自定义的 `Decoration` 中直接使用这些变量。

## 3. 深色与浅色模式

Tutisella! 中有两个用于管理浅色和深色模式的设置：`TutisellaTheme` 中的 `colorScheme` 和 `Page` 中的 `isDarkTheme`。

### ColorScheme

`colorScheme` 用于告知浏览器和默认配色方案页面将采用哪种色彩模式运行。

| 值 | 说明 |
|---|---|
| `.dark` | 强制使用深色模式。默认启用。 |
| `.light` | 强制使用浅色模式。 |
| `.lightDark` | 根据用户操作系统的偏好设置自动切换。 |
| `.normal` | 使用浏览器的默认行为。 |
| `.onlyLight` | 仅应用浅色模式。 |
| `.onlyDark` | 仅应用深色模式。 |

### isDarkTheme

`Page` 类中的 `isDarkTheme` 参数默认值为 `true`。当页面被标记为深色模式时，HTML 文档的 `head` 部分会添加面向浏览器和深色模式扩展的相关元数据。

如果你正在构建浅色主题，应当同时更新 `colorScheme` 和 `isDarkTheme` 这两项设置。

```dart
final lightTheme = TutisellaTheme(
  background: Color(0xFFFFFF),
  primary: Color(0x111111),
  onPrimary: Color(0xFFFFFF),
  surface: Color(0xF5F5F5),
  textColor: Color(0x111111),
  secondaryTextColor: Color(0x666666),
  borderColor: Color(0xE5E5E5),
  colorScheme: .light,
);

Page(
  path: '/',
  isDarkTheme: false,
  theme: lightTheme,
  builder: (_) => [
    .h1('浅色主题'),
    .p('页面将以浅色配色方案显示。'),
  ],
)
```

为了适配用户的系统偏好设置，你可以传入 `colorScheme: .lightDark`，无需指定颜色即可直接使用 Tutisella! 内置的浅色/深色色彩过渡方案。

## 4. 字体

Tutisella! 默认内置提供了 `Geist Sans`、`Geist Mono` 和 `Poppins` 字体，无需引入外部地址。

要更改页面的全局字体，可以使用 `fontFamily` 参数。

```dart
final theme = TutisellaTheme(
  fontFamily: .sansSerif,
);
```

如果你想指定自定义字体名称，可以使用 `FontFamily.named`。若要同时定义多个带回退选项的字体，可以使用 `FontFamily.fallbacks`。

```dart
final theme = TutisellaTheme(
  fontFamily: .fallbacks([
    .named('Ubuntu Mono'),
    .monospace,
  ]),
);
```

如果你要使用系统中未安装的字体，别忘了通过 `imports` 将其加载到页面中。

```dart
Page(
  path: '/',
  imports: [
    Import.googleFont('Ubuntu Mono', weights: [400, 700]),
  ],
  theme: TutisellaTheme(
    fontFamily: .fallbacks([
      .named('Ubuntu Mono'),
      .monospace,
    ]),
  ),
  builder: (_) => [
    .h1('自定义字体'),
  ],
)
```

要加载本地字体文件，可以使用 `Import.localFont('字体名称', 'fonts/font.woff2')`。

### 预设 FontFamily 值

| 值 | 对应字体 |
|---|---|
| `FontFamily.systemUi` | 操作系统默认字体 |
| `FontFamily.sansSerif` | 通用无衬线字体 |
| `FontFamily.serif` | 衬线字体 |
| `FontFamily.monospace` | 等宽字体 |
| `FontFamily.uiSansSerif` | 界面无衬线字体 |
| `FontFamily.uiSerif` | 界面衬线字体 |
| `FontFamily.uiMonospace` | 界面等宽字体 |
| `FontFamily.uiRounded` | 圆角界面字体 |

## 5. 批量设置区块样式

除了颜色之外，你还可以直接在 `TutisellaTheme` 中分别为所有标题、所有按钮或所有输入框自定义外观。

```dart
final theme = TutisellaTheme(
  primary: Colors.turquoise,
  onPrimary: Color(0x0A0A0A),
  h1: Decoration(
    fontSize: .px(40),
    letterSpacing: .px(-1),
  ),
  button: Decoration(
    borderRadius: .px(10),
    padding: .symmetric(vertical: 10, horizontal: 20),
  ),
  input: Decoration(
    borderRadius: .px(8),
  ),
);
```

在这里设置的样式会通过低优先级选择器应用。也就是说，当你为某个区块单独指定 `decoration` 参数时，该区块自身的样式始终会覆盖主题样式。

### 可自定义字段

| 类别 | 参数 |
|---|---|
| 通用 | `body`, `text` |
| 文本 | `h1`, `h2`, `h3`, `h4`, `h5`, `h6`, `paragraph` |
| 媒体 | `image`, `video`, `audio` |
| 表单与交互 | `button`, `input`, `checkbox`, `radio`, `range`, `select`, `textarea`, `form`, `label` |
| 表格 | `table`, `tableHeader`, `tableRow`, `tableCell` |
| 导航与列表 | `link`, `navigation`, `list`, `listItem` |
| 弹窗与卡片 | `dialog`, `modal`, `toast`, `popup`, `card` |

### 自定义 CSS 规则（cssRules）

在预设字段无法满足需求时，你可以使用 `cssRules` 映射为类名或选择器编写样式规则。

```dart
final theme = TutisellaTheme(
  cssRules: {
    '.ozel-kart': Decoration(
      backgroundColor: Color(0x1E1E1E),
      padding: .px(16),
      borderRadius: .px(12),
    ),
    '.ozel-kart:hover': Decoration(
      borderColor: Colors.turquoise,
    ),
  },
);
```

### 关闭默认样式（useDefaults）

Tutisella! 默认会为 `button`、`input`、`h1`、`p` 和弹窗类加载一套现代化的基础样式包及默认字体。如果你想完全从零搭建自己的 CSS 结构，可以传入 `useDefaults: false`。

```dart
final rawTheme = TutisellaTheme(
  useDefaults: false,
);
```

当 `useDefaults: false` 时，默认字体和预设组件样式不会被添加到页面中，系统仅会生成你定义的颜色变量、组件样式和 `cssRules`。

## 6. 选择器主题与文本

如果你使用了日期、时间、颜色或数值选择器，也可以将它们的外观和语言设置绑定到主题中。

```dart
final theme = TutisellaTheme(
  pickerTheme: PickerTheme(
    primaryColor: Colors.turquoise,
    borderRadius: 12,
  ),
  pickerTexts: PickerTexts(
    cancel: '取消',
    confirm: '选择',
  ),
  pickerSettings: PickerSettings(
    language: 'tr',
    mondayFirst: true,
    use24HourFormat: true,
  ),
);
```

| 参数 | 类型 | 说明 |
|---|---|---|
| `pickerTheme` | `PickerTheme` | 定义选择器的颜色、字体和圆角半径。 |
| `pickerTexts` | `PickerTexts` | 自定义取消、确认、月份和星期名称等文本。 |
| `pickerSettings` | `PickerSettings` | 设置语言、24 小时制、每周起始日以及日期顺序。 |

## 7. 常见错误

**我设置了浅色主题，但表单字段或滚动条仍然是深色的。**
请确保同时在 `Page` 中设置 `isDarkTheme: false`，并在 `TutisellaTheme` 中设置 `colorScheme: .light`。

**自定义字体无法加载。**
`FontFamily.named` 仅用于告诉浏览器要查找哪个字体。如果该字体不是内置字体，别忘了通过 `Import.googleFont(...)` 或 `Import.localFont(...)` 将其添加到页面中。

**我修改了主题中的按钮颜色，但我的按钮没有变化。**
如果你在按钮自身的 `decoration` 参数中定义了 `backgroundColor`，该颜色会覆盖主题中的样式。请移除区块上的自定义背景色，以使全局样式生效。

**我在每个页面都要重复编写一遍主题。**
只需定义一个 `TutisellaTheme` 对象或 getter，并在所有页面的 `theme` 参数中传入同一个对象即可。

## 总结

| 需求 | 使用方法 |
|---|---|
| 设置应用颜色 | `background`, `primary`, `surface`, `textColor` |
| 选择深色或浅色模式 | `colorScheme` 和 `Page.isDarkTheme` |
| 更改字体 | `fontFamily` 以及必要时使用 `Page.imports` |
| 设置所有标题或按钮的样式 | `h1`、`button`、`input` 等 `Decoration` 字段 |
| 编写自定义选择器规则 | `cssRules` |
| 禁用内置样式 | `useDefaults: false` |
| 让选择器适配主题 | `pickerTheme`, `pickerTexts`, `pickerSettings` |
