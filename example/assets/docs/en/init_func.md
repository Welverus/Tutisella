# Initialization Function

The entry point where a Dart application starts running is the `main()` function. In Tutisella! applications, we create a `Tutisella` object inside this function and call its `init()` method.

The `init()` method handles a wide range of tasks, from configuring the application and compiling client code to starting the HTTP server and managing incoming requests.

In this section, we will examine the parameters of the `init()` method and the operations that take place during application startup.

## 1. Starting the application

The most basic way to start a Tutisella! application is as follows.

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

void main() {
  Tutisella().init(pages);
}
```

In this usage, Tutisella! uses default values for all configuration options.

During development, we generally recommend using the following configuration.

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

`init()` is an asynchronous method that returns `Future<void>`. If you want to wait for the initialization process to complete, you can use `await`.

```dart
Future<void> main() async {
  await Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
  );
}
```

[Inspect source code | Tutisella class and init method](https://github.com/Welverus/Tutisella/blob/main/lib/src/services/initialize.dart)

## 2. Init parameters

The definition of the `init()` method in the source code is as follows.

```dart
Future<void> init(
  List<Page> Function() pages, {
  PrintLang systemLanguage = PrintLang.enEN,
  List<String> languages = const [],
  String? defaultLanguage,
  bool iWorkJustDesign = false,
  bool isDebugMode = false,
  List<String> sharedFiles = const [],
  Seo seo = const Seo(),
  Map<String, dynamic> manifestData = const {},
  bool generateDocker = true,
  String? dockerImage,
  FileUpload? fileUpload,
  int maxConcurrentRequests = 100,
  int maxQueuedRequests = 1000,
  Duration requestQueueTimeout = const Duration(seconds: 5),
  bool gzipEnabled = true,
  int gzipLevel = 6,
  int gzipMinSize = 1024,
  FutureOr<Response?> Function(Request request)? handle,
  Function(String e)? onClientError,
  Function(String log)? onClientLOG,
})
```

Only the first of these parameters is required. The other parameters can be configured according to your application's needs.

| Parameter | Default | Role |
|---|---|---|
| `pages` | Required | The function that provides the application's pages. |
| `systemLanguage` | `.enEN` | Sets the language for system messages. |
| `languages` | `[]` | Supported application languages. An empty list disables multilingual routing. |
| `defaultLanguage` | `null` | Default application language. If omitted or unsupported, the first language in the list is used. |
| `iWorkJustDesign` | `false` | Legacy configuration option for reusing the previous build. |
| `isDebugMode` | `false` | Controls development mode. |
| `sharedFiles` | `[]` | Specifies files allowed to be shared between server and client. |
| `seo` | `Seo()` | Defines the global SEO configuration of the application. |
| `manifestData` | `{}` | Customizes the web application manifest. |
| `generateDocker` | `true` | Controls the generation of Docker configuration files. |
| `dockerImage` | `null` | Specifies the Docker base image. |
| `fileUpload` | `null` | Configures the file upload system. |
| `maxConcurrentRequests` | `100` | Sets the number of requests that can be processed concurrently. |
| `maxQueuedRequests` | `1000` | Sets the number of requests that can wait in the queue. |
| `requestQueueTimeout` | `5 seconds` | Sets how long a request can wait in the queue. |
| `gzipEnabled` | `true` | Controls Gzip compression. |
| `gzipLevel` | `6` | Sets the compression level. |
| `gzipMinSize` | `1024` | Sets the minimum response size in bytes for compression. |
| `handle` | `null` | Used to handle incoming HTTP requests. |
| `onClientError` | `null` | Captures errors reported from the client. |
| `onClientLOG` | `null` | Captures other log records sent from the client. |

## 3. The pages function

The first parameter of the `init()` method has the following type.

```dart
List<Page> Function() pages
```

This expression represents a function that takes no parameters and returns a `List<Page>`.

It can be defined inside `app.dart` as follows.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      .h1('Home'),
    ],
  ),
  Page(
    path: '/about',
    builder: (data) => [
      .h1('About'),
    ],
  ),
];
```

There is an important detail to pay attention to here.

```dart
Tutisella().init(pages);
```

The usage above is correct.

