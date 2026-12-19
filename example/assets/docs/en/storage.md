# Session and Storage

Data held in variables is lost when the page is fully reloaded. To preserve user login state, keep a shopping cart, or remember a theme preference, you need persistent storage.

Tutisella! offers two separate systems for this.

| System | Where does it run? | What is it used for? |
|---|---|---|
| `Session` | Server | Login information, session keys, and secure user-specific data. |
| `TutisellaDB` | Client (browser) | Preferences, cache, drafts, and data that should stay in the browser. |

## 1. Session on the server side

`Session` works over HTTP cookies (`Cookie`). Data is stored with `HttpOnly` and `SameSite=Lax` protections; that means JavaScript code in the browser cannot access these values.

### Basic operations

```dart
Session.setSession('user', 'ali', duration: Duration(days: 7));
final user = Session.getSession('user');
Session.removeSession('user');
```

| Method | Return | Description |
|---|---|---|
| `Session.isAvailable` | `bool` | Are we currently inside a valid server request? |
| `Session.getSession(key)` | `String?` | Reads the session value. Returns `null` if not found. |
| `Session.setSession(key, value, {duration})` | `bool` | Writes the session value. Returns `true` if successful. |
| `Session.removeSession(key)` | `bool` | Deletes the session value. Returns `true` if successful. |

If `duration` is not provided, the session remains valid until the user closes the browser. If provided, it must be at least 1 second.

### Important security rules

`Session` enforces strict rules to prevent misuse.

- **Writing and deleting only work on `POST`, `PUT`, `PATCH`, and `DELETE` requests.** If you call `setSession` or `removeSession` on a `GET` request such as opening a page, the operation is rejected and returns `false`.
- **Reading (`getSession`) works on all requests.** During a page request, you can call `getSession` inside `handle` and pass the result to the page with `Server.getPage(..., data: ...)`.
- **Same-origin check is enforced.** Requests coming from another site are not allowed to modify the session.
- **Key rules:** A key can only contain letters, digits, `_`, and `-`, and must be between 1 and 100 characters long.
- **Size limit:** The resulting cookie can be at most 4096 bytes. Keep large data in a server database rather than in the cookie, and store only a session key in the cookie.
- **Production environment:** When `isDebugMode: false`, cookies are sent with `Secure` and the `__Host-tutisella-` prefix (valid over an HTTPS connection). In development mode (`isDebugMode: true`), the `Secure` requirement is lifted so it can work on local `http://localhost`.

### Example: Login flow

An example of signing in, reading, and signing out inside `handle` on the server:

```dart
Tutisella().init(
  pages,
  handle: (request) async {
    final path = '/${request.url.path}';
    if (path == '/api/login') {
      final body = await Server.read(request);
      if (body == null) {
        return Server.reply({'ok': false}, statusCode: 400);
      }
      if (body['user'] == 'ali' && body['pass'] == '1234') {
        final saved = Session.setSession('user', 'ali', duration: Duration(days: 7));
        if (!saved) {
          return Server.reply({'ok': false}, statusCode: 403);
        }
        return Server.reply({'ok': true});
      }
      return Server.reply({'ok': false}, statusCode: 401);
    }
    if (path == '/api/logout') {
      if (request.method != 'POST') {
        return Server.reply({'ok': false}, statusCode: 405);
      }
      final removed = Session.removeSession('user');
      if (!removed) {
        return Server.reply({'ok': false}, statusCode: 403);
      }
      return Server.reply({'ok': true});
    }
    if (path == '/profile') {
      final user = Session.getSession('user');
      if (user == null) {
        return Server.getPage('/login');
      }
      return Server.getPage('/profile', data: {'user': user});
    }
    return null;
  },
);
```

The results of `setSession` and `removeSession` are checked. Rejected operations return `403` with `ok: false`; a success response is sent only when the operation returns `true`.

On the client, a `POST` request is sent from the login button to the server using `Client.send`.

```dart
.button(
  text: 'Log In',
  onClick: (details) async {
    final result = await Client.send('/api/login', {
      'user': 'ali',
      'pass': '1234',
    });
    if (result != null && result['ok'] == true) {
      await Navigator.goPage('/profile');
    } else {
      showErrorToast('Login failed.');
    }
  },
)
```

> The cache header of responses using `Session` is automatically set to `private, no-store`. This prevents one user's private page from being served to someone else from cache.

> Always perform security validation on the server. Keep the cookie value meaningful only together with your authentication mechanism.

