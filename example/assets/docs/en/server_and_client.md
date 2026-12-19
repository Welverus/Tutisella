# Server and Client Communication

When developing an application with Tutisella!, we write both our server-side and client-side code in the Dart programming language. However, these pieces of code run in different execution environments with different permissions.

The server can connect to a database, access the file system, and use private API keys. The client, on the other hand, runs in the user's browser and is responsible for managing the user interface.

Understanding the boundaries between these two execution environments is essential for building a secure and maintainable Tutisella! application.

In this section, we will examine how client code is compiled, how the server and client communicate, and how sensitive information should be protected.

## 1. What are the server and client?

One of the widely used architectures in web applications is called **Client-Server Architecture**.

In this architecture, the client requests a service, and the server evaluates the request to generate an appropriate response.

```text
┌─────────────────────┐
│       Client        │
│                     │
│  User interface     │
│  Browser events     │
│  DOM management     │
└──────────┬──────────┘
           │
           │ HTTP Request
           ▼
┌─────────────────────┐
│       Server        │
│                     │
│  Database           │
│  Authorization      │
│  Business logic     │
└──────────┬──────────┘
           │
           │ HTTP Response
           ▼
        Client
```

We can classify the responsibilities of these two environments within Tutisella! as follows.

| Operation | Server | Client |
|---|---|---|
| Generating the initial HTML document | Yes | No |
| Re-evaluating the user interface | Yes | Yes |
| Listening for button clicks | No | Yes |
| Connecting directly to the server database | Yes | No |
| Storing private API keys | Yes | No |
| Managing browser history | No | Yes |
| Accessing the server file system | Yes | No |
| Verifying user permissions | Yes | Not trustworthy |
| Accessing IndexedDB data in the browser | No | Yes |

**You should always keep in mind that code running on the client side can be inspected, modified, and spoofed by the user.**

## 2. Execution architecture of Tutisella!

When creating a Tutisella! project, we encountered the following file structure.

```text
my_app/
├── bin/
│   ├── my_app.dart
│   └── app.dart
├── assets/
└── pubspec.yaml
```

Here, two different Dart files take on important roles.

### my_app.dart

This is the server-side entry point of the application.

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

void main() {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
  );
}
```

This file runs on the Dart VM.

Database connections, server services, private configurations, and HTTP request handling can be organized through this file.

### app.dart

This file defines the pages and user interface of the application.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      Block.h1('Hello World!'),
      Block.button(
        text: 'Click',
        onClick: (details) {
          print('Button clicked.');
        },
      ),
    ],
  ),
];
```

There is a very important detail here.

**`app.dart` is used by both the server and the client.**

The server uses the page definitions in this file to generate the HTML document. The client uses the JavaScript-compiled version of the same page definitions to manage UI interactions.

```text
                  app.dart
                     │
          ┌──────────┴──────────┐
          ▼                     ▼
      Dart VM              JavaScript
          │                     │
          ▼                     ▼
   HTML generation       DOM management
   Page creation         Event handling
   Server operations     UI updates
```

Therefore, `app.dart` and its dependencies included in the client build must be suitable for running in a browser environment.

## 3. How is client code compiled?

Suppose we run our Tutisella! application with the following command.

```bash
dart run bin/my_app.dart
```

The `main()` function runs and the `Tutisella().init()` method is called.

During this process, Tutisella! starts its own build pipeline to generate the JavaScript file to be used on the client side.

The client compilation operations of Tutisella! are handled by the `compileClient()` function.

### Step 1 | Locating the app.dart file

First, Tutisella! determines the directory where the application's entry file is located.

In the source code, this operation is performed as follows.

```dart
final directory = File.fromUri(Platform.script).parent;
final app = File("${directory.path}/app.dart");
```

Then it checks whether the `app.dart` file exists.

If this file cannot be found, the compilation process is halted.

This is why `app.dart` must be located in the same directory as the entry file.

### Step 2 | Creating a temporary entry file

In order for Dart code to be compiled to JavaScript, a client-specific entry point is required.