```dart
Tutisella().init(pages());
```

This usage, however, causes a type mismatch.

| Expression | Type |
|---|---|
| `pages` | `List<Page> Function()` |
| `pages()` | `List<Page>` |

The expression `pages` represents the function itself, whereas `pages()` represents the list returned by calling the function.

Tutisella! takes the function itself so that it can rebuild the page list whenever needed.

For this reason, inside `pages()` you should avoid operations that you only want to run once, such as opening a database connection or creating files.

Furthermore, when compiling client code, Tutisella! imports the `app.dart` file located in the same directory as the entry file and uses the `pages` function inside it. Therefore, the name and location of this file, as well as the name of the function, are important.

[Dart | Functions and function types](https://dart.dev/language/functions)

[Inspect source code | Client compiler](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile.dart)

## 4. Development and release modes

Tutisella! has two primary operating modes. The `isDebugMode` parameter determines which mode is used.

### Development mode

```dart
Tutisella().init(
  pages,
  isDebugMode: true,
);
```

When development mode is enabled, Tutisella! watches for changes in the Dart files within the project.

When a change is detected, the client code is recompiled. Once compilation succeeds, the browser detects the new version and refreshes the page.

This mechanism is called **Live Reload**.

Tutisella! checks for file changes at 500-millisecond intervals.

For changes made to server-side `handle`, `init()` configuration, or other server code to take effect, you must restart the application.

### Release mode

```dart
Tutisella().init(
  pages,
  isDebugMode: false,
);
```

Release mode is the default operating mode. Client code is compiled, deployment files are prepared, and static page outputs are generated if enabled.

| Feature | Development mode | Release mode |
|---|---|---|
| `isDebugMode` | `true` | `false` |
| Server address | `127.0.0.1` | `0.0.0.0` |
| Port | `8884` | `8884` |
| JavaScript compilation | Yes | Yes |
| Automatic recompilation | Yes | No |
| Live Reload | Yes | No |
| Static page generation | No | Optional |
| Docker file generation | No | Optional |
| Forced `noindex` | Yes | No |

The `0.0.0.0` address makes the server listen on all available IPv4 network interfaces. Therefore, in release mode, the accessibility of the application over the network depends on your firewall and network configuration.

### iWorkJustDesign

```dart
iWorkJustDesign: true,
```

This parameter still exists in the current source code. However, in the current implementation, reusing the previous JavaScript build is disallowed for security reasons.

Even if this parameter is enabled, a fresh build is performed in release mode.

[Inspect source code | DebugCompiler](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile_debug.dart)

## 5. System language

`systemLanguage` determines the language in which system messages generated by Tutisella! are displayed.

```dart
Tutisella().init(
  pages,
  systemLanguage: PrintLang.trTR,
);
```

The available language options are as follows.

| Value | Language |
|---|---|
| `PrintLang.trTR` | Turkish |
| `PrintLang.enEN` | English |

You can also take advantage of Dart's context-based shorthand syntax as shown below.

```dart
systemLanguage: .trTR,
```

This parameter affects build messages, warnings, error notifications, and other supported system logs.

You can set the content language of your website using the `language` parameter of the `Seo` class.

## 6. SEO and Manifest configuration

Tutisella! allows you to define common SEO information valid across all pages of your application through `init()`.

```dart
Tutisella().init(
  pages,
  seo: const Seo(
    siteUrl: 'https://example.com',
    siteName: 'My Library',
    title: 'My Library',
    description: 'My personal book collection.',
    language: 'tr',
    locale: 'tr_TR',
    author: 'JeaFriday',
    favicon: '/assets/images/favicon.png',
    faviconType: 'image/png',
  ),
);
```

The information defined here forms the global SEO configuration of the application.

If a page has its own SEO information, Tutisella! merges the global configuration with the page-specific configuration. Values defined at the page level take precedence.

### Manifest

A web application manifest is a JSON document that provides browsers with details such as the application's name, icons, start URL, and display mode.

```dart
Tutisella().init(
  pages,
  manifestData: {
    'name': 'My Library',
    'short_name': 'Library',
    'start_url': '/',
    'display': 'standalone',
    'background_color': '#FFFFFF',
    'theme_color': '#171717',
  },
);
```

Tutisella! generates the base values needed for the manifest from the SEO configuration. Values you provide in `manifestData` override the corresponding default fields.

During initialization, the following files are automatically generated.

```text
build/
├── main.js
├── manifest.json
├── robots.txt
└── sitemap.xml
```

| File | Role |
|---|---|
| `main.js` | Contains the compiled Dart code that runs in the browser. |
| `manifest.json` | Contains the manifest information for the web application. |
| `robots.txt` | Contains rules for search engine crawlers. |
| `sitemap.xml` | Contains the page URLs submitted to search engines. |

[Inspect source code | SEO configuration](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/seo.dart)

[Inspect source code | Deployment file generation](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/deployment_files.dart)

## 7. SharedFiles and dependency checking

In Tutisella! applications, Dart code can run in two different execution environments.

- Dart code running on the server.
- Dart code compiled to JavaScript running in the browser.

The resources accessible to these two environments are different. For example, including a server-side database connection or a private API key in client code can cause a serious security issue.

During compilation, Tutisella! inspects server and client dependencies to detect disallowed file sharing.

However, you may want to use certain files in both environments.

```text
bin/
├── my_app.dart
├── app.dart
├── server/
│   └── database.dart
└── shared/
    └── book.dart
```

For example, suppose `book.dart` contains a data model that we will use on both the server and the client.

```dart
class Book {
  final String title;
  final String author;

  const Book({
    required this.title,
    required this.author,
  });
}
```

We can explicitly allow this file to be shared between the two environments.

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'shared/book.dart',
  ],
);
```

File paths are resolved relative to the directory containing the application's entry file.

You should make sure that files you add to `sharedFiles` are suitable for running in a browser environment and do not contain sensitive information.

[Inspect source code | DependencyCheck](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/dependency_check.dart)

## 8. Request queue and concurrency

A large number of HTTP requests may be sent to a web server at the same time. To control the server's resource consumption, Tutisella! includes a request queue mechanism.

```dart
Tutisella().init(
  pages,
  maxConcurrentRequests: 100,
  maxQueuedRequests: 1000,
  requestQueueTimeout: const Duration(seconds: 5),
);
```

In this configuration, the server processes up to 100 requests concurrently.

When processing capacity is full, new requests are queued. Up to 1000 requests can wait in the queue.

When the queue is full or a request waits for more than 5 seconds, the server returns a `503 Service Unavailable` response.

```text
Incoming HTTP Requests
         │
         ▼
  Processing capacity
         │
    ┌────┴────┐
    │         │
