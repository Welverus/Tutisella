# Styling and Decoration

What matters for a page or block is not only what it displays, but also how it looks on screen. Writing raw CSS strings for every element leads to typos and eliminates type checking.

For this purpose, Tutisella! provides a typed and predictable `Decoration` class. From width to shadows, and from colors to scrollbars, you can write all CSS properties directly in Dart with autocomplete support.

## 1. How is Decoration applied?

`Decoration` can be used both on the `Page` class and on all `Block` components.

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
    .h2('Featured Card'),
    .p('All style properties are defined with types.'),
  ],
)
```

> When dot shorthand (`.px`, `.of`, `.center`) is used, Dart automatically infers the expected CSS type from the parameter.

### Core styling methods

| Method | Return | Description |
|---|---|---|
| `copyWith(...)` | `Decoration` | Creates a new copy by overriding the specified fields. |
| `merge(other)` | `Decoration` | Merges two `Decoration` objects while updating conflicting raw rules. |
| `toMap()` | `Map<String, String>` | Returns the generated CSS properties as a key-value map. |
| `toCss()` | `String` | Generates a combined CSS string for the inline `style` attribute. |

## 2. Measurement and spacing units

All fields such as width, height, margin, and font size have their own typed value classes and provide shared unit constructors.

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

### Main supported units

| Constructor | CSS equivalent | Use case |
|---|---|---|
| `.px(16)` | `16px` | Fixed pixel size |
| `.pxResponsive(...)` | `16px` | Device-adaptive pixel size |
| `.percent(50)` | `50%` | Percentage relative to the container |
| `.vw(80)` / `.vh(100)` | `80vw` / `100vh` | Viewport width and height |
| `.dvw(100)` / `.dvh(100)` | `100dvw` / `100dvh` | Dynamic mobile viewport units |
| `.em(1.2)` / `.rem(1)` | `1.2em` / `1rem` | Units relative to font size |
| `.ch(60)` / `.pt(12)` | `60ch` / `12pt` | Character width and point units |

Four-directional fields such as `Margin` and `Padding` also provide `.symmetric(vertical: ..., horizontal: ...)` and `.only(top: ..., right: ..., bottom: ..., left: ...)` shortcuts.

## 3. Colors (Color and Colors)

`Color` is directly compatible with all properties that accept color, including background, text, border, shadow, and outline.

```dart
Decoration(
  color: Colors.turquoise,
  backgroundColor: Color(0x0A0A0A),
  borderColor: Color.rgba(255, 255, 255, 0.12),
)
```

### Ways to create a Color

| Usage | Description |
|---|---|
| `Color(0x0A0A0A)` | Creates a color from a 24-bit integer hex value. |
| `Color.fromHex('#00D2D3')` | Parses a string hex code (3, 4, 6, or 8 digits). |
| `Color.rgb(0, 210, 211)` | Creates a color from red, green, and blue channels (0 to 255). |
| `Color.rgba(0, 210, 211, 0.5)` | Creates a color with opacity (`0.0` to `1.0`). |
| `Color.fromARGB(255, 0, 210, 211)` | Uses the classic 0-255 integer format with an alpha channel. |
| `Color.hsl(180, 100, 41)` | Creates a color using hue, saturation, and lightness values. |
| `Colors.turquoise` | Selects from standard named CSS color constants. |

> When an invalid hex code or an out-of-range channel value is provided, Tutisella! logs a warning instead of throwing an error and safely falls back to `Colors.transparent`.

## 4. Gradients (Gradient)

The `gradient` parameter is used to create multi-color transitions on backgrounds or text.

```dart
Decoration(
  gradient: Gradient.linear(
    [Colors.turquoise, Color(0x3B82F6)],
    angle: 135,
  ),
)
```

| Constructor | Description |
|---|---|
| `Gradient.linear(colors, {angle = 180})` | Creates a linear color gradient at the given angle. |
| `Gradient.radial(colors)` | Creates a circular color gradient radiating from the center. |
| `Gradient.conic(colors, {angle = 0})` | Creates a clockwise angular conic gradient. |

`Gradient` requires at least two colors. If a single color or an empty list is provided, it logs a warning and disables the gradient. When applied to images (`img`), it works as a filter layer and its intensity can be adjusted with `imageOpacity`.

## 5. Border, shadow, blur, and motion

Composite properties frequently used for cards, popups, and interactive buttons are also typed.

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

| Property | Common helper | Description |
|---|---|---|
| `border` | `Border.of(width:, style:, color:)` | Sets thickness, line style, and color in a single line. |
| `boxShadow` | `BoxShadow.offset(...)` / `.combine([...])` | Defines a single or multiple box shadows. |
| `backdropFilter` | `BackdropFilter.blur(10)` | Blurs the background or adjusts brightness. |
| `transform` | `Transform.rotate`, `.translateX`, `.translateY` | Rotates or shifts the element. |
| `transition` | `Transition.seconds(0.2)` / `.easeInOut` | Provides smooth transitions during state changes. |

## 6. Custom scrollbar (ScrollBar)

You can hide the scrollbar of a page or scrollable block or match its colors to your theme using `scrollBar`.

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

To hide the scrollbar completely, simply pass `ScrollBar(visible: false)`.

## 7. Raw CSS rules (raw)

In cases where you do not want to use a dedicated constructor yet or need to add a new browser-specific CSS rule, you can use the `raw` map.

```dart
Decoration(
  padding: .px(16),
  raw: {
    'aspect-ratio': '16 / 9',
    'scroll-snap-align': 'start',
  },
)
```

The rules you write inside `raw` are appended to the final inline style. However, writing frequently used styles with typed parameters whenever possible helps you catch errors early.

## 8. Common mistakes

**I passed a numeric measurement directly, but it was not accepted.**
Instead of `width: 100`, you must use constructors that specify the unit, such as `width: .px(100)` or `width: .percent(100)`.

**I passed a negative value to `margin`, but `padding` does not accept it.**
Per the CSS standard, `margin` can take negative values, whereas fields like `padding`, `width`, and `height` are clamped to a minimum of `0`. If you pass a negative value, Tutisella! issues a warning and uses `0`.

**The gradient or shadow is not visible.**
Make sure you pass at least 2 colors for `Gradient`, and for `BoxShadow` ensure that `blur` or position (`x`, `y`) values have a meaningful non-zero value.

**I added the `raw` field with `copyWith`, and the old rules disappeared.**
`copyWith` replaces the old `raw` map with the new one provided. To merge two `Decoration` objects without losing their raw rules, use the `merge()` method.

## Summary

| Need | Use |
|---|---|
| Defining size and spacing | `.px()`, `.percent()`, `.vw()`, `.vh()`, `.symmetric()`, `.only()` |
| Setting screen-relative pixels | `.pxResponsive(isDesktop:, isTablet:, isMobile:)` |
| Defining color | `Color(...)`, `Color.rgba(...)`, `Colors` |
| Adding a multi-color background | `Gradient.linear`, `Gradient.radial`, `Gradient.conic` |
| Adding border and shadow | `Border.of(...)`, `BoxShadow.offset(...)` |
| Hiding the scrollbar | `ScrollBar(visible: false)` |
| Writing unsupported raw CSS | `Decoration(raw: {...})` |