Tutisella! generates this entry point automatically.

The simplified content of the generated temporary file is as follows.

```dart
import 'package:tutisella/client.dart';

import '../app.dart';

void main() {
  initClient(
    pages,
    buildId: '...',
  );
}
```

Here, `my_app.dart`, the server entry file of the application, is not imported.

Client compilation is performed through `app.dart` and the dependencies it requires.

### Step 3 | Checking dependencies

Before compiling, Tutisella! inspects file dependencies on both the server and client sides.

It attempts to detect libraries unsuitable for the client environment as well as unauthorized shared files.

We will examine this process in detail in the upcoming sections.

### Step 4 | Generating the JavaScript output

When the dependency check completes successfully, the Dart SDK's JavaScript compiler is executed.

The simplified command equivalent of what Tutisella! performs is as follows.

```bash
dart compile js main.dart -o main.js
```

After compilation finishes, it verifies that the source files did not change during compilation, and the approved output is moved to the following location.

```text
build/
└── main.js
```

You do not need to perform these steps manually. Tutisella! manages the entire process automatically.

[View source code | compileClient](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile.dart)

[Dart | Compiling to JavaScript](https://dart.dev/tools/dart-compile)

## 4. Which code is sent to the browser?

Suppose we have the following project structure.

```text
bin/
├── my_app.dart
├── app.dart
├── server/
│   ├── database.dart
│   ├── authentication.dart
│   └── configuration.dart
└── app/
    ├── home_page.dart
    ├── profile_page.dart
    └── components/
        └── profile_card.dart
```

Assume our server entry file has the following dependencies.

```dart
// my_app.dart

import 'package:tutisella/tutisella.dart';

import 'app.dart';
import 'server/database.dart';
import 'server/authentication.dart';
import 'server/configuration.dart';
```

And let our `app.dart` file use the following dependencies.

```dart
// app.dart

import 'package:tutisella/tutisella.dart';

import 'app/home_page.dart';
import 'app/profile_page.dart';
```

In this case, the dependency relationship will generally look like this.

```text
my_app.dart
├── server/database.dart
├── server/authentication.dart
├── server/configuration.dart
└── app.dart
    ├── app/home_page.dart
    └── app/profile_page.dart
        └── app/components/profile_card.dart
```

The client compiler evaluates the dependencies reachable from `app.dart` and selected for the client.

| File | Included in client build? |
|---|---|
| `my_app.dart` | No |
| `server/database.dart` | No |
| `server/authentication.dart` | No |
| `server/configuration.dart` | No |
| `app.dart` | Yes |
| `app/home_page.dart` | Yes |
| `app/profile_page.dart` | Yes |
| `app/components/profile_card.dart` | Yes |

This table applies to the dependency structure we created above.

Merely placing a file inside a directory named `server` does not provide security on its own. What matters is which code imports that file.

For example, the following usage is incorrect.

```dart
// app.dart

import 'server/database.dart';
```

Similarly, a transitive dependency can also cause a problem.

```text
app.dart
└── profile_page.dart
    └── profile_card.dart
        └── database.dart
```

Even though `app.dart` does not directly import `database.dart`, that file is still reached through the dependency chain.

## 5. DependencyCheck and security inspection

Tutisella! uses a dependency checking mechanism called `DependencyCheck` to reduce the risk of server-specific code accidentally being included in the client build.

This mechanism inspects Dart source code via AST.

### What is an AST?

AST stands for **Abstract Syntax Tree**.

It provides a structural representation of source code written in a programming language.

For example, consider the following Dart code.

```dart
import 'database.dart';

void main() {
  connectDatabase();
}
```

A greatly simplified AST representation of this code can be thought of as follows.

```text
CompilationUnit
├── ImportDirective
│   └── database.dart
└── FunctionDeclaration
    ├── main
    └── MethodInvocation
        └── connectDatabase
```

During dependency inspection, Tutisella! specifically examines the following Dart directives.

- `import`
- `export`
- `part`
- Conditional imports and exports

After this inspection, dependency lists for the server and client are constructed.

```text
Server dependencies
         │
         ├── database.dart
         ├── authentication.dart
         └── book.dart
                   │
                   └── Shared dependency
                   │
Client dependencies
         │
         ├── book.dart
         ├── home_page.dart
         └── profile_page.dart
```

Tutisella! compares the two dependency lists while taking into account its own shared framework dependencies and permitted files.

If an unauthorized conflict is detected, the compilation process is aborted.

In addition, SDK libraries that cannot be used on the client are also checked.

For example, the following library cannot be used in client code because it can access the server file system and operating system resources.

```dart
import 'dart:io';
```

> Dependency checking is a helpful mechanism for security. It cannot automatically tell whether a variable contains a password or an API key. The responsibility of storing sensitive data in the right environment belongs to the developer.

[View source code | DependencyCheck](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/dependency_check.dart)

## 6. Using shared code with SharedFiles

In some cases, we may need the same data models or helper functions on both the server and client sides.

For example, consider the following Dart class representing a book.

```dart
class Book {
  final String id;
  final String title;
  final String author;

  const Book({
    required this.id,
    required this.title,
    required this.author,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'author': author,
  };

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: json['id'] as String,
      title: json['title'] as String,
      author: json['author'] as String,
    );
  }
}
```

Suppose we store this class in the following location.

```text
bin/
├── my_app.dart
├── app.dart
└── shared/
    └── book.dart
```

We can allow this file, which we will use on both the server and client sides, via `sharedFiles`.

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'shared/book.dart',
  ],
);
```

File paths are resolved relative to the directory containing the server entry file.

### Which files can be shared?

| File contents | Appropriate to share? |
|---|---|
| Data models | Yes |
| Mathematical calculations | Yes |
| Date formatting functions | Yes |
| General validation functions | Yes |
| Public constant values | Yes |
| Database connection details | No |
| Private API keys | No |
| Secret keys used for encryption | No |
| Server-specific authentication services | No |

The `sharedFiles` parameter allows a file to be used in common. It does not hide or encrypt the information inside the file.

When you encounter a dependency error, you should inspect the contents and dependencies of the file before adding it directly to the `sharedFiles` list.

## 7. How does the same package work in two different environments?

You may have noticed that we use the following package on both the server and client sides.

```dart
import 'package:tutisella/tutisella.dart';
```

So how does the same package manage features across two completely different execution environments?

Tutisella! uses Dart's **Conditional Exports** feature for this purpose.

For example, in the source code, the `Client` class is exported as follows.

```dart
export 'src/utils/network/client_server.dart'
    if (dart.library.js_interop)
        'src/utils/network/client_web.dart';
