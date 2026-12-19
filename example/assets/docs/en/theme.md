# Theme

In a web application, writing the same colors and font onto every heading, every button, and every card one by one is both tedious and hard to maintain. When you want to change a color, you end up having to update dozens of files.

Tutisella! solves this problem with the `TutisellaTheme` class. You can manage the page background, primary color, fonts, dark or light mode, and the shared appearance of all core blocks from a single place.

## 1. Creating a theme and passing it to a page

At its simplest, you can define a theme and pass it to a page using the `theme` parameter.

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

Then you can use this theme on any pages you want.

```dart
Page(
  path: '/',
  theme: theme,
  builder: (_) => [
    .h1('Home Page'),
    .p('Theme colors are applied automatically.'),
    .button(text: 'Continue'),
  ],
)
```

You can define the theme in a shared file or inside `app.dart` and pass it to all of your pages. That way, a single color change propagates across your entire application.

## 2. Color parameters

`TutisellaTheme` provides eight core color parameters that form the color scheme of the application.

| Parameter | Type | Description |
|---|---|---|
| `background` | `Color?` | Page background color. |
| `primary` | `Color?` | Primary accent color. Used for buttons and links. |
| `onPrimary` | `Color?` | Text color on top of the primary accent color. |
| `surface` | `Color?` | Background color for cards, dialogs, and notifications. |
| `secondSurface` | `Color?` | Background for secondary areas, code blocks, and highlighted rows. |
| `textColor` | `Color?` | Primary text color. |
| `secondaryTextColor` | `Color?` | Secondary text and placeholder color. |
| `borderColor` | `Color?` | Border and divider line color. |

These values are added to the page as CSS variables. If you do not provide any values, Tutisella! uses default values that adapt to both light and dark modes.

| Parameter | Generated CSS variable |
|---|---|
| `background` | `--tutisella-background` |
| `primary` | `--tutisella-primary` |
| `onPrimary` | `--tutisella-on-primary` |
| `surface` | `--tutisella-surface` |
| `secondSurface` | `--tutisella-second-surface` |
| `textColor` | `--tutisella-text` |
| `secondaryTextColor` | `--tutisella-secondary-text` |
| `borderColor` | `--tutisella-border` |

If you want, you can also use these variables directly inside a custom `Decoration`.

## 3. Dark and light mode

In Tutisella!, there are two settings that control the light and dark scheme: `colorScheme` inside `TutisellaTheme` and `isDarkTheme` inside `Page`.

### ColorScheme

`colorScheme` tells the browser and default colors which color scheme the page should run in.

| Value | Description |
|---|---|
| `.dark` | Forces the dark scheme. Active by default. |
| `.light` | Forces the light scheme. |
| `.lightDark` | Switches based on the user's operating system preference. |
| `.normal` | Uses the browser's default behavior. |
| `.onlyLight` | Applies only the light scheme. |
| `.onlyDark` | Applies only the dark scheme. |

### isDarkTheme

The `isDarkTheme` parameter in the `Page` class defaults to `true`. When a page is marked as dark, the relevant metadata for the browser and dark mode extensions is added to the `head` section of the HTML document.

If you are setting up a light theme, you must update both `colorScheme` and `isDarkTheme` together.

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
    .h1('Light Theme'),
    .p('The page is displayed in a light color scheme.'),
  ],
)
```

To adapt to the user's system preference, you can pass `colorScheme: .lightDark` and take advantage of Tutisella!'s built-in light/dark color transitions without specifying colors.

## 4. Fonts

By default, Tutisella! includes `Geist Sans`, `Geist Mono`, and `Poppins` fonts internally. No external URL is required for them.

You can use the `fontFamily` parameter to change the overall font of the page.

```dart
final theme = TutisellaTheme(
  fontFamily: .sansSerif,
);
```

If you want to specify a custom font name, you can use `FontFamily.named`. To define multiple fonts with fallbacks, there is `FontFamily.fallbacks`.

```dart
final theme = TutisellaTheme(
  fontFamily: .fallbacks([
    .named('Ubuntu Mono'),
    .monospace,
  ]),
);
```

If you are going to use a font that is not installed on the system, remember to load it into the page with `imports`.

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
    .h1('Custom Font'),
  ],
)
```

To load a local font file, you can use `Import.localFont('FontName', 'fonts/font.woff2')`.