Available   Full
    │         │
    ▼         ▼
 Process    Queue
              │
         ┌────┴────┐
         │         │
     Capacity   Timed out
     opened     or queue full
         │         │
         ▼         ▼
     Process      503
```

`requestQueueTimeout` only limits the time spent in the queue. It does not limit the total execution time of a request that has already started processing.

You can set these values based on the server's CPU capacity, memory size, and the operations performed by the application.

[Inspect source code | RequestQueue](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/request_queue.dart)

## 9. Gzip compression

Gzip is a compression method used to reduce the size of data transferred over HTTP.

It is enabled by default in Tutisella!.

```dart
Tutisella().init(
  pages,
  gzipEnabled: true,
  gzipLevel: 6,
  gzipMinSize: 1024,
);
```

| Parameter | Description |
|---|---|
| `gzipEnabled` | Enables or disables compression. |
| `gzipLevel` | Sets the compression level. |
| `gzipMinSize` | Sets the minimum response size eligible for compression. |

Content types such as HTML, CSS, JavaScript, JSON, XML, and SVG are suitable for compression.

Before compressing a response, Tutisella! checks the browser's Gzip support, content type, response size, and various HTTP headers.

For example, in the default configuration, responses smaller than 1024 bytes are not compressed. Requests containing cookies or authorization headers are also excluded from compression.

[Inspect source code | GzipMiddleware](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/gzip.dart)

## 10. HTTP requests and client logs

Through `init()`, you can intercept incoming requests to the server and log records sent from the client.

```dart
Tutisella().init(
  pages,
  handle: (request) async {
    if (request.url.path == 'api/status') {
      return Server.reply({
        'online': true,
      });
    }

    return null;
  },
  onClientError: (error) {
    print('Client error: $error');
  },
  onClientLOG: (log) {
    print('Client log: $log');
  },
);
```

### handle

Allows you to handle incoming HTTP requests at the application level. Through this function, you can render pages, return API responses, and perform user authorization.

### onClientError

Allows you to capture errors reported to the server through Tutisella!'s client logging system.

### onClientLOG

Allows you to capture non-error log records sent to the server by the client.

You can use these functions to build your own logging system or connect your application to an external error tracking service.

## 11. Docker and file upload configuration

Tutisella! can automatically generate the configuration files required to run the application in a Docker environment.

```dart
Tutisella().init(
  pages,
  generateDocker: true,
);
```

Under appropriate conditions in release mode, the following files are generated.

```text
my_app/
├── .dockerignore
├── Dockerfile
└── docker-compose.yml
```

Tutisella! does not overwrite existing Docker configuration files.

By default, a Docker image matching the Dart SDK version in use is selected. If you prefer, you can specify the base image yourself.

```dart
Tutisella().init(
  pages,
  generateDocker: true,
  dockerImage: 'dart:3.14.2-sdk',
);
```

If you do not want Docker files to be generated automatically, you can set the `generateDocker` parameter to `false`.

### FileUpload

The `fileUpload` parameter is used to configure Tutisella!'s built-in file upload and file serving mechanism.

Since its default value is `null`, the file upload system is disabled initially.

This parameter accepts a `FileUpload` object. The upload directory and access rules are configured through that class.

[Inspect source code | FileUpload](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/file_upload_server.dart)

## 12. How Init works behind the scenes

When we call `Tutisella().init()`, a series of preparation steps are performed.

We can simplify and illustrate this process as follows.

```text
main()
  │
  └── Tutisella().init()
          │
          ├── Set system language
          ├── Validate configuration values
          ├── Create request queue
          ├── Prepare SEO configuration
          ├── Prepare static assets
          ├── Initialize file upload system
          ├── Generate build ID
          ├── Check dependencies
          ├── Compile client code to JavaScript
          ├── Generate deployment files
          ├── Generate static pages if needed
          ├── Prepare HTTP request handlers
          ├── Configure session management
          ├── Configure Gzip compression
          └── Start HTTP server