```

Different files are selected depending on the compilation environment.

```text
                 Client
                    │
        ┌───────────┴───────────┐
        ▼                       ▼
     Server                  Browser
        │                       │
client_server.dart       client_web.dart
```

On the browser side, `Client.send()` performs a real HTTP request.

Its server-side counterpart indicates that this method can only be used in the browser and returns `null`.

A similar approach is used in the following structures as well.

- `Navigator`
- `State`
- `Session`
- `Assets`
- `TutisellaDB`
- Picker systems
- Animation systems

Thanks to this mechanism, implementations suited to different execution environments can be selected through the same Dart interface.

[View source code | Tutisella! conditional exports](https://github.com/Welverus/Tutisella/blob/main/lib/tutisella.dart)

[Dart | Conditionally importing and exporting library files](https://dart.dev/tools/pub/create-packages#conditionally-importing-and-exporting-library-files)

## 8. What happens on the first page request?

Suppose a user visits our website for the first time.

```text
http://localhost:8884/profile
```

The browser sends an HTTP request to that address.

The server evaluates the request, finds the matching page, and runs the `builder` function to generate the HTML document.

This method is called **Server-Side Rendering (SSR)**.

```text
Browser
    │
    │ GET /profile
    ▼
Tutisella! Server
    │
    ├── handle()
    ├── Page matching
    ├── builder(data)
    ├── Block.toHTML()
    └── HTML document
            │
            ▼
         Browser
