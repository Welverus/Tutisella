# JSON Requests and Error Handling

You do not need to reload the page or return a completely new `Page` for every interaction. To submit a form in the background, add a like, fetch search results, or sign in, you can send JSON data directly from the client to the server and receive a response.

For this, Tutisella! provides `Client.send` in the browser, and `Server.read` and `Server.reply` on the server.

## 1. Sending a request from the client (`Client.send`)

`Client.send` securely sends a JSON `POST` request from the browser to your own server and parses the JSON object returned by the server.

```dart
.button(
  text: 'Save',
  onClick: (details) async {
    final res = await Client.send('/api/profile', {
      'name': 'Ada',
      'role': 'Developer',
    });
    if (res != null && res['ok'] == true) {
      showSuccessToast('Profile updated.');
    } else {
      showErrorToast('Operation could not be completed.');
    }
  },
)
```

### Parameters

| Parameter | Type | Default | Description |
|---|---|---|---|
| `path` | `String` | Required | Same-origin server path starting with `/`. |
| `data` | `Map<String, dynamic>` | Required | Data map to be sent as JSON. |
| `timeout` | `Duration` | `20 seconds` | Request is canceled (`408`) if it does not finish within the specified duration. |
| `maxBytes` | `int` | `1048576` (1 MB) | Maximum byte size of the sent JSON body. |

> `Client.send` does not allow requests to external addresses (`https://...` or `//...`) and automatically adds the `X-Tutisella-Request: 1` header to the request it sends.

## 2. Reading and replying to a request on the server

Inside `handle` on the server, `Server.read(request)` is used to read the incoming JSON body, and `Server.reply(...)` is used to return a JSON response.

```dart
Tutisella().init(
  pages,
  handle: (request) async {
    final path = '/${request.url.path}';
    if (path == '/api/profile') {
      final body = await Server.read(request);
      if (body == null) {
        return null;
      }
      final name = body['name']?.toString().trim() ?? '';
      if (name.isEmpty) {
        return Server.reply({'error': 'Name cannot be empty.'}, statusCode: 400);
      }
      return Server.reply({'ok': true, 'savedName': name});
    }
    return null;
  },
);
```

### What does `Server.read` check automatically?

When `Server.read` is called, it does not just read the body; it also performs basic security and format checks on its own:

- Expects the request method to be `POST` (`405` otherwise).
- Verifies the `X-Tutisella-Request: 1` header and `same-origin` origin (`403` on mismatch).
- Requires the `Content-Type` header to be `application/json` (`415` otherwise).
- Prevents the body size from exceeding `maxBytes` and the read duration from exceeding `timeout` (`413` and `408`).
- Enforces that the JSON body is a `Map<String, dynamic>` object (`400` otherwise).

If any of these rules are violated, `Server.read` returns `null`, and upon exiting `handle`, Tutisella! automatically sends a `{"error": "..."}` JSON response with the corresponding HTTP status code.

### `Server.read` and `Server.reply` parameters

| Method | Parameter | Default | Description |
|---|---|---|---|
| `Server.read` | `maxBytes` | `1048576` (1 MB) | Maximum accepted JSON body size. |
| `Server.read` | `timeout` | `10 seconds` | Stream read timeout. |
| `Server.read` | `allowedOrigin` | `null` | Optional custom origin address validation. |
| `Server.reply` | `data` | Required | JSON map to write to the response body. |
| `Server.reply` | `statusCode` | `200` | HTTP status code. |

## 3. Handling errors with return values

A service function can return `null` on failure. The caller checks the result and returns an error message and HTTP status through `Server.reply`; `return` prevents the operation from continuing.

```dart
import 'package:tutisella/tutisella.dart';

Future<Map<String, dynamic>?> loadUser(String id) async {
  if (id.isEmpty) return null;
  return {'id': id, 'name': 'Ada'};
}

Future<Response?> handleUser(Request request) async {
  if (request.url.path != 'api/user') return null;
  final user = await loadUser(request.url.queryParameters['id'] ?? '');
  if (user == null) {
    return Server.reply({'error': 'User ID is required.'}, statusCode: 400);
  }
  return Server.reply(user);
}
```

Pass `handleUser` to `init()` as `handle: handleUser`. If `id` is empty in an `/api/user` request, the handler returns an error message with status `400`. Returning `null` for other paths continues normal routing. This handles application errors explicitly without throwing exceptions.

## 4. What happens when `Client.send` returns an error?

If the server returns an HTTP status code other than `2xx` or the network connection drops, `Client.send` does not throw an exception; it logs the error to the client console in `[STATUS] message` format and returns `null`. This allows you to display a safe notification to the user with an `if (res == null)` check.

## 5. Server and client

`Client.send` is only meaningful in the browser; if called on the server, it logs a warning and returns `null`. Meanwhile, `Server.read` and `Server.reply` can only be used on the server side inside `handle`.

If an `X-Tutisella-Request: 1` request is not handled by any `handle` branch and returns `null`, the server automatically returns a `{"error": "Action not found."}` JSON response with status code `404`.

## Summary

| Need | Use |
|---|---|
| Send JSON from browser to server | `await Client.send('/api/yol', {...})` |
| Read JSON body on server | `await Server.read(request)` |
| Return JSON response from server | `Server.reply({...}, statusCode: 200)` |
| Exit from a handler with an HTTP error | `return Server.reply({'error': 'User ID is required.'}, statusCode: 400);` |
