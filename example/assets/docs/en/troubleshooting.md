# Troubleshooting

Many errors encountered during development stem from Tutisella!'s separation between server and client and its reactive execution model. On this page, you can find the most common error messages and their solutions grouped by topic.

## 1. Compilation and security errors

### `You must define your pages inside app.dart.`

The compiler looks for an `app.dart` file next to your entry file (such as `bin/example.dart`) and a `pages()` function inside it. Place `app.dart` in the same folder as your entry file and export the `List<Page> pages()` function.

### `[SECURITY] Conflicting file` and `Security check failed`

This means the same file has been imported by both the server (`main`) and the client (`app.dart`). Tutisella! stops compilation to prevent sensitive server data from leaking to the browser.

- If the file is only used on the server, remove the import from `app.dart` or the pages.
- If the file is a data model or helper used on both sides, add it to the `sharedFiles` list.

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'app/shared/models.dart',
  ],
);
```

Paths are resolved relative to the entry file directory. With `bin/my_app.dart` as the entry file, use `app/shared/models.dart` for the file `bin/app/shared/models.dart`.

### `dart:io` or `shelf` error on the client side

`app.dart` and pages are compiled to JavaScript. `dart:io`, `shelf`, `File`, or `FileUpload` cannot be used in these files. Move server operations into `handle` and call them from the browser with `Client.send(...)`.

## 2. State and UI errors

### The counter does not increment or the variable does not update

You defined the state variable inside the `builder` function. Every time `setState()` is called, `builder` runs from scratch and the variable is reset. Move the variable outside `builder`.

### The variable changed, but the screen did not update

You forgot to call `setState()` after the change. Updating the variable alone does not refresh the screen.

### `State('id')` does nothing

- You may have forgotten to pass the `id` parameter to the block.
- The `id` you provided may be misspelled, or the block may not currently be on the page. Check with `State('id').exists()`.

### I called `setState()`, but the text I changed with `State` does not revert

Changes made through `State` persist and take precedence over the `builder` output. Call `State('id').reset()` to return the block to its original state.

### The page freezes or the browser locks up

You called `setState()` directly inside `builder`. This triggers an infinite redraw loop. `setState()` should only be called inside a button click, an input event, or after asynchronous operations inside `pageStarted`.

### Submitting a form reloads the entire page

You forgot to add `details.preventDefault()` on the first line of the `onSubmit` handler inside `.form`.

## 3. Server, request, and navigation errors

### `getPage can only be used inside handle.`

`Server.getPage(...)` can only be called from inside `Tutisella().init(..., handle: (request) { ... })`.

### `Request and page path do not match.` (`400`)

When you call `Server.getPage('/baska-yol')` inside `handle`, that path must match the path of the incoming request. To navigate to a different path, use `Navigator.goPage('/baska-yol')` in the browser or an HTTP redirect (`Response.found(...)`).

### `[NAVIGATOR] Navigator can only be used in the browser.`

You called methods such as `Navigator.goPage` or `Navigator.backPage` in server code or while `builder` is running. Only use them inside click events or `pageStarted`.

### `Page and JavaScript versions do not match.`

An old HTML page left open in the browser is conflicting with the newly compiled `main.js`. Perform a hard refresh in the browser (`Ctrl + Shift + R`).

## 4. Session and storage errors

### `Session.setSession` does not write to the browser

For security reasons, `Session.setSession` and `Session.removeSession` only work on `POST`, `PUT`, `PATCH`, and `DELETE` requests. A session is not written when opening a page with `GET`. Send a `POST` request from the client using `Client.send(...)` and write it inside `handle`.

### `Session.getSession` always returns `null` in the browser

`Session` cookies are marked as `HttpOnly`; code running in the browser cannot read this cookie. Read the value on the server inside `handle` and pass it to the page with `Server.getPage(..., data: ...)`.

### `TutisellaDB` returns empty on the server and gives a warning

`TutisellaDB` uses the browser's `IndexedDB` database and does not run on the server. Read the data inside `pageStarted` and reflect it on the screen with `setState()`.

## 5. File upload and assets

### I get `403` when navigating to an uploaded file

`UploadApproval()` uses `FileAccess.conditional` by default. If the file should be public, pass `UploadApproval(access: .public)`; if it should be conditional, add the `onAccess` function inside `FileUpload`.

### `pickFile()` or `showFilePicker()` returned `null`

- The user may have canceled the dialog.
- The file extension is not in `allowedExtensions` or is in `FileRules.defaultBlocked`.
- The file size exceeded the `maxFileSize` limit.
- `FileUpload` is not defined on the server, or `onAuthorize` / `onApprove` rejected it.

### `Upload directory conflicts with public file directories.`

You passed `assets` or a folder inside `assets` as `FileUpload.directory`. Use a separate folder name such as `.uploads`.

### `Assets.read` or image file cannot be found

Static files in the project must reside in the `assets/` folder at the project root. When using them on a page, omit the `assets/` prefix as in `Assets.get('images/logo.png')`, or provide the `/assets/...` path directly.

## 6. SEO, static export, and deployment

### `/sitemap.xml` returns `404`

`isDebugMode: true` is enabled, or a valid `siteUrl` (`https://...`) is not defined in the global `Seo`.

### `robots.txt` always contains `Disallow: /`

When `isDebugMode: true`, search engines are blocked automatically. Set `isDebugMode: false` in production.

### `build/static` was not generated

`isDebugMode: false` must be set, and `exportStatic: true` must be defined on the pages to be exported. Dynamic routes (`/docs/:id`) cannot be statically exported.

### Cannot access the server from the network or another device

When `isDebugMode: true`, the server only listens on `127.0.0.1`. Use `isDebugMode: false` for external access.

## Summary

| Symptom | First place to check |
|---|---|
| Compilation stopped (`SECURITY`) | Server file leaking to client and `sharedFiles` |
| UI does not update | Variable outside `builder` and `setState()` |
| `Session` is not written | `POST` request and `Client.send()` |
| `403` on file | `FileAccess.public` or `onAccess` |
| Sitemap and deployment issue | `isDebugMode: false` and `Seo.siteUrl` |