```

After receiving the HTML document, the browser loads the JavaScript file inside it.

```html
<script defer src="/main.js"></script>
```

In a real application, a build ID can also be appended to the file address.

When the JavaScript runs, Tutisella! performs the client-side initialization steps.

1. Checks the build IDs of the HTML document and the JavaScript output.
2. Reads the page data sent by the server.
3. Re-evaluates the `Block` structure of the current page.
4. Attaches event listeners to the corresponding HTML elements.
5. Initializes the navigation system.
6. Runs the `pageStarted` function, if defined.

Making a server-rendered HTML document interactive on the client side is generally described by the concept of **hydration**.

### Why does the builder function run more than once?

Let's examine the following example.

```dart
Page(
  path: '/',
  builder: (data) {
    print('Building page.');

    return [
      Block.h1('Home Page'),
    ];
  },
)
```

This function can run both when the server generates the HTML document and when the client prepares the interface.

It can also be re-evaluated during `setState()` calls and in-app page transitions.

Therefore, you should avoid performing operations with side effects inside `builder`, such as the following.

- Inserting a new record into the database.
- Initiating a payment transaction.
- Sending an email.
- Repeatedly creating new timers.
- Sending an HTTP request on every evaluation.

The primary responsibility of the `builder` function is to construct the user interface from the existing data.

[View source code | Server-side HTML generation](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart)

[View source code | Client initialization mechanism](https://github.com/Welverus/Tutisella/blob/main/lib/client.dart)

[View source code | Reactive client](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart)

## 9. Transferring data from the server to the client

To pass data obtained on the server to a page, we can use the `Server.getPage()` method.

```dart
handle: (request) async {
  if (request.url.path == 'profile') {
    return Server.getPage(
      '/profile',
      data: {
        'username': 'JeaFriday',
        'level': 15,
      },
    );
  }

  return null;
},
```

Then we can use this data inside `app.dart`.

```dart
Page(
  path: '/profile',
  builder: (data) => [
    Block.h1(data['username']),
    Block.p('Level: ${data['level']}'),
  ],
)
```

So how is this data transferred between the server and the client?

Tutisella! first converts the `data` object passed to the page into JSON format.

```dart
final json = jsonEncode(data);
```

Then it applies UTF-8 and Base64 encoding.

```dart
final encodedData = base64Encode(
  utf8.encode(json),
);
```

The resulting value is inserted into the `head` section of the HTML document.

```html
<meta
  name="tutisella-page-data"
  content="..."
>
```

When the client initializes, this data is read, decoded, and converted back into a Dart `Map` object.

```dart
final data = jsonDecode(
  utf8.decode(
    base64Decode(encodedData),
  ),
);
```

Thus, both the server and the client can build the interface from the same page data.

### Is Base64 secure?

**Base64 is an encoding method. It does not provide cryptographic confidentiality.**

Base64 data sent to the browser can be decoded easily.

The following usage causes a serious security issue.

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': 'JeaFriday',
    'password': 'secret-password',
    'privateApiKey': 'secret-key',
  },
);
```

Even if you only display the `username` value inside `builder`, the other fields are still included in the HTML document.

Therefore, you should only send the fields that the client needs.

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': user.username,
    'profileImage': user.profileImage,
  },
);
```

Additionally, the data sent must be serializable to JSON format.

## 10. Sending requests to the server with Client.send

After the user visits the page, they may need to communicate with the server again.

For example:

- Checking the stock status of a product.
- Updating user information.
- Adding a book to favorites.
- Performing a user login.
- Fetching search results.

Tutisella! provides three core methods for these operations.

| Method | Execution environment | Purpose |
|---|---|---|
| `Client.send()` | Client | Sends JSON data to the server. |
| `Server.read()` | Server | Validates the HTTP request and reads the data. |
| `Server.reply()` | Server | Creates a response in JSON format. |

The communication flow proceeds as follows.

```text
Client                             Server
   │                                  │
   │ Client.send()                    │
   │─────────────────────────────────►│
   │          HTTP POST               │
   │                                  │
   │                          Server.read()
   │                                  │
   │                          Operations
   │                                  │
   │                         Server.reply()
   │◄─────────────────────────────────│
   │          JSON Response           │
   │                                  │
   ▼                                  ▼
