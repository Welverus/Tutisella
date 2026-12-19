# Capturing with Handle

When you visit a website, your browser sends an HTTP request to the corresponding server. The server evaluates this request and returns an HTTP response.

This response can be an HTML document, JSON data, an image, a file, or plain text.

When you define a `Page` in Tutisella!, tasks such as evaluating incoming requests and generating the corresponding HTML document are performed automatically.

However, in some cases, you may want to fetch data from a database before the page is built, check the user's permissions, or return an API response directly.

You can perform these operations with the `handle` function.

## 1. What is handle?

`handle` is a function that allows you to process incoming HTTP requests to the Tutisella! server at the application level.

It is passed as a parameter to the `Tutisella().init()` method when starting your application.

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

void main() {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
    handle: (request) async {
      print(request.url.path);

      return null;
    },
  );
}
```

In this example, we print the path of every request that reaches the `handle` function to the server console.

When you visit `http://localhost:8884/about` from your browser, you can see output similar to the following in the console.

```text
about
main.js
```

Keep in mind that when you visit a web page, the browser may send multiple HTTP requests. JavaScript files, images, and other resources can be fetched via separate HTTP requests.

### Definition of the handle function

In the Tutisella! source code, `handle` is defined as follows.

```dart
FutureOr<Response?> Function(Request request)? handle
```

We can draw four important conclusions from this definition.

- Using `handle` is optional.
- It takes a `Request` object as a parameter.
- It can run synchronously or asynchronously.
- It can return a `Response` object or `null`.