## 2. TutisellaDB on the browser side

`TutisellaDB` is a persistent storage tool that runs on the browser's built-in `IndexedDB` database. Even if the page is refreshed or the browser is closed and reopened, the data remains on the user's device.

### Initialization and box concept

Data is organized in two layers: `box` and `tag`.

```dart
final db = TutisellaDB('my_app');
```

If no database name is given, `'default'` is used by default. Since all operations are asynchronous, they are awaited with `await`.

### Writing and reading data

```dart
await db.add(
  box: 'settings',
  tag: 'theme',
  value: 'dark',
);

final theme = await db.get(
  box: 'settings',
  tag: 'theme',
);
```

As `value`, you can store all basic types that can be converted to JSON (`String`, `int`, `double`, `bool`, `List`, `Map`). If you call `add` again with the same `box` and `tag`, the old value is overwritten.

### All methods

| Method | Return | Description |
|---|---|---|
| `add(box:, tag:, value:)` | `Future<void>` | Adds or updates a record. |
| `get(box:, tag:)` | `Future<dynamic>` | Reads a single record. Returns `null` if not found. |
| `getBox(box:)` | `Future<Map<String, dynamic>>` | Returns all tags and values in the box. |
| `contains(box:, tag:)` | `Future<bool>` | Checks whether a specific tag exists in the box. |
| `existsBox(box:)` | `Future<bool>` | Checks whether the box contains at least one record. |
| `remove(box:, tag:)` | `Future<void>` | Deletes a single record from the box. |
| `removeBox(box:)` | `Future<void>` | Deletes an entire box. |
| `clear()` | `Future<void>` | Clears all data in the database. |

### Example: Remembering theme preference

```dart
final db = TutisellaDB('app');
String activeMode = 'dark';

Page(
  path: '/',
  pageStarted: () async {
    final saved = await db.get(box: 'prefs', tag: 'mode');
    if (saved is String) {
      activeMode = saved;
      setState();
    }
  },
  builder: (data) => [
    .column(
      gap: .px(12),
      contents: [
        .p('Active appearance: $activeMode'),
        .button(
          text: 'Switch Appearance',
          onClick: (details) async {
            activeMode = activeMode == 'dark' ? 'light' : 'dark';
            await db.add(box: 'prefs', tag: 'mode', value: activeMode);
            setState();
          },
        ),
      ],
    ),
  ],
)
```

## 3. Server and client separation

The two systems operate in opposite environments.

| Call | On the server | On the client |
|---|---|---|
| `Session` read | Reads from the cookie. | Returns `null`. |
| `Session` write or delete | Writes on `POST/PUT/PATCH/DELETE` requests. | Logs a warning, returns `false`. |
| `TutisellaDB` methods | Logs a warning, returns an empty value. | Runs on browser `IndexedDB`. |

For this reason, use `Session` calls inside `handle` (or server-specific code), and `TutisellaDB` calls inside event callbacks or `pageStarted`.

## 4. Common mistakes

**I called `Session.setSession` inside `handle`, but it was not written to the browser.**
You may have tried to write inside a `GET` request such as page navigation. Writing and deleting are only permitted on `POST`, `PUT`, `PATCH`, or `DELETE` requests. Send a `POST` request from the browser with `Client.send(...)` and write on the server.

**`Session.getSession` always returns `null` in the browser.**
`Session` cookies are marked as `HttpOnly` and are hidden from browser code. Read the value on the server and send it to the client through page data (`data`) or `Server.reply`.

**I saved a value with `TutisellaDB`, but it does not appear when the page opens.**
When `builder` runs on the server for the first time, it cannot access the browser database. Read the saved data inside `pageStarted` and then update the UI with `setState()`.

**I passed a custom Dart class into `TutisellaDB` and got an error.**
Values are stored as JSON. Convert your custom class into `Map<String, dynamic>` format before saving it.

**I passed `duration: Duration.zero`, and the session was not deleted.**
In `setSession`, the duration must be at least 1 second. To delete a session, use `Session.removeSession('key')`.

## Summary

| Need | Use |
|---|---|
| Read a session on the server | `Session.getSession(key)` |
| Write a session on the server with a `POST` request | `Session.setSession(key, value, duration: ...)` |
| Close a session on the server | `Session.removeSession(key)` |
| Store persistent data in the browser | `add` and `get` in `TutisellaDB` |
| Get or delete all data in a box | `getBox`, `removeBox`, `clear` |