Update UI
```

### Client.send()

```dart
final result = await Client.send(
  '/api/books/find',
  {
    'id': '42',
  },
);
```

This operation sends an HTTP `POST` request to the same origin.

The body of the request is in JSON format.

```json
{
  "id": "42"
}
```

Tutisella! automatically adds the required HTTP headers.

```http
Content-Type: application/json; charset=utf-8
Accept: application/json
X-Tutisella-Request: 1
```

### Server.read()

The request arriving at the server can be read inside `handle`.

```dart
final data = await Server.read(request);

if (data == null) return null;

final id = data['id'];
```

`Server.read()` returns `null` when validation fails. Tutisella! automatically prepares the corresponding error response.

### Server.reply()

Used to send the result of an operation performed on the server back to the client.

```dart
return Server.reply({
  'success': true,
  'title': 'Çalıkuşu',
});
```

On the client side, a successful response is obtained as a `Map<String, dynamic>`.

```dart
if (result != null) {
  print(result['title']);
}
```

On failed HTTP responses, connection errors, or invalid JSON responses, `Client.send()` logs the error and returns `null`.

[View source code | Client.send](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/client_web.dart)

[View source code | Server.read and Server.reply](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/server.dart)

## 11. Practical example: Book stock lookup

Suppose we are developing a bookstore application.

On the server, the title, ID, and total warehouse stock count of a book are stored.

We want the user to find out whether the book is in stock. However, the exact number of copies in the warehouse is private business information.

Let's examine data sharing between the server and client through this example.

### Server | my_app.dart

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

const book = (
  id: '42',
  title: 'Çalıkuşu',
  stock: 7,
);

Future<void> main() async {
  await Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
    handle: handleRequest,
  );
}

Future<Response?> handleRequest(Request request) async {
  if (request.url.path.isEmpty) {
    if (request.method != 'GET' &&
        request.method != 'HEAD') {
      return Response(
        405,
        headers: {'Allow': 'GET, HEAD'},
      );
    }

    return Server.getPage(
      '/',
      data: {
        'id': book.id,
        'title': book.title,
      },
    );
  }

  if (request.url.path != 'api/stock') {
    return null;
  }

  final body = await Server.read(request);

  if (body == null) return null;

  final id = body['id'];

  if (id is! String || id.isEmpty) {
    return Server.reply(
      {'error': 'Invalid book ID.'},
      statusCode: 400,
    );
  }

  if (id != book.id) {
    return Server.reply(
      {'error': 'Book not found.'},
      statusCode: 404,
    );
  }

  return Server.reply({
    'available': book.stock > 0,
  });
}
```

### Client | app.dart

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      Block.h1(data['title'] as String),

      Block.button(
        text: 'Check stock status',
        onClick: (details) async {
          final result = await Client.send(
            '/api/stock',
            {
              'id': data['id'],
            },
          );

          if (result == null) {
            State('status').setText(
              'Could not retrieve stock information.',
            );

            return;
          }

          State('status').setText(
            result['available'] == true
                ? 'In stock.'
                : 'Out of stock.',
          );
        },
      ),

      Block.p(
        '',
        id: 'status',
      ),
    ],
  ),
];
```

### Examining the data flow

When the user visits the home page, the server sends the following page data.

```json
{
  "id": "42",
  "title": "Çalıkuşu"
}
```

When the user clicks the stock check button, the client sends the following data.

```json
{
  "id": "42"
}
```

The server evaluates the stock quantity stored on its own side.

```dart
book.stock > 0
```

Then it sends only the result of the operation to the client.

```json
{
  "available": true
}
```

In this example, we created an intentional separation between the information held by the server and the information accessible to the client.

| Information | Server | Client |
|---|---|---|
| Book ID | `42` | `42` |
| Book title | Çalıkuşu | Çalıkuşu |
| Stock count | `7` | Not sent |
| Stock availability | `true` | `true` |

In a real application, a record retrieved from a database can be used instead of the `book` variable. The core principle of communication will remain the same.

## 12. How should we store sensitive information?

When developing an application, you may need sensitive information such as the following.

- Database username and password
- Private API keys
- Email service credentials
- Payment system keys
- Signing and encryption keys

This information must not be included in the client build.

### Incorrect usage

```dart
// app.dart