[View source code | Tutisella! server configuration](https://github.com/Welverus/Tutisella/blob/main/lib/src/services/initialize.dart)

## 2. Request and Response

Tutisella! uses the [Shelf](https://pub.dev/packages/shelf) package from the Dart ecosystem to manage HTTP requests and responses.

Therefore, you can use the `Request` and `Response` classes directly through Tutisella!.

### Request

`Request` represents the HTTP request sent from the client to the server.

Suppose the following URL is visited.

```text
http://localhost:8884/books/42?lang=tr&view=detail
```

We can access various details about this request as follows.

```dart
handle: (request) async {
  print(request.method);
  print(request.url.path);
  print(request.url.pathSegments);
  print(request.url.queryParameters);
  print(request.requestedUri);
  print(request.headers);

  return null;
},
```

| Property | Example value |
|---|---|
| `request.method` | `GET` |
| `request.url.path` | `books/42` |
| `request.url.pathSegments` | `[books, 42]` |
| `request.url.queryParameters` | `{lang: tr, view: detail}` |
| `request.requestedUri` | `http://localhost:8884/books/42?lang=tr&view=detail` |
| `request.headers` | HTTP request headers |

There is one detail here you should pay special attention to.

The `request.url.path` value does not start with a `/` character. The `path` value we use in the `Page` class, on the other hand, starts with a `/` character.

```dart
// Request
request.url.path == 'books/42'

// Page
Page(path: '/books/42')
```

For a request made to the home page, `request.url.path` will be an empty `String`.

[Dart Shelf | Request documentation](https://pub.dev/documentation/shelf/latest/shelf/Request-class.html)

### Response

`Response` represents the HTTP response that the server will send to the client.

Let's create a simple example.

```dart
handle: (request) async {
  if (request.url.path == 'hello') {
    return Response.ok('Hello World!');
  }

  return null;
},
```

Now, when you visit `http://localhost:8884/hello`, you will see the following text.

```text
Hello World!
```

We did not need to define any `Page` for this operation.

The `Response` class provides various constructors corresponding to different HTTP status codes.

| Usage | HTTP code | Description |
|---|---|---|
| `Response.ok()` | `200` | The request was processed successfully. |
| `Response.movedPermanently()` | `301` | The resource has been moved permanently. |
| `Response.found()` | `302` | The client is redirected to another URL. |
| `Response.badRequest()` | `400` | Bad request. |
| `Response.forbidden()` | `403` | Access permission is missing. |
| `Response.notFound()` | `404` | Resource not found. |
| `Response.internalServerError()` | `500` | An error occurred inside the server. |

You can also create a custom HTTP response.

```dart
return Response(
  201,
  body: 'Record created successfully.',
  headers: {
    'Content-Type': 'text/plain; charset=utf-8',
  },
);
```

[Dart Shelf | Response documentation](https://pub.dev/documentation/shelf/latest/shelf/Response-class.html)

## 3. What does return null mean?

To understand how the `handle` function works, we need to understand the role of the `return null` statement.

```dart
handle: (request) async {
  if (request.url.path == 'hello') {
    return Response.ok('Hello!');
  }

  return null;
},
```

In this example, we handle the request sent to `/hello` ourselves. We leave the processing of all other requests to Tutisella!.

| Returned value | Behavior |
|---|---|
| `Response` | The prepared HTTP response is sent to the client. |
| `Server.getPage()` | The corresponding page is rendered and an HTTP response is returned. |
| `Server.reply()` | An HTTP response in JSON format is returned. |
| `null` | Tutisella!'s default handling continues for normal HTTP requests. |

For example, the following usage can prevent the application from working.

```dart
handle: (request) async {
  if (request.url.path == 'hello') {
    return Response.ok('Hello!');
  }

  return Response.notFound('Not found.');
},
```

Because we ended up sending a `404` response to every path except `/hello`. This includes our registered pages, the `/main.js` file, and our resources served under `/assets/`.

For requests you do not handle specially, you should generally use `return null`.

> For custom Tutisella! requests sent via `Client.send()` that have no matching handler, the server automatically generates a JSON error response with a `404` status code.

## 4. Checking HTTP methods

When evaluating an HTTP request, in addition to the path, we can also check which method was used to send the request.

| HTTP method | General purpose |
|---|---|
| `GET` | Read a resource |
| `POST` | Send data or create a new resource |
| `PUT` | Update a resource completely |
| `PATCH` | Update a resource partially |
| `DELETE` | Delete a resource |
| `HEAD` | Retrieve the response headers of a resource |

It is possible to perform different operations on the same path.

```dart
handle: (request) async {
  if (request.url.path == 'api/books') {
    switch (request.method) {
      case 'GET':
        return Response.ok('Books listed.');

      case 'POST':
        return Response.ok('Add book request received.');

      default:
        return Response(
          405,
          headers: {'Allow': 'GET, POST'},
        );
    }
  }

  return null;
},
```

In this example, the `/api/books` path only accepts `GET` and `POST` methods.

When an unsupported method is used, a `405 Method Not Allowed` response is sent.

## 5. Returning a page with Server.getPage

Suppose we want to create a book detail page.

When a user visits `/books/42`, we want the server to find the corresponding book and generate a page using the book's details.

First, let's define our page in `app.dart`.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/books/:id',
    builder: (data) {
      return [
        .h1(data['title'] as String),
        .p(data['author'] as String),
        .p('Book ID: ${data['routeParams']['id']}'),
      ];
    },
  ),
];
```

Now let's create a sample data source in the file where we start our application.

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

const books = {
  '42': {
    'title': 'Çalıkuşu',
    'author': 'Reşat Nuri Güntekin',
  },
  '43': {
    'title': 'Kürk Mantolu Madonna',
    'author': 'Sabahattin Ali',
  },
};

void main() {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
    handle: (request) async {
      final parts = request.url.pathSegments;

      if (parts.length == 2 && parts.first == 'books') {
        if (request.method != 'GET' &&
            request.method != 'HEAD') {
          return Response(
            405,
            headers: {'Allow': 'GET, HEAD'},
          );
        }

        final id = parts[1];
        final book = books[id];

        if (book == null) {
          return Response.notFound('Book not found.');
        }

        return Server.getPage(
          '/${request.url.path}',
          data: book,
        );
      }

      return null;
    },
  );
}
```

Now, when we visit `/books/42`, the following content will be generated.

```text
Çalıkuşu
Reşat Nuri Güntekin
Book ID: 42
```

### What happened in the background?

1. The browser sent an HTTP request to `/books/42`.
2. The `handle` function evaluated the request path.
3. The value `42` was obtained via `pathSegments`.
4. The corresponding book was found in the data source.
5. The book information was passed to the `Server.getPage()` method.
6. Tutisella! matched the `/books/:id` page.
7. The page's `builder` function was executed.
8. The generated HTML document was sent to the browser.

As a result of these operations, the `data` object received by the `builder` function has the following structure.

```json
{
  "title": "Çalıkuşu",
  "author": "Reşat Nuri Güntekin",
  "routeParams": {
    "id": "42"
  }
}
```

We passed the `title` and `author` values ourselves. The `routeParams` field was automatically created by Tutisella! from the dynamic page path.

In a real application, you can use a database, file system, or external service instead of the `books` variable in our example.

[View source code | Server.getPage](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/server.dart)

[View source code | Page rendering](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart)

## 6. Returning a page and redirecting

There is an important rule you should pay attention to when using `Server.getPage()`.

Tutisella! requires the path of the incoming request to match the path of the page to be rendered.

For example, for a request to `/books/42`, the following usage is correct.

```dart
return Server.getPage(
  '/books/42',
  data: book,
);
```

However, the following usages cause a path mismatch.

```dart
return Server.getPage('/books/:id');
```

```dart
return Server.getPage('/404');
```

In this case, Tutisella! returns a response with status code `400`.

When working with dynamic paths, you can use the current request path.

```dart
return Server.getPage(
  '/${request.url.path}',
  data: book,
);
```

If you actually want to redirect the user to another URL, you can use HTTP redirects.

```dart
handle: (request) async {
  if (request.url.path == 'old-profile') {
    return Response.found('/profile');
  }

  return null;
},
```

After receiving the `302` response, the browser sends a new request to `/profile`.

[View source code | Page path validation](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/services/initialize.dart#L164-L183)

## 7. Reading query parameters

Query parameters are additional information sent after the `?` character in a URL.

```text
/search?q=dart&page=2&limit=10
```

You can access these parameters via `request.url.queryParameters`.

```dart
handle: (request) async {
  if (request.url.path == 'search') {
    final params = request.url.queryParameters;

    final query = params['q'] ?? '';
    final page = int.tryParse(params['page'] ?? '') ?? 1;
    final limit = int.tryParse(params['limit'] ?? '') ?? 10;

    return Server.getPage(
      '/search',
      data: {
        'query': query,
        'page': page,
        'limit': limit,
      },
    );
  }

  return null;
},
```

Then we can use this data in the corresponding page.

```dart
Page(
  path: '/search',
  builder: (data) => [
    .h1('Search Results'),
    .p('Search term: ${data['query']}'),
    .p('Page: ${data['page']}'),
    .p('Result limit: ${data['limit']}'),
  ],
)
```

Query parameters are obtained as `String`. When working with numeric values, you must perform type conversion and also validate acceptable value ranges.

## 8. Creating a JSON response with Server.reply

You can build your own API services inside Tutisella!.

The `Server.reply()` method converts the `Map<String, dynamic>` object passed to it into JSON format and sends it to the client along with the appropriate HTTP headers.

```dart
handle: (request) async {
  if (request.url.path == 'api/status' &&
      request.method == 'GET') {
    return Server.reply({
      'success': true,
      'message': 'Server is running.',
      'version': '1.0.0',
    });
  }

  return null;
},
```

When we visit `/api/status`, we receive the following JSON response.

```json
{
  "success": true,
  "message": "Server is running.",
  "version": "1.0.0"
}
```

You can also specify the HTTP status code yourself.

```dart
return Server.reply(
  {
    'success': false,
    'error': 'Book not found.',
  },
  statusCode: 404,
);
```

By default, `Server.reply()` uses the `200` status code and generates the following HTTP headers.

```http
Content-Type: application/json; charset=utf-8
Cache-Control: no-store
X-Content-Type-Options: nosniff
```

## 9. Receiving data from the client with Server.read

Tutisella! provides three mutually compatible methods for performing JSON-based data exchange between the client and the server.

| Method | Environment | Purpose |
|---|---|---|
| `Client.send()` | Client | Sends data to the server. |
| `Server.read()` | Server | Validates the incoming request and reads the JSON data. |
| `Server.reply()` | Server | Sends a JSON response to the client. |

Let's prepare a book lookup service using the `books` data source we created in our previous book example.

### Server side

```dart
handle: (request) async {
  if (request.url.path == 'api/books/find') {
    final body = await Server.read(request);

    if (body == null) return null;

    final id = body['id'];

    if (id is! String || id.isEmpty) {
      return Server.reply(
        {'error': 'Invalid book ID.'},
        statusCode: 400,
      );
    }

    final book = books[id];

    if (book == null) {
      return Server.reply(
        {'error': 'Book not found.'},
        statusCode: 404,
      );
    }

    return Server.reply(book);
  }

  return null;
},
```

### Client side

```dart
Block.button(
  text: 'Fetch book',
  onClick: (details) async {
    final result = await Client.send(
      '/api/books/find',
      {'id': '42'},
    );

    if (result == null) return;

    print(result['title']);
    print(result['author']);
  },
)
```

When the button is clicked, the client sends a `POST` request to the server. The server validates the request, finds the corresponding book, and returns the result in JSON format.

```json
{
  "title": "Çalıkuşu",
  "author": "Reşat Nuri Güntekin"
}
```

The page does not need to reload during this operation.

When the request fails or the server returns an unsuccessful HTTP status code, `Client.send()` logs the error and returns `null`.

### What checks does Server.read perform?

`Server.read()` performs several validations before reading the incoming data.

| Check | Default behavior |
|---|---|
| HTTP method | Only `POST` is accepted. |
| Content type | Must be `application/json`. |
| Tutisella! request header | Looks for `X-Tutisella-Request: 1`. |
| Request origin | Origin and same-origin checks are performed. |
| Maximum data size | 1 MiB |
| Timeout | 10 seconds |
| Data structure | Must be a JSON object. |

You can change some parameters according to your needs.

```dart
final body = await Server.read(
  request,
  maxBytes: 524288,
  timeout: const Duration(seconds: 5),
);
```

When validation fails, `Server.read()` evaluates to `null`. Tutisella! automatically prepares the corresponding HTTP error response.

Therefore, you should perform the following check after the read operation.

```dart
if (body == null) return null;
```

These checks do not replace user authentication or authorization.

[View source code | Server.read and Server.reply](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/server.dart)

[View source code | Client.send](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/client_web.dart)

## 10. How does handle work in the background?

We can simplify and illustrate the general request processing order of the Tutisella! server as follows.

```text
HTTP Request
    │
    ├── Health check
    │
    ├── Request queue
    │
    ├── Session management
    │
    ├── Tutisella! internal services
    │
    ├── Server.dispatch()
    │       │
    │       └── handle(request)
    │               │
    │               ├── Response → Send response
    │               │
    │               └── null → Default behavior
    │
    ├── Deployment configuration files
    │
    ├── /assets/
    │
    ├── /main.js
    │
    └── Page matching and HTML generation
```

Tutisella!'s internal services such as file uploads, client logs, and development version checks can be evaluated before the `handle` function.

Application-level request handling is managed by the `Server.dispatch()` method.

This method uses Dart's [Zone](https://api.dart.dev/dart-async/Zone-class.html) mechanism to create an execution context specific to each request.

In this way, static methods such as `Server.getPage()` and `Server.read()` can access information belonging to the request currently being processed.

Additionally, when an uncaught error occurs inside `handle`, `Server.dispatch()` logs the error and attempts to generate an appropriate HTTP error response.

[View source code | Server.dispatch algorithm](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/network/server.dart#L124-L156)

## 11. Organizing server code

As your application grows, defining all operations directly inside `init()` can make the code harder to read.

You can move the `handle` function into a separate file.

```text
bin/
├── my_app.dart
├── app.dart
├── server/
│   ├── handle.dart
│   ├── books.dart
│   └── authentication.dart
└── app/
    └── pages/
        ├── home.dart
        └── books.dart
```

### server/handle.dart

```dart
import 'package:tutisella/tutisella.dart';

Future<Response?> handleRequest(Request request) async {
  final path = request.url.path;

  if (path == 'api/status') {
    return Server.reply({
      'online': true,
    });
  }

  return null;
}
```

### my_app.dart

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';
import 'server/handle.dart';

void main() {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
    handle: handleRequest,
  );
}
```

This allows you to manage server operations and the user interface in separate files.

## 12. Security considerations

The `handle` function runs on the server side. Therefore, database connections, private API keys, authentication, and authorization operations can be performed here or in files used exclusively by the server.

However, you must remember that all data you send to the client can be inspected by the user.

For example, the following usage is not secure.

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': 'JeaFriday',
    'password': 'secret-password',
    'apiKey': 'secret-api-key',
  },
);
```

Tutisella! converts the data passed to the page into JSON format, encodes it with Base64, and embeds it into the generated HTML document.

Base64 is not an encryption method. Even data that you do not display in the user interface can still be read by the user.

You should only send the information that the client needs.

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': 'JeaFriday',
  },
);
```

In addition, you should pay attention to the following rules.

- Validate all data coming from the client on the server side.
- Check whether the user is authorized to perform the corresponding operation.
- Do not send sensitive information via `Server.reply()` or `Server.getPage()`.
- Do not import server-only files from `app.dart`.
- Do not expose database errors or internal error details directly to the user.

Tutisella! also has a mechanism that checks server and client dependencies during compilation.

[View source code | Dependency check](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/dependency_check.dart)

## Summary

`handle` allows you to programmatically manage the HTTP requests of your Tutisella! application.

| Need | Method to use |
|---|---|
| Get the request path | `request.url.path` |
| Get path segments | `request.url.pathSegments` |
| Read query parameters | `request.url.queryParameters` |
| Get the HTTP method | `request.method` |
| Return a text response | `Response.ok()` |
| Render a page | `Server.getPage()` |
| Read JSON data | `Server.read()` |
| Return a JSON response | `Server.reply()` |
| Redirect to another URL | `Response.found()` |
| Continue default behavior | `return null` |

With this structure, you can create dynamic web pages, perform database operations, and develop your own HTTP API services within the same Tutisella! application.
