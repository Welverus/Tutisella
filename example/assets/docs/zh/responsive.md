# 响应式设计

如果只针对宽屏电脑显示器设计网页应用，手机或平板用户就会遇到文字溢出和菜单错乱的问题。

Tutisella! 提供了 `pxResponsive` 尺寸单位以及响应式的 `Page.info` 结构，让你无需额外编写 CSS 媒体查询即可管理不同设备尺寸。

## 1. 屏幕断点如何划分？

Tutisella! 根据浏览器宽度（`window.innerWidth`）将设备类型划分为三类。

| 属性 | 条件（浏览器） | 服务端默认值 |
|---|---|---|
| `Page.info.isMobile` | `width < 768` | `false` |
| `Page.info.isTablet` | `width >= 768` 且 `width < 1024` | `false` |
| `Page.info.isDesktop` | `width >= 1024` | `true` |

此外，还可以读取屏幕方向和触控支持信息。

```dart
final info = Page.info;
if (info.isPortrait) {
  print('竖屏：${info.width}x${info.height}');
}
```

## 2. 使用 pxResponsive 一行代码定义响应式尺寸

所有基于像素的 CSS 类（如 `Margin`、`Padding`、`Width`、`Height`、`FontSize` 和 `Gap`）都支持 `.pxResponsive(...)` 构造函数。

```dart
Block.column(
  decoration: Decoration(
    width: .pxResponsive(
      isDesktop: 960,
      isTablet: 680,
      isMobile: 340,
    ),
    padding: .pxResponsive(
      isDesktop: 32,
      isMobile: 16,
    ),
    gap: .pxResponsive(
      isDesktop: 24,
      isTablet: 16,
      isMobile: 12,
    ),
  ),
  contents: [
    .h1(
      '响应式标题',
      decoration: Decoration(
        fontSize: .pxResponsive(isDesktop: 48, isTablet: 36, isMobile: 26),
      ),
    ),
    .p('当屏幕尺寸变化时，尺寸会自动更新。'),
  ],
)
```

### 值的回退继承顺序

你不必同时传入全部三个参数。如果某个设备类型未提供对应值，Tutisella! 会按既定优先级顺序采用其他设备的值；若全部未提供，则返回 `0`。

| 当前设备 | 查找顺序 |
|---|---|
| 手机（`isMobile`） | `isMobile` -> `isTablet` -> `isDesktop` -> `0` |
| 平板（`isTablet`） | `isTablet` -> `isMobile` -> `isDesktop` -> `0` |
| 桌面端（`isDesktop`） | `isDesktop` -> `isTablet` -> `isMobile` -> `0` |

例如，如果只传入了 `isDesktop: 32` 和 `isMobile: 16`，在平板端会先查找 `isTablet`；由于未设置，系统会取 `isMobile` 的值（`16`）。如果只传入 `isMobile: 12`，则所有设备都会使用 `12`。

## 3. 使用 Page.info 切换布局

你不仅可以调整尺寸，还可以直接根据屏幕宽度改变组件结构。桌面端横向排列（`row`）的卡片在移动端改为纵向堆叠（`column`），就是最常见的做法。

```dart
Page(
  path: '/',
  builder: (data) {
    final info = Page.info;
    final items = [
      _kart('快速安装'),
      _kart('单一语言 Dart'),
      _kart('自动 SEO'),
    ];
    if (info.isMobile) {
      return [
        .column(gap: .px(12), contents: items),
      ];
    }
    return [
      .row(mainAlignment: .center, gap: .px(20), contents: items),
    ];
  },
)
```

> 在 `builder` 中读取 `Page.info` 时，Tutisella! 会自动记录这一依赖关系。当浏览器窗口大小发生变化（`resize` 或 `orientationchange`）时，页面会自动重新渲染。

## 4. 所有可用的 Page.info 属性

| 属性 | 类型 | 说明 |
|---|---|---|
| `width` / `height` | `int` | 视口的像素宽度和高度。 |
| `screenWidth` / `screenHeight` | `int` | 物理设备屏幕的宽度和高度。 |
| `devicePixelRatio` | `double` | 屏幕像素密度比。 |
| `isMobile` / `isTablet` / `isDesktop` | `bool` | 按屏幕宽度划分的设备类别。 |
| `isLandscape` / `isPortrait` | `bool` | 横屏或竖屏方向。 |
| `isTouch` | `bool` | 设备是否支持触控输入。 |
| `prefersDarkMode` | `bool` | 用户的深色模式偏好。 |
| `prefersReducedMotion` | `bool` | 用户的减弱动态效果偏好。 |
| `isOnline` / `isVisible` / `isFocused` | `bool` | 网络连接状态、标签页可见性以及焦点状态。 |

## 5. 服务端与客户端行为

在服务端生成初始 HTML 响应时，尚无法获知浏览器的真实屏幕宽度。因此，服务端的 `Page.info` 会使用默认值运行（`width: 1024`、`height: 768`、`isDesktop: true`）。

当页面在浏览器中打开后，客户端会测量实际的屏幕宽度。如果浏览器尺寸与初次渲染不同，界面会立即更新。

> 与其在服务端按固定大像素计算，不如使用 `.percent(90)`、`maxWidth: .px(500)` 或 `.pxResponsive(...)` 等弹性尺寸，这样可以最大限度减少页面初次加载时的布局跳动。

## 6. 常见错误

**我缩小了窗口，但 `Page.info.isMobile` 没有变化。**
不要将 `Page.info` 的值缓存在页面外部的全局变量中，而应在 `builder` 或 `schema` 函数内部实时读取。

**服务端没有渲染移动端界面。**
由于服务端处理请求时无法得知屏幕宽度，初始 HTML 始终会按照桌面端默认值生成；客户端加载完成后会切换为真实设备尺寸。

**我无法在 `pxResponsive` 中传入百分比值。**
`pxResponsive` 仅针对像素值设计。如需使用百分比或视口单位，请改用 `.percent(...)`、`.vw(...)` 或 `Page.info.isMobile ? .percent(90) : .px(500)`。

## 总结

| 需求 | 使用方式 |
|---|---|
| 按设备设置像素尺寸 | `.pxResponsive(isDesktop:, isTablet:, isMobile:)` |
| 在移动端渲染不同的块结构 | `if (Page.info.isMobile)` |
| 获取实时视口宽度 | `Page.info.width` |
| 检查系统深色模式 | `Page.info.prefersDarkMode` |
| 检查动态效果敏感偏好 | `Page.info.prefersReducedMotion` |