const apiKey = 'PRIVATE_API_KEY';
```

If this value is used in a client-side operation, it can be included in the JavaScript output.

Marking the variable as private does not solve this problem either.

```dart
const _apiKey = 'PRIVATE_API_KEY';
```

The `_` character in Dart provides library-level access restriction. It does not guarantee the secrecy of a value inside a compiled application.

### Using server environment variables

You can obtain sensitive information from the server's runtime environment.

```dart
// server/configuration.dart

import 'dart:io';

class ServerConfig {
  static String? get apiKey {
    return Platform.environment['PRIVATE_API_KEY'];
  }
}
```

You must use this file only on the server side.

```dart
// my_app.dart

import 'server/configuration.dart';
```

Before making a service call, you can check the required configuration.

```dart
final apiKey = ServerConfig.apiKey;

if (apiKey == null || apiKey.isEmpty) {
  return Server.reply(
    {'error': 'Service unavailable.'},
    statusCode: 503,
  );
}
```

The client notifies its own server of the operation it wants to perform. The server communicates with the external service using the required private key and sends back to the client only the result that should be shared.

```text
Browser
    │
    │ Operation request
    ▼
Tutisella! Server
    │
    │ Private API key
    ▼
External service
    │
    │ Service response
    ▼
Tutisella! Server
    │
    │ Shareable result
    ▼