### Built-in FontFamily values

| Value | Equivalent |
|---|---|
| `FontFamily.systemUi` | Operating system font |
| `FontFamily.sansSerif` | General sans-serif font |
| `FontFamily.serif` | Serif font |
| `FontFamily.monospace` | Monospace font |
| `FontFamily.uiSansSerif` | UI sans-serif font |
| `FontFamily.uiSerif` | UI serif font |
| `FontFamily.uiMonospace` | UI monospace font |
| `FontFamily.uiRounded` | Rounded UI font |

## 5. Styling blocks globally

Beyond colors, you can individually customize the appearance of all headings, all buttons, or all input fields through `TutisellaTheme`.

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

The styles you provide here are applied with low-specificity selectors. This means whenever you pass a block its own `decoration` parameter, the block's own style always overrides the theme style.

### Customizable fields

| Category | Parameters |
|---|---|
| General | `body`, `text` |
| Typography | `h1`, `h2`, `h3`, `h4`, `h5`, `h6`, `paragraph` |
| Media | `image`, `video`, `audio` |
| Forms and Interaction | `button`, `input`, `checkbox`, `radio`, `range`, `select`, `textarea`, `form`, `label` |
| Table | `table`, `tableHeader`, `tableRow`, `tableCell` |
| Navigation and Lists | `link`, `navigation`, `list`, `listItem` |
| Overlays and Cards | `dialog`, `modal`, `toast`, `popup`, `card` |

### Custom CSS rules (cssRules)

Where the built-in fields are not enough, you can use the `cssRules` map for class names or selectors.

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

### Disabling default styles (useDefaults)

By default, Tutisella! loads a modern base style pack and default fonts for `button`, `input`, `h1`, `p`, and overlay classes. If you want to build your own CSS structure completely from scratch, you can pass `useDefaults: false`.

```dart
final rawTheme = TutisellaTheme(
  useDefaults: false,
);
```

When `useDefaults: false`, default fonts and built-in component styles are not added to the page. Only the color variables, component styles, and `cssRules` that you define are generated.

## 6. Picker themes and texts

If you use date, time, color, or value pickers, you can also bind their appearance and language settings to the theme.

```dart
final theme = TutisellaTheme(
  pickerTheme: PickerTheme(
    primaryColor: Colors.turquoise,
    borderRadius: 12,
  ),
  pickerTexts: PickerTexts(
    cancel: 'Cancel',
    confirm: 'Select',
  ),
  pickerSettings: PickerSettings(
    language: 'en',
    mondayFirst: true,
    use24HourFormat: true,
  ),
);
```

| Parameter | Type | Description |
|---|---|---|
| `pickerTheme` | `PickerTheme` | Defines the colors, font, and border radii of pickers. |
| `pickerTexts` | `PickerTexts` | Customizes texts such as cancel, confirm, month, and day names. |
| `pickerSettings` | `PickerSettings` | Configures language, 24-hour format, first day of the week, and date order. |

## 7. Common mistakes

**I created a light theme, but form fields or the scrollbar stayed dark.**
Make sure you set both `isDarkTheme: false` inside `Page` and `colorScheme: .light` inside `TutisellaTheme`.

**The custom font is not loading.**
`FontFamily.named` only tells the browser which font to look for. If the font is not built in, remember to add it to the page with `Import.googleFont(...)` or `Import.localFont(...)`.

**I changed the theme button color, but my button did not change.**
If you defined `backgroundColor` in the button's own `decoration` parameter, that color overrides the style in the theme. Remove the custom background on the block for the global style to take effect.

**I keep having to write the theme again on every page.**
Define a single `TutisellaTheme` object or getter and pass the same object to the `theme` parameter of all your pages.

## Summary

| Need | Use |
|---|---|
| Defining application colors | `background`, `primary`, `surface`, `textColor` |
| Choosing dark or light mode | `colorScheme` and `Page.isDarkTheme` |
| Changing the font | `fontFamily` and `Page.imports` if needed |
| Styling all headings or buttons | `Decoration` fields such as `h1`, `button`, `input` |
| Writing custom selector rules | `cssRules` |
| Disabling built-in styles | `useDefaults: false` |
| Matching pickers to the theme | `pickerTheme`, `pickerTexts`, `pickerSettings` |