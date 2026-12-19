# Debugging

Seeing what browser-side code produces, getting notified immediately when an error occurs, and avoiding manual page refreshes as your code changes directly impact development speed.

Tutisella! forwards browser errors and `print()` outputs directly to the server terminal, and in debug mode it watches files and refreshes the page automatically.

| Tool | Purpose |
|---|---|
| `isDebugMode: true` | Watches files, automatically recompiles, and refreshes the browser. |
| `onClientLOG` | Captures `print()` logs from the browser on the server. |
| `onClientError` | Captures uncaught browser errors on the server. |
| `systemLanguage` | Sets the language of framework logs (`trTR` or `enEN`). |

## 1. Debug mode (isDebugMode)

During local development, you can pass `isDebugMode: true` to `Tutisella().init()`.

```dart
import 'package:tutisella/tutisella.dart';
import 'app.dart';

void main(List<String> arguments) {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
  );
}
```

When `isDebugMode: true` is enabled, the following features are active:

- **File watching:** Tutisella! checks `.dart` files in the project every 500 milliseconds. When a change is detected, it recompiles the client code.
- **Live reload:** When compilation succeeds, the version number increments. Open browser tabs detect this via `/_tutisella/version` and automatically refresh the page.
- **Error protection:** If you make a standard compilation error, a red error is displayed in the terminal, while the previously working `main.js` is preserved. If the dependency check fails, serving JavaScript is stopped for security (`503`).
- **Search engine protection:** `noindex` is added to pages and `robots.txt` blocks all crawling.

> Remember to set `isDebugMode: false` when deploying to production. Also, if the `TUTISELLA_CONTAINER=1` environment variable is set, `isDebugMode` automatically becomes `false`.

## 2. Client logs and print()

Every `print(...)` call and framework warning you write on the browser side (such as in event callbacks, `pageStarted`, etc.) is automatically sent to the server by the browser using `navigator.sendBeacon('/_tutisella/log', ...)`.

```dart
.button(
  text: 'Test',
  onClick: (details) {
    print('Button clicked.');
  },
)
```

When this line runs, it appears with the `[CLIENT]` tag in both the browser developer console and the server terminal.

### Log prefixes

Logs sent from the client are displayed in the terminal with different colors based on their prefix:

| Prefix | Appearance in server terminal |
|---|---|
| `[ERROR] ` | Red error (`[CLIENT]`) |
| `[WARNING] ` | Yellow warning (`[CLIENT]`) |
| `[INFO] ` | Blue/cyan info (`[CLIENT]`) |
| `[SUCCESS] ` | Green success (`[CLIENT]`) |
| Plain text without prefix | Blue client log (`[CLIENT]`) |

### Log limits

The server enforces three limits to protect the log endpoint from overload:

- A single log can be at most `8192` bytes. If exceeded, it returns `413`.
- At most `100` logs per second are accepted. If the limit is exceeded, it returns `429`.
- Only `POST` requests coming from the same origin (`same-origin`) are accepted.

### Behavior on static pages

If the page was generated statically with `exportStatic: true`, there is no Tutisella! server behind it. Therefore, the browser does not send a `sendBeacon` request; it only writes errors starting with `[ERROR] ` to the browser's own error console (`console.error`).

## 3. onClientLOG and onClientError

You may want not only to print logs and errors from the browser to the terminal, but also to save them to a file, send notifications, or write them to a database. Use the `onClientLOG` and `onClientError` callbacks for this.

```dart
import 'dart:io';
import 'package:tutisella/tutisella.dart';
import 'app.dart';

void main(List<String> arguments) {
  Tutisella().init(
    pages,
    isDebugMode: true,
    onClientLOG: (log) {
      File('client.log').writeAsStringSync(
        '${DateTime.now()} $log\n',
        mode: FileMode.append,
      );
    },
    onClientError: (error) {
      File('client_errors.log').writeAsStringSync(
        '${DateTime.now()} ERROR: $error\n',
        mode: FileMode.append,
      );
    },
  );
}
```

### Uncaught errors

The client side runs inside `runZonedGuarded`. This means if an uncaught error is thrown in a button click or an asynchronous operation, the application does not fail silently; the error is forwarded to the server with the `[ERROR] ...` prefix and `onClientError` is triggered.

The leading `[ERROR] ` prefix is automatically stripped from the text passed into `onClientError`.

## 4. Framework output language (PrintLang)

Tutisella!'s terminal outputs and error messages can be in Turkish or English. The default language is `PrintLang.enEN`. For Turkish outputs, pass `systemLanguage: .trTR`.

```dart
Tutisella().init(
  pages,
  systemLanguage: .trTR,
);
```

## 5. Step-by-step troubleshooting

1. **The browser page looks blank or outdated:** Check whether there is a red compilation error in the server terminal. When compilation fails, `DebugCompiler` does not produce new output.
2. **Page changes are not reflected:** Check whether `isDebugMode: true` is enabled. Also make sure the file you edited is actually used by `app.dart`.
3. **Version mismatch error:** If you see a message in the browser console indicating that the page and JavaScript versions do not match, hard-refresh the page (`Ctrl + Shift + R`). The HTML and the cached `main.js` may belong to different builds.
4. **Nothing happens when clicking a button:** Check if a red `[CLIENT]` error line appears in the terminal, and inspect the `Network` tab in browser developer tools.

## 6. Common mistakes

**`onClientLOG` ran, but `onClientError` was not triggered.**
Calling `print('Error: ...')` does not count as an error; it goes to `onClientLOG`. `onClientError` is only triggered when an actual thrown error (or a log prefixed with `[ERROR] `) arrives.

**I see `print` outputs in the terminal, but not in the browser.**
`print` runs in two different places: when `builder` runs for the first time on the server, it only appears in the server terminal. `print` calls inside event callbacks appear in both the browser console and the server terminal.

**I made a change, but `DebugCompiler` did not detect it.**
`DebugCompiler` only watches files with the `.dart` extension (excluding `build`, `assets`, and folders starting with `.`). When HTML, JSON, or `assets` files change, restarting the server may be necessary.

**I put non-server code inside `onClientLOG` and `onClientError`; is that a problem?**
Because these two callbacks live inside `Tutisella().init()`, they only run on the server. You can safely perform file writing and database operations here.

## Summary

| Need | Use |
|---|---|
| Automatic compilation and live reload | `isDebugMode: true` |
| Set framework messages to Turkish | `systemLanguage: .trTR` |
| Handle client logs | `onClientLOG: (log) { ... }` |
| Capture client errors | `onClientError: (error) { ... }` |
| Send logs from browser to server | `print(...)` in client events |