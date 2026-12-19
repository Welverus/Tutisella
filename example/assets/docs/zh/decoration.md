# 样式与 Decoration

页面或区块不仅在于它展示了什么，在屏幕上的呈现效果同样重要。为每个元素编写原始 CSS 字符串既容易出现拼写错误，又会丧失类型检查。

为此，Tutisella! 提供了强类型且可预测的 `Decoration` 类。从宽度、阴影到颜色、滚动条，所有 CSS 属性都可以直接在 Dart 中编写，并获得自动补全支持。

## 1. 如何应用 Decoration？

`Decoration` 既可用于 `Page` 类，也可用于所有 `Block` 组件。

```dart
Block.column(
  decoration: Decoration(
    width: .px(360),
    padding: .px(20),
    backgroundColor: Color(0x171717),
    border: .of(width: 1, color: Color(0x262626)),
    borderRadius: .px(12),
  ),
  contents: [
    .h2('精选卡片'),
    .p('所有样式属性均以强类型方式定义。'),
  ],
)
```

> 使用点语法简写（`.px`、`.of`、`.center`）时，Dart 会根据参数自动推断所需的 CSS 类型。

### 基本样式方法

| 方法 | 返回值 | 说明 |
|---|---|---|
| `copyWith(...)` | `Decoration` | 修改指定字段并生成一个新副本。 |
| `merge(other)` | `Decoration` | 合并两个 `Decoration` 对象，并更新冲突的原始规则。 |
| `toMap()` | `Map<String, String>` | 将生成的 CSS 属性以键值对映射表形式返回。 |
| `toCss()` | `String` | 为行内 `style` 属性生成合并后的 CSS 字符串。 |

## 2. 尺寸与间距单位

宽度、高度、边距和字号等所有字段都拥有各自的类型化值类，并提供统一的尺寸构造函数。

```dart
Decoration(
  width: .percent(100),
  maxWidth: .px(960),
  minHeight: .vh(60),
  padding: .symmetric(vertical: 16, horizontal: 24),
  margin: .only(top: 12, bottom: 24),
  gap: .rem(1.5),
)
```

### 支持的主要单位

| 构造函数 | CSS 对应值 | 使用场景 |
|---|---|---|
| `.px(16)` | `16px` | 固定像素尺寸 |
| `.pxResponsive(...)` | `16px` | 根据设备自适应的像素尺寸 |
| `.percent(50)` | `50%` | 相对于容器的百分比 |
| `.vw(80)` / `.vh(100)` | `80vw` / `100vh` | 视口宽度与高度 |
| `.dvw(100)` / `.dvh(100)` | `100dvw` / `100dvh` | 动态移动端视口单位 |
| `.em(1.2)` / `.rem(1)` | `1.2em` / `1rem` | 相对于字体大小的尺寸 |
| `.ch(60)` / `.pt(12)` | `60ch` / `12pt` | 字符宽度与磅值单位 |

在 `Margin` 和 `Padding` 等四方向字段中，还提供 `.symmetric(vertical: ..., horizontal: ...)` 和 `.only(top: ..., right: ..., bottom: ..., left: ...)` 快捷方式。

## 3. 颜色（Color 与 Colors）

`Color` 类可直接兼容背景、文本、边框、阴影和线条等所有接受颜色的属性。

```dart
Decoration(
  color: Colors.turquoise,
  backgroundColor: Color(0x0A0A0A),
  borderColor: Color.rgba(255, 255, 255, 0.12),
)
```

### 创建 Color 的方式

| 用法 | 说明 |
|---|---|
| `Color(0x0A0A0A)` | 从 24 位整数十六进制值生成颜色。 |
| `Color.fromHex('#00D2D3')` | 解析字符串形式的十六进制颜色代码（3、4、6 或 8 位）。 |
| `Color.rgb(0, 210, 211)` | 使用红、绿、蓝通道值（0 到 255 之间）生成颜色。 |
| `Color.rgba(0, 210, 211, 0.5)` | 添加透明度（`0.0` 到 `1.0`）创建颜色。 |
| `Color.fromARGB(255, 0, 210, 211)` | 使用带 Alpha 通道的经典 0-255 整数格式。 |
| `Color.hsl(180, 100, 41)` | 使用色相、饱和度和亮度值生成颜色。 |
| `Colors.turquoise` | 从标准命名 CSS 颜色常量中选择。 |

> 传入无效的十六进制代码或超出范围的通道值时，Tutisella! 不会抛出异常，而是记录警告日志并安全返回 `Colors.transparent`。

## 4. 渐变（Gradient）

要在背景或文本上创建多色过渡效果，可使用 `gradient` 参数。

