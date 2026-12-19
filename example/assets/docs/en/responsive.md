# Responsive Design

When you design a web application only for wide desktop screens, phone or tablet users run into overflowing text and broken menus.

Tutisella! pairs the `pxResponsive` unit with the reactive `Page.info` structure so you can manage device sizes without writing extra CSS media queries.

## 1. How are screen breakpoints determined?

Tutisella! inspects the browser width (`window.innerWidth`) and divides device types into three groups.

| Property | Condition (browser) | Server default |
|---|---|---|
| `Page.info.isMobile` | `width < 768` | `false` |
| `Page.info.isTablet` | `width >= 768` and `width < 1024` | `false` |
| `Page.info.isDesktop` | `width >= 1024` | `true` |

Orientation and touch details can also be read alongside these.

```dart
final info = Page.info;
if (info.isPortrait) {
  print('Portrait screen: ${info.width}x${info.height}');
}
```

## 2. Single-line responsive sizing with pxResponsive

All pixel-based CSS classes such as `Margin`, `Padding`, `Width`, `Height`, `FontSize`, and `Gap` support the `.pxResponsive(...)` constructor.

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
      'Responsive Heading',
      decoration: Decoration(
        fontSize: .pxResponsive(isDesktop: 48, isTablet: 36, isMobile: 26),
      ),
    ),
    .p('Dimensions update automatically when the screen size changes.'),
  ],
)
```

### Value fallback order

You do not have to provide all three parameters. If no value is given for a device, Tutisella! uses another value according to a fixed priority order, and returns `0` if none are provided.

| Active device | Lookup order |
|---|---|
| Mobile (`isMobile`) | `isMobile` -> `isTablet` -> `isDesktop` -> `0` |
| Tablet (`isTablet`) | `isTablet` -> `isMobile` -> `isDesktop` -> `0` |
| Desktop (`isDesktop`) | `isDesktop` -> `isTablet` -> `isMobile` -> `0` |

For example, if you only pass `isDesktop: 32` and `isMobile: 16`, on a tablet it first checks `isTablet`; since that is unset, it takes the `isMobile` (`16`) value. If you only pass `isMobile: 12`, `12` is used on all devices.

## 3. Changing layout with Page.info

You can change not only dimensions, but also the component structure itself based on screen width. Stacking cards vertically (`column`) on mobile when they sit side by side (`row`) on desktop is the most common example.

```dart
Page(
  path: '/',
  builder: (data) {
    final info = Page.info;
    final items = [
      _kart('Fast Setup'),
      _kart('Single-Language Dart'),
      _kart('Automatic SEO'),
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

> As soon as `Page.info` is read inside `builder`, Tutisella! records this dependency. When the browser window is resized (`resize` or `orientationchange`), the page automatically re-renders.

## 4. All available Page.info properties

| Property | Type | Description |
|---|---|---|
| `width` / `height` | `int` | Viewport width and height in pixels. |
| `screenWidth` / `screenHeight` | `int` | Physical device screen width and height. |
| `devicePixelRatio` | `double` | Screen pixel density ratio. |
| `isMobile` / `isTablet` / `isDesktop` | `bool` | Device class based on screen width. |
| `isLandscape` / `isPortrait` | `bool` | Landscape or portrait screen orientation. |
| `isTouch` | `bool` | Whether the device supports touch input. |
| `prefersDarkMode` | `bool` | User's dark mode preference. |
| `prefersReducedMotion` | `bool` | Reduced motion preference. |
| `isOnline` / `isVisible` / `isFocused` | `bool` | Network connection, tab visibility, and focus state. |

## 5. Server and client behavior

When the initial HTML response is generated on the server, the browser's actual screen width is not yet known. Therefore, on the server side `Page.info` runs with default values (`width: 1024`, `height: 768`, `isDesktop: true`).

Once the page opens in the browser, the client measures the actual screen width. If the browser dimensions differ from the initial render, the UI updates quickly.

> Instead of computing large fixed pixel values on the server, using flexible measurements such as `.percent(90)`, `maxWidth: .px(500)`, or `.pxResponsive(...)` minimizes layout shift on initial load.

## 6. Common mistakes

**I shrank the window, but `Page.info.isMobile` did not change.**
Read `Page.info` fresh inside the `builder` or `schema` function instead of storing it in a global variable outside the page.

**The mobile UI does not render on the server.**
Because screen width is unknown during a server request, the initial HTML is always generated with the desktop default; once the client loads, it switches to the actual device size.

**I could not pass a percentage value into `pxResponsive`.**
`pxResponsive` is designed only for pixel values. For percentages or viewport units, use `.percent(...)`, `.vw(...)`, or `Page.info.isMobile ? .percent(90) : .px(500)`.

## Summary

| Need | Use |
|---|---|
| Set pixel size by device | `.pxResponsive(isDesktop:, isTablet:, isMobile:)` |
| Render a different block tree on mobile | `if (Page.info.isMobile)` |
| Get real-time width | `Page.info.width` |
| Check system dark mode | `Page.info.prefersDarkMode` |
| Check reduced motion preference | `Page.info.prefersReducedMotion` |
