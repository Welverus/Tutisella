# 图标与剪贴板

在界面中使用图标时，你无需引入外部文件或字体包。Tutisella! 内置了 1500 多个即用型矢量图标，并提供了一个简洁的 `Clipboard` 类用于访问浏览器剪贴板。

| 工具 | 用途 |
|---|---|
| `Icons` 与 `.icon()` | 显示内置矢量图标（`svg`）。 |
| `Clipboard` | 将文本复制到剪贴板、从剪贴板读取文本以及清空剪贴板。 |

## 1. 图标 (Icons)

要显示图标，请使用 `Block.icon(...)` 或简写 `.icon(...)`。

```dart
.icon(
  Icons.user,
  size: 28,
  color: Colors.turquoise,
)
```

| 参数 | 默认值 | 说明 |
|---|---|---|
| `icon` | 必填 | 从 `Icons` 类中选择的 `IconData` 图标。 |
| `id` | `null` | 块的 ID。 |
| `weight` | `.regular` | 图标粗细与样式（`IconWeight`）。 |
| `size` | `24` | 宽度和高度（像素）。 |
| `color` | `null` | 图标颜色。留空时继承父块的文本颜色。 |
| `label` | `null` | 供屏幕阅读器使用的无障碍描述。 |
| `decoration` | `null` | 额外的 CSS 属性。 |
| `attributes` | `null` | HTML 属性与事件。 |
| `onClick` | `null` | 点击事件。 |

> 如果未指定 `color`，图标将使用 `currentColor`。也就是说，当你将它放入按钮或文本中时，它会自动继承所在位置的颜色。

### 图标粗细 (IconWeight)

每个图标都提供六种不同的粗细与外观样式。

| 值 | 说明 |
|---|---|
| `IconWeight.regular` | 标准线条粗细（默认）。 |
| `IconWeight.thin` | 细线样式。 |
| `IconWeight.light` | 轻细线条样式。 |
| `IconWeight.bold` | 粗线样式。 |
| `IconWeight.fill` | 实心填充样式。 |
| `IconWeight.duotone` | 双色调（半透明填充）。 |

```dart
.row(
  gap: .px(12),
  contents: [
    .icon(Icons.heart, weight: .thin),
    .icon(Icons.heart, weight: .regular),
    .icon(Icons.heart, weight: .bold),
    .icon(Icons.heart, weight: .fill, color: Color(0xEF4444)),
    .icon(Icons.heart, weight: .duotone, color: Colors.turquoise),
  ],
)
```

### 在按钮中使用图标

你可以通过 `contents` 在 `.button(...)` 中放入图标和文本。

```dart
.button(
  contents: [
    .icon(Icons.trash, size: 18),
    .span('删除'),
  ],
  onClick: (details) {
    print('已删除。');
  },
)
```

### 无障碍访问

如果图标仅用于视觉装饰，可将 `label` 留空（对屏幕阅读器隐藏）。如果图标本身承载独立含义（例如仅包含图标的按钮），则需要提供 `label`。

```dart
.icon(
  Icons.magnifyingGlass,
  size: 20,
  label: '搜索',
)
```

## 2. 剪贴板 (Clipboard)

`Clipboard` 类可让你向用户的系统剪贴板写入文本、读取剪贴板中的文本以及清空剪贴板。

| 方法 | 返回值 | 说明 |
|---|---|---|
| `Clipboard.copy(text)` | `Future<bool>` | 将指定文本复制到剪贴板。成功时返回 `true`。 |
| `Clipboard.paste()` | `Future<String?>` | 读取剪贴板中的文本。失败时返回 `null`。 |
| `Clipboard.clear()` | `Future<bool>` | 使用空文本清空剪贴板。 |

### 复制到剪贴板

```dart
bool copied = false;

Page(
  path: '/',
  builder: (data) => [
    .button(
      contents: [
        .icon(copied ? Icons.check : Icons.copy, size: 18),
        .span(copied ? '已复制' : '复制链接'),
      ],
      onClick: (details) async {
        final ok = await Clipboard.copy('https://welverus.com');
        if (ok) {
          copied = true;
          setState();
          showSuccessToast('已复制到剪贴板。');
        } else {
          showErrorToast('未授予复制权限。');
        }
      },
    ),
  ],
)
```

### 读取与清空剪贴板

```dart
.row(
  gap: .px(8),
  contents: [
    .button(
      contents: [
        .icon(Icons.clipboard, size: 18),
        .span('粘贴'),
      ],
      onClick: (details) async {
        final text = await Clipboard.paste();
        if (text != null) {
          State('code-input').setValue(text);
        }
      },
    ),
    .button(
      text: '清空剪贴板',
      onClick: (details) async {
        await Clipboard.clear();
        showInfoToast('剪贴板已清空。');
      },
    ),
  ],
)
```

### 浏览器权限与安全规则

浏览器为保护剪贴板而执行以下规则：

- 剪贴板访问仅在安全连接（`https://` 或用于本地开发的 `http://localhost`）下有效。
- 调用 `Clipboard.paste()` 时，浏览器会向用户请求读取剪贴板的权限。如果用户拒绝，则返回 `null`。
- 请在用户点击按钮等直接交互事件中调用剪贴板操作，而不要在页面加载时调用。

## 3. 服务端与客户端

- **图标**直接在服务端生成为 SVG HTML 代码，并在两端均可正常工作。
- **剪贴板（`Clipboard`）**仅在浏览器中可用。如果在服务端调用，系统会记录警告日志；`copy` 和 `clear` 会返回 `false`，`paste` 会返回 `null`。

## 4. 常见错误

**`Clipboard.copy` 或 `paste` 总是返回 `false` / `null`。**
网站可能是通过 `http://` 在非本地域名下打开的，或者用户拒绝了剪贴板权限。本地开发请使用 `http://localhost:8884`，线上环境请使用 `https://`，并确保直接在点击事件内部调用。

**图标颜色与按钮或文字不一致。**
如果你手动指定了 `color` 参数，它会覆盖父块的颜色。若要跟随父块颜色，请将 `color` 参数留空。

**在 `Icons` 中找不到需要的图标。**
Tutisella! 使用 Phosphor 图标库。图标名称采用小驼峰命名格式（如 `magnifyingGlass`、`house`、`arrowRight`）。

## 总结

| 需求 | 使用方式 |
|---|---|
| 在界面中放置图标 | `.icon(Icons.user, size: 24)` |
| 选择图标样式 | `weight: .bold`, `.fill`, `.duotone` |
| 将文本复制到剪贴板 | `await Clipboard.copy('文本')` |
| 从剪贴板读取文本 | `await Clipboard.paste()` |
| 清空剪贴板 | `await Clipboard.clear()` |