Browser
```

[Dart | Platform.environment](https://api.dart.dev/dart-io/Platform/environment.html)

### Be careful with the assets directory

The `assets` directory in a Tutisella! project holds public resources to be served to the browser.

```text
assets/
├── images/
├── fonts/
├── docs/
└── config.json
```

For example, the `config.json` file can be accessed at the following address.

```text
http://localhost:8884/assets/config.json
```

Therefore, you must not store private configuration files, database backups, `.env` files, or secret keys in the `assets` directory.

Reading a file only on the server with `Assets.readFile()` or `Assets.readJson()` does not make that file private.

## 13. Trusting data coming from the client

One of the important security principles in server-client communication is validating all data coming from the client.

Suppose the following request is sent in a shopping application.

```dart
await Client.send(
  '/api/purchase',
  {
    'productId': '42',
    'price': 500,
    'quantity': 1,
  },
);
```

A user can modify this request sent from the browser.

A server that accepts the accuracy of price information solely based on the value sent by the client may process transactions with incorrect prices.

A better approach is for the client to specify the product and quantity it wants to purchase.

```dart
await Client.send(
  '/api/purchase',
  {
    'productId': '42',
    'quantity': 1,
  },
);
```

The server then performs the following operations itself.

1. Authenticates the user.
2. Finds the corresponding product in the database.
3. Checks the validity of the requested quantity.
4. Retrieves the current price from a trusted data source.
5. Checks stock availability.
6. Calculates the total amount.
7. Verifies the user's permission to perform the transaction.
8. Completes the transaction when the required conditions are met.

The same principle applies to user roles and access permissions.

```dart
if (isAdmin) {
  // Display admin panel
}
```

Hiding an admin button on the client side does not mean that the corresponding server operation is blocked for unauthorized users.

**The authorization decision must always be made by the server.**

## 14. Communication checks in Tutisella!

Within Tutisella!, `Client.send()` and `Server.read()` operate according to specific communication rules.

| Check | Default behavior |
|---|---|
| HTTP method | `POST` |
| Content type | `application/json` |
| Request body | JSON object |
| Client request size limit | 1 MiB |
| Server read size limit | 1 MiB |
| Client timeout | 20 seconds |
| Server read timeout | 10 seconds |
| Client request origin | Same origin |
| HTTP redirects | Rejected by `Client.send()`. |

Some validation errors on the server side are represented by the following HTTP status codes.

| HTTP code | Description |
|---|---|
| `400` | Invalid JSON or data structure |
| `403` | Disallowed request origin or missing request header |
| `404` | Target operation not found |
| `405` | Unsupported HTTP method |
| `408` | Request read timeout exceeded |
| `413` | Request size exceeds the limit |
| `415` | Unsupported content type |
| `500` | Unexpected server error |

These checks regulate data transfer and reject certain invalid requests.

However, the presence of the `X-Tutisella-Request` header or a request having the expected JSON structure does not prove the user's identity.

Authentication, session management, access permissions, and application-specific data validation must be implemented separately.

## 15. Recommended project architecture

As your Tutisella! application grows, organizing your server, client, and shared code into separate directories will make the development process easier.

```text
my_app/
│
├── bin/
│   ├── my_app.dart
│   ├── app.dart
│   │
│   ├── server/
│   │   ├── configuration.dart
│   │   ├── database.dart
│   │   ├── handle.dart
│   │   ├── authentication.dart
│   │   └── services/
│   │       ├── book_service.dart
│   │       └── user_service.dart
│   │
│   ├── app/
│   │   ├── pages/
│   │   │   ├── home_page.dart
│   │   │   └── profile_page.dart
│   │   ├── components/
│   │   │   └── book_card.dart
│   │   └── services/
│   │       └── book_client.dart
│   │
│   └── shared/
│       └── models/
│           ├── book.dart
│           └── public_user.dart
│
├── assets/
│   ├── images/
│   ├── fonts/
│   └── docs/
│
├── build/
└── pubspec.yaml
```

This directory structure is an architectural recommendation. Tutisella! does not force you to organize all subdirectories of your application this way.

What matters is managing dependencies between files properly.

```text
          Server             Client
            │                  │
            │                  │
            └───────┬──────────┘
                    ▼
               Shared Code
```

Shared code can be used by both the server and the client. Client code must not import server-specific dependencies.

## Summary

Tutisella! lets you develop both server and client applications using the same programming language. At the same time, there is a clear security boundary between the two execution environments.

When developing a Tutisella! application, you should adopt the following principles.

1. Remember that `app.dart` is used on both the server and the client.
2. Perform server-specific operations in the entry file or server modules.
3. Do not include secrets in client dependencies.
4. Use the `sharedFiles` parameter only for files you intentionally want to share.
5. Assume that all data sent via `Server.getPage()` and `Server.reply()` can be read by the user.
6. Validate data coming from the client on the server side.
7. Make authentication and authorization decisions on the server.
8. Keep only shareable files in the `assets` directory.
9. Do not include sensitive information in error messages or log records.
10. In production, conduct communication between the client and server over HTTPS.

## Source code

If you would like to examine the server and client architecture of Tutisella! in more detail, you can refer to the following source files.

| Source | Responsibility |
|---|---|
| [initialize.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/services/initialize.dart) | Starting the server and handling HTTP requests |
| [compile.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile.dart) | Compiling Dart code to JavaScript |
| [compile_debug.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile_debug.dart) | Recompilation in development mode |
| [dependency_check.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/dependency_check.dart) | AST-based dependency inspection |
| [page_renderer.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart) | HTML generation and transferring page data |
| [client.dart](https://github.com/Welverus/Tutisella/blob/main/lib/client.dart) | Client initialization and logging system |
| [reactive_web.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart) | Client UI and DOM management |
| [server.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/server.dart) | Reading and replying to HTTP requests |
| [client_web.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/client_web.dart) | Sending data from the browser to the server |
| [tutisella.dart](https://github.com/Welverus/Tutisella/blob/main/lib/tutisella.dart) | Platform-specific conditional exports |
