# Security and Isolation

The biggest risk of writing both server and client code in Dart within the same project is accidentally bundling server-side secret keys, database drivers, or admin logic into the client JavaScript file.

Tutisella! does not leave this leak to chance. Before the application starts, it statically analyzes the entire dependency tree and aborts compilation if it detects a dangerous intersection.

## 1. How does dependency checking work?

When `Tutisella().init(...)` runs, the compiler builds two separate dependency trees:

1. **Server tree:** Starts from the main entry file (`main`) and scans all server imports outside `app.dart`.
2. **Client tree:** Scans all files reachable from `app.dart`, which will be compiled for the browser, and all of its imports.

If a file overlaps between these two trees or a forbidden Dart library is used on the client side, a `[SECURITY]` error appears in the console and the server does not start.

### Main libraries forbidden on the client

SDK libraries that cannot run in a browser environment or would cross the security boundary are blocked:

- `dart:io` (file system, sockets, environment variables)
- `dart:isolate` and `dart:ffi`
- `shelf`, `shelf_static`, and server-only database drivers

```text
SERVER: bin/my_app.dart -> bin/server/db.dart
CLIENT: bin/app.dart -> bin/server/db.dart
[SECURITY] Conflicting file: .../bin/server/db.dart
[SECURITY] Security check failed. Build aborted.
```

## 2. Conflicting files and `sharedFiles`

In some cases, both the server and the client may need to use the same pure data file (for example, a list of supported language codes or a constant `enum` file).

If such a file is imported on both sides, the security check rejects it by default. To declare that the file is genuinely a safe shared resource, you can use the `sharedFiles` parameter.

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'constants/langs.dart',
  ],
);
```

File paths written in `sharedFiles` are resolved relative to the entry file.

> Only add pure constants, models, or helper classes to the `sharedFiles` list. Never put any file that uses `dart:io` or contains secret information in this list.

In addition, during the build, the `verifyUnchanged` step re-verifies that the analyzed files have not been modified on disk; if a file path or its contents change during compilation, the process is aborted.

## 3. File system and path security

### `Assets.readFile` protection

`Assets.readFile` and `Assets.readJson` can only read files inside the `assets/` folder at the project root.

- Paths containing `..`, `.`, `\`, or `:` characters are rejected immediately.
- On the server, after symbolic links are resolved, it is verified again that the real file path stays within the `assets/` directory.

### `FileUpload` protection

When accepting files from users, dangerous executable files are blocked by default (`apk`, `exe`, `sh`, `bat`, `dll`, `jar`, and similar extensions).

Additionally, the upload folder is not allowed to overlap with public or sensitive directories such as `assets/`, `bin/`, or `build/`; if there is an overlap, the server will not start.

## 4. Network, session, and injection protections

Tutisella! comes with built-in defaults against common web attacks:

| Layer | Applied protection |
|---|---|
| `Session` | `HttpOnly`, `SameSite=Lax`, `Secure` in production, and the `__Host-tutisella-` prefix. |
| `Client.send` and `Server.read` | `same-origin` requirement, `X-Tutisella-Request: 1` verification, size and timeout limits. |
| HTML and `Import` | Custom HTML escaping (`HtmlEscape`) and CSS text-safe encoding. |
| Log rate limit | The `/_tutisella/log` endpoint limits the number of logs per second per browser. |

## 5. Common mistakes

**I am getting a `[SECURITY] Forbidden library on client: dart:io` error.**
`app.dart` or a page/schema file it imports is using `dart:io` directly or indirectly. Follow the import chain printed in the console and move the server code into the `server/` folder.

**I got a `[SECURITY] Conflicting file` error, even though there is no server code in the file.**
If you have a constant file used by both sides, add it to the `Tutisella().init(..., sharedFiles: ['dosya_yolu.dart'])` list.

**If I put my secret API key inside `if (!Page.info.isBrowser)` in `app.dart`, will it be hidden?**
No. All code inside `app.dart` is compiled into `main.js` and can be read by anyone who opens the browser. Keep secret keys only inside `my_app.dart` and the `server/` folder.

**I set `assets/uploads` as the upload folder, but the server did not start.**
`assets/` is a static folder directly exposed to the outside. To protect uploaded user files, specify a separate folder at the project root, such as `uploads`.

## Summary

| Need | Solution |
|---|---|
| Separate server and client code | Keep server code in `server/` and UI in `app/` |
| Share safe common constants | `Tutisella().init(..., sharedFiles: ['...'])` |
| Protect secret keys | Use them only in `handle` or server services |
| Ensure upload security | Provide a separate upload directory and extension rules with `FileUpload` |
| Protect JSON endpoints | Use `Client.send` and `Server.read` |
