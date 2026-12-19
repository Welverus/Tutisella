# Assets and Imports

A site does not consist of Dart code alone; images, JSON documents, Markdown files, fonts, and external CSS/JS files are also part of the application.

Tutisella! provides `Assets` to read and serve project files, and the `Import` class to add external or local resources to the page's `head` section.

## 1. Serving static files (Assets.get)

The `assets/` folder at the project root is automatically exposed at `/assets/...` when the server starts.

```dart
Block.image(
  '/assets/images/logo.png',
  alt: 'Logo',
)
```

If a file name contains spaces or special characters, you can use the `Assets.get` helper to safely encode the path.

```dart
final url = Assets.get('images/kapak görseli.png');
```

This call produces `/assets/images/kapak%20g%C3%B6rseli.png`.

## 2. Reading files and JSON (`readFile` and `readJson`)

`Assets` provides two asynchronous methods for reading text and JSON files inside the `assets/` folder.

```dart
final markdown = await Assets.readFile('docs/quick_started.md');
final items = await Assets.readJson('docs.json') as List;
```

| Method | Return | Description |
|---|---|---|
| `Assets.get(path)` | `String` | Generates a safe `/assets/...` URL for the given file path. |
| `Assets.readFile(path)` | `Future<String>` | Reads the file as text. |
| `Assets.readJson(path)` | `Future<dynamic>` | Reads the file and parses it with `jsonDecode`. |

> For security reasons, paths containing `..`, `.`, `\`, or `:` are not allowed; passing an invalid path throws an `ArgumentError`.

### Difference between server and client for `Assets`

`Assets.readFile` and `Assets.readJson` work in both environments, but they use different mechanisms under the hood:

- **On the server:** Reads directly from the `assets/` folder on the file system to respond. Reading data inside `handle` before the page renders and passing it via `Server.getPage(..., data: ...)` is both faster and provides ready-made content in the initial HTML for search engines.
- **On the client (in the browser):** Sends a `GET` request (`fetch`) to `/assets/...` to download the file.

To avoid re-fetching every time the page renders on the client side, you should perform the read inside `initState` and call `setState()`, or pass the data directly from `handle` on the server via `data`.

## 3. Built-in package assets (`getTutisellaAsset`)

To access the logo or built-in assets bundled inside the Tutisella! package from the server, use `getTutisellaAsset`.

```dart
final path = await getTutisellaAsset('images/logo/tutisella-logo-4096x4096.svg');
```

On the browser side, these built-in files are served with the `/_tutisella/assets/...` prefix. For example, the default logo can be accessed at `/_tutisella/assets/images/logo/tutisella-logo-4096x4096.svg`.

## 4. Adding resources to a page (`Import`)

To add a custom Google Font, local font, external CSS, JavaScript, or icon to a page, you can use the `imports` list inside `Page`.

```dart
Page(
  path: '/',
  imports: [
    Import.googleFont('Ubuntu Mono', weights: [400, 700]),
    Import.localFont('OzelFont', 'fonts/ozel.woff2', weight: 600),
    Import.css('/assets/styles/custom.css'),
    Import.js('/assets/scripts/analytics.js'),
    Import.favicon('/assets/favicon.ico'),
  ],
  builder: (_) => [
    .h1('Custom Resources'),
  ],
)
```

| Constructor | Description |
|---|---|
| `Import.googleFont(name, {weights})` | Loads a font from Google Fonts with `display=swap`. |
| `Import.localFont(name, path, {weight, italic})` | Generates `@font-face` for a local font file inside `assets/`. |
| `Import.css(url)` | Links an external or local CSS stylesheet to the page. |
| `Import.js(url, {defer = true})` | Links a JavaScript file. Adds `defer` by default. |
| `Import.favicon(url)` | Adds a custom tab icon to the page. |

`Import.localFont` takes a file path relative to the `assets/` folder as its second parameter (such as `fonts/ozel.woff2`) and automatically builds the URL with `Assets.get`.

## 5. Common mistakes

**I wrote `Assets.readFile('/assets/docs/a.md')` and it could not be found.**
`Assets.readFile` and `Assets.readJson` already start inside the `assets/` folder. You should write `'docs/a.md'` or `'docs.json'` without a leading `/assets/`.

**The `Assets.readJson` call runs again on every click in the browser.**
If you put the read call directly inside the `builder` body, a new network request is made on every `setState()`. Read the data on the server inside `handle` and pass it via `data`, or load it once inside `initState`.

**I added `Import.localFont`, but the font does not appear.**
`Import.localFont` only registers the file on the page. For text to use that font, you also need to add `fontFamily: .named('OzelFont')` in `TutisellaTheme` or `Decoration`.

**I placed a new image in the `assets/` folder, but the server returns 404.**
The `assets/` folder must exist when the server starts. Make sure newly added folders are recognized and write the path after `assets/` with exact case sensitivity.

## Summary

| Need | Use |
|---|---|
| Generate an image or media URL | `Assets.get('images/a.png')` |
| Read a text or Markdown file | `await Assets.readFile('docs/giris.md')` |
| Read JSON data | `await Assets.readJson('data.json')` |
| Find a built-in package asset path | `await getTutisellaAsset('...')` |
| Load Google Fonts | `Import.googleFont('...')` |
| Load a local font | `Import.localFont('Name', 'fonts/a.woff2')` |
| Add custom CSS or JS | `Import.css(...)` / `Import.js(...)` |