```dart
Decoration(
  gradient: Gradient.linear(
    [Colors.turquoise, Color(0x3B82F6)],
    angle: 135,
  ),
)
```

| 构造函数 | 说明 |
|---|---|
| `Gradient.linear(colors, {angle = 180})` | 按给定角度创建线性颜色渐变。 |
| `Gradient.radial(colors)` | 创建由中心向外的径向颜色渐变。 |
| `Gradient.conic(colors, {angle = 0})` | 创建顺时针角度的锥形渐变。 |

`Gradient` 至少需要两种颜色。若只提供单色或列表为空，会发出警告并禁用渐变。应用于图片（`img`）上时，它将作为滤镜层生效，并可通过 `imageOpacity` 调整强度。

## 5. 边框、阴影、模糊与动效

卡片、弹窗和交互按钮中常用的复合属性同样具有类型支持。

```dart
Decoration(
  border: .of(width: 2, style: .solid, color: Colors.turquoise),
  borderRadius: .px(16),
  boxShadow: .combine([
    .offset(x: 0, y: 12, blur: 28, color: Color.rgba(0, 0, 0, 0.35)),
  ]),
  backdropFilter: .blur(12),
  transform: .rotate(-2),
  transition: .seconds(0.25),
)
```

| 属性 | 常用辅助方法 | 说明 |
|---|---|---|
| `border` | `Border.of(width:, style:, color:)` | 在单行中设置宽度、线条样式与颜色。 |
| `boxShadow` | `BoxShadow.offset(...)` / `.combine([...])` | 定义单个或多个盒阴影。 |
| `backdropFilter` | `BackdropFilter.blur(10)` | 模糊背景或调整亮度。 |
| `transform` | `Transform.rotate`、`.translateX`、`.translateY` | 旋转或平移元素。 |
| `transition` | `Transition.seconds(0.2)` / `.easeInOut` | 在状态变化时提供平滑过渡。 |

## 6. 自定义滚动条（ScrollBar）

你可以通过 `scrollBar` 隐藏页面或可滚动区块的滚动条，或使其颜色适配你的主题。

```dart
Decoration(
  overflowY: .scroll,
  scrollBar: ScrollBar(
    visible: true,
    width: .px(8),
    color: Color(0x404040),
    hoverColor: Colors.turquoise,
    backgroundColor: Color(0x121212),
    borderRadius: .px(8),
  ),
)
```

若要完全隐藏滚动条，只需传入 `ScrollBar(visible: false)`。

## 7. 原始 CSS 规则（raw）

当你暂时不想使用专用构造函数，或需要添加浏览器特定的新 CSS 规则时，可以使用 `raw` 映射表。

```dart
Decoration(
  padding: .px(16),
  raw: {
    'aspect-ratio': '16 / 9',
    'scroll-snap-align': 'start',
  },
)
```

写入 `raw` 中的规则会追加到最终的行内样式中。不过，对于经常使用的样式，尽量使用强类型参数编写，以便更早捕获错误。

## 8. 常见错误

**我直接传入了数字尺寸值，但没有被接受。**
不应写 `width: 100`，而应使用指定尺寸单位的构造函数，例如 `width: .px(100)` 或 `width: .percent(100)`。

**我为 `margin` 传入了负值，但 `padding` 不接受负值。**
根据 CSS 标准，`margin` 可以取负值，而 `padding`、`width` 和 `height` 等字段的最小值被限制为 `0`。如果传入负值，Tutisella! 会发出警告并使用 `0`。

**渐变或阴影没有显示。**
请确保为 `Gradient` 提供了至少 2 种颜色；对于 `BoxShadow`，请确保模糊（`blur`）或偏移位置（`x`、`y`）具有非 `0` 的有效数值。

**我通过 `copyWith` 添加了 `raw` 字段，但旧规则被清除了。**
`copyWith` 会用传入的新 `raw` 映射表替换旧的映射表。若要合并两个 `Decoration` 对象而不丢失原始规则，请使用 `merge()` 方法。

## 总结

| 需求 | 使用 |
|---|---|
| 定义尺寸与间距 | `.px()`、`.percent()`、`.vw()`、`.vh()`、`.symmetric()`、`.only()` |
| 按屏幕设置像素 | `.pxResponsive(isDesktop:, isTablet:, isMobile:)` |
| 定义颜色 | `Color(...)`、`Color.rgba(...)`、`Colors` |
| 添加多色背景 | `Gradient.linear`、`Gradient.radial`、`Gradient.conic` |
| 设置边框与阴影 | `Border.of(...)`、`BoxShadow.offset(...)` |
| 隐藏滚动条 | `ScrollBar(visible: false)` |
| 编写未支持的原始 CSS | `Decoration(raw: {...})` |