```

Once initialization completes successfully, the application begins serving on port `8884`.

Tutisella! also provides a built-in health check endpoint so you can verify whether the server is running.

```text
http://localhost:8884/_tutisella/health
```

If the server is running, a `GET` request sent to this address returns the following response.

```text
OK
```

This endpoint can be particularly useful in Docker health checks and server monitoring systems.

[Inspect source code | Tutisella! initialization algorithm](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/services/initialize.dart#L24-L256)

## 13. Example startup configuration

Let's bring together some of the features we have learned and create a startup configuration for a library application.

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

Future<void> main() async {
  await Tutisella().init(
    pages,

    // General configuration
    systemLanguage: .trTR,
    isDebugMode: true,

    // SEO
    seo: const Seo(
      siteName: 'My Library',
      title: 'My Library',
      description: 'My personal book collection.',
      language: 'tr',
      locale: 'tr_TR',
    ),

    // Manifest
    manifestData: {
      'name': 'My Library',
      'short_name': 'Library',
      'theme_color': '#171717',
    },

    // Request management
    maxConcurrentRequests: 100,
    maxQueuedRequests: 1000,
    requestQueueTimeout: const Duration(seconds: 5),

    // Compression
    gzipEnabled: true,
    gzipLevel: 6,
    gzipMinSize: 1024,

    // HTTP requests
    handle: (request) async {
      if (request.url.path == 'api/status' &&
          request.method == 'GET') {
        return Server.reply({
          'online': true,
        });
      }

      return null;
    },

    // Client logs
    onClientError: (error) {
      print('Client error: $error');
    },
    onClientLOG: (log) {
      print('Client log: $log');
    },
  );
}
```

You do not need to define all of these parameters in every application. Tutisella! provides default values for unused options.

When developing a small application, you can start with the `pages`, `isDebugMode`, and `systemLanguage` parameters, and take advantage of the other configuration options as your application's needs grow.