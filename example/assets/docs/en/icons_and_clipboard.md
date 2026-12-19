# Icons and Clipboard

You do not need to add external files or font packages for every icon in the UI. Tutisella! comes with over 1500 built-in vector icons and a simple `Clipboard` class for accessing the browser clipboard.

| Tool | What does it do? |
|---|---|
| `Icons` and `.icon()` | Displays built-in vector icons (`svg`). |
| `Clipboard` | Copies text to the clipboard, reads text from the clipboard, and clears the clipboard. |

## 1. Icons

To display an icon, use `Block.icon(...)` or `.icon(...)` for short.

```dart
.icon(
  Icons.user,
  size: 28,
  color: Colors.turquoise,
)
```

| Parameter | Default | Description |
|---|---|---|
| `icon` | required | The `IconData` icon selected from the `Icons` class. |
| `id` | `null` | The ID of the block. |
| `weight` | `.regular` | Icon stroke weight and style (`IconWeight`). |
| `size` | `24` | Width and height (in pixels). |
| `color` | `null` | Icon color. If omitted, inherits the text color of the parent block. |
| `label` | `null` | Accessibility label for screen readers. |
| `decoration` | `null` | Additional CSS properties. |
| `attributes` | `null` | HTML attributes and events. |
| `onClick` | `null` | Click event. |

> If you do not specify `color`, the icon uses `currentColor`. That means when you place it inside a button or text, it automatically takes the color of its surrounding element.

### Icon weights (IconWeight)

Every icon comes in six different weights and appearances.

| Value | Description |
|---|---|
| `IconWeight.regular` | Standard stroke weight (default). |
| `IconWeight.thin` | Thin stroke. |
| `IconWeight.light` | Light stroke. |
| `IconWeight.bold` | Bold stroke. |
| `IconWeight.fill` | Filled. |
| `IconWeight.duotone` | Duotone (with semi-transparent fill). |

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

### Using an icon inside a button

You can place an icon and text inside `.button(...)` using `contents`.

```dart
.button(
  contents: [
    .icon(Icons.trash, size: 18),
    .span('Delete'),
  ],
  onClick: (details) {
    print('Deleted.');
  },
)
```

### Accessibility

If the icon is purely decorative, `label` can be left empty (it is hidden from screen readers). If the icon carries meaning on its own (for example, an icon-only button), you should provide a `label`.

```dart
.icon(
  Icons.magnifyingGlass,
  size: 20,
  label: 'Search',
)
```

## 2. Clipboard

The `Clipboard` class lets you write text to the user's system clipboard, read text from the clipboard, and clear the clipboard.

| Method | Return | Description |
|---|---|---|
| `Clipboard.copy(text)` | `Future<bool>` | Copies the given text to the clipboard. Returns `true` on success. |
| `Clipboard.paste()` | `Future<String?>` | Reads text from the clipboard. Returns `null` on failure. |
| `Clipboard.clear()` | `Future<bool>` | Clears the clipboard with empty text. |

### Copying to the clipboard

```dart
bool copied = false;

Page(
  path: '/',
  builder: (data) => [
    .button(
      contents: [
        .icon(copied ? Icons.check : Icons.copy, size: 18),
        .span(copied ? 'Copied' : 'Copy Link'),
      ],
      onClick: (details) async {
        final ok = await Clipboard.copy('https://welverus.com');
        if (ok) {
          copied = true;
          setState();
          showSuccessToast('Copied to clipboard.');
        } else {
          showErrorToast('Copy permission was denied.');
        }
      },
    ),
  ],
)
```

### Reading from and clearing the clipboard

```dart
.row(
  gap: .px(8),
  contents: [
    .button(
      contents: [
        .icon(Icons.clipboard, size: 18),
        .span('Paste'),
      ],
      onClick: (details) async {
        final text = await Clipboard.paste();
        if (text != null) {
          State('code-input').setValue(text);
        }
      },
    ),
    .button(
      text: 'Clear Clipboard',
      onClick: (details) async {
        await Clipboard.clear();
        showInfoToast('Clipboard cleared.');
      },
    ),
  ],
)
```

### Browser permissions and security rules

Browsers enforce two rules to protect the clipboard:

- Clipboard access only works over secure connections (`https://`, or `http://localhost` for local development).
- When `Clipboard.paste()` is called, the browser asks the user for permission to read the clipboard. If the user denies it, `null` is returned.
- Call clipboard operations inside a direct user interaction, such as a button click, rather than on page load.

## 3. Server and client

- **Icons** are generated directly on the server as SVG HTML code and work on both sides.
- **Clipboard (`Clipboard`)** only works in the browser. If called on the server, a warning log is written; it returns `false` for `copy` and `clear`, and `null` for `paste`.

## 4. Common mistakes

**`Clipboard.copy` or `paste` always returns `false` / `null`.**
The site may be open over `http://` on a non-local domain, or the user may have denied clipboard permission. Use `http://localhost:8884` locally, `https://` in production, and make the call directly inside a click event.

**The icon color does not match the button or text.**
If you manually set the `color` parameter, it overrides the parent block's color. Leave the `color` parameter empty so it matches the parent block's color.

**I cannot find the icon I am looking for in `Icons`.**
Tutisella! uses the Phosphor icon set. Icon names are in lower camelCase (`magnifyingGlass`, `house`, `arrowRight`).

## Summary

| Need | Use |
|---|---|
| Placing an icon on the screen | `.icon(Icons.user, size: 24)` |
| Choosing an icon style | `weight: .bold`, `.fill`, `.duotone` |
| Copying text to the clipboard | `await Clipboard.copy('text')` |
| Reading text from the clipboard | `await Clipboard.paste()` |
| Clearing the clipboard | `await Clipboard.clear()` |
