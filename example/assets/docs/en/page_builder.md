# Page Structure

In a web application, users reach different content by visiting different addresses. The home page, product details, user profile, and shopping cart of an e-commerce site are examples of this.

In Tutisella!, each of these pages is defined with the `Page` class. The page's address, content, appearance, lifecycle, and interactions with the browser are managed through this class.

In this section, we will examine the structure of the `Page` class, the parameters it accepts, and how pages are created.

## 1. Defining a page

In its most basic form, a page can be created as follows.

```dart
Page(
  path: '/',
  builder: (data) {
    return [
      Block.h1('Home Page'),
      Block.p('Welcome to my website.'),
    ];
  },
)
```

The only required parameter of the `Page` class is `path`. However, to display content, we also need to define the `builder` function.

It is also possible to define a page inside a separate Dart function.

```dart
Page homePage() {
  return Page(
    path: '/',
    builder: (data) {
      return [
        .h1('Home Page'),
        .p('Welcome to my website.'),
      ];
    },
  );
}
```

Then we can register the page we created inside `app.dart`.

```dart
List<Page> pages() => [
  homePage(),
];
```

As your project grows, defining each page in a separate file will improve the readability and maintainability of the source code.

```text
bin/
├── my_app.dart
├── app.dart
└── app/
    └── pages/
        ├── home_page.dart
        ├── about_page.dart
        └── contact_page.dart
```

This directory structure is a recommendation. Tutisella! does not enforce which subdirectories you must store your pages in.

## 2. Page parameters

The `Page` class offers various parameters to manage different properties of a page.

| Parameter | Type | Description |
|---|---|---|
| `path` | `String` | Sets the address of the page. |
| `builder` | `Function` | Builds the user interface of the page. |
| `decoration` | `Decoration?` | Sets the CSS properties of the page body. |
| `theme` | `TutisellaTheme?` | Sets the overall theme of the page. |
| `isDarkTheme` | `bool?` | Manages browser notifications related to dark theme. |
| `seo` | `Seo?` | Defines page-specific SEO information. |
| `imports` | `List<Import>?` | Adds external resources to the page. |
| `pageStarted` | `Function?` | Runs when the page is started on the client side. |
| `pageClosed` | `Function?` | Runs when the current page is closed during an in-app page transition. |
| `exportStatic` | `bool?` | Enables exporting the page statically. |
| `cacheEnabled` | `bool` | Enables page caching. |
| `cacheDuration` | `Duration` | Sets how long the page can be kept in the cache. |
| `preloadEnabled` | `bool` | Allows the page to be preloaded. |
| `windowEvents` | `Map<String, EventCallback>` | Defines events belonging to the browser window. |
| `documentEvents` | `Map<String, EventCallback>` | Defines events belonging to the HTML document. |

In addition to these parameters, many browser events can be defined directly on the `Page` class.

You can inspect all parameters and default values of the class in the [Page source code](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page.dart).

## 3. Path and page addresses

`path` determines which URL path a page can be accessed through.

```dart
Page(
  path: '/about',
  builder: (data) => [
    .h1('About Us'),
  ],
)
```

This page can be accessed at `http://localhost:8884/about` in the development environment.

Let's define multiple pages.

```dart
List<Page> pages() => [
  Page(
    path: '/',
    builder: (_) => [
      .h1('Home Page'),
    ],
  ),
  Page(
    path: '/about',
    builder: (_) => [
      .h1('About Us'),
    ],
  ),
  Page(
    path: '/contact',
    builder: (_) => [
      .h1('Contact'),
    ],
  ),
];
```

Tutisella! compares the address of the incoming request against registered pages to determine which page will be rendered.

| Request path | Page to display |
|---|---|
| `/` | Home Page |
| `/about` | About Us |
| `/contact` | Contact |
| `/example` | 404 Page not found |

When defining page addresses, pay attention to letter casing as well as the trailing `/` character. In the current routing system, `/about` and `/about/` are treated as different addresses.

### Dynamic page paths

Suppose there are thousands of different books in a book-selling application. Instead of defining a separate `Page` for each book, we can use a variable path.

```dart
Page(
  path: '/books/:id',
  builder: (data) {
    final id = data['routeParams']['id'] as String;

    return [
      .h1('Book Details'),
      .p('Book ID: $id'),
    ];
  },
)
```

The `:id` expression in the path defines a dynamic parameter.

| Visited path | `id` value |
|---|---|
| `/books/1` | `1` |
| `/books/42` | `42` |
| `/books/abc` | `abc` |

Dynamic path parameters are passed as `String`. If you expect a numeric value, you must perform the conversion and validation yourself.

```dart
final id = int.tryParse(data['routeParams']['id']);
```

You can also define multiple dynamic parameters.

```dart
Page(
  path: '/categories/:category/books/:id',
  builder: (data) {
    final params = data['routeParams'];

    return [
      .h1('Category: ${params['category']}'),
      .p('Book: ${params['id']}'),
    ];
  },
)
```

When `/categories/history/books/25` is visited, `routeParams` contains the following data.

```json
{
  "category": "history",
  "id": "25"
}
```

Tutisella! evaluates static paths first, followed by dynamic paths. Therefore, when `/books/new` and `/books/:id` are defined together, a request to `/books/new` matches the static page.

These operations are performed by the `isDynamic`, `matchPath()`, and `find()` methods in the `Page` class.

[View source code | Page matching algorithm](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/page.dart#L144-L186)

## 4. The builder function

`builder` is the function that creates the content to be shown to the user on the page.

Its definition in the source code is as follows.

```dart
final List<Block> Function(Map<String, dynamic> data)? builder;
```

We can draw three important conclusions from this definition.

- `builder` takes a `Map<String, dynamic>` as a parameter.
- It returns a `List<Block>`.
- It is a synchronous function.

Inside the builder, you can use Dart's conditional statements, loops, variables, and functions.

```dart
Page(
  path: '/books',
  builder: (data) {
    final books = [
      'Çalıkuşu',
      'Kürk Mantolu Madonna',
      'İnce Memed',
    ];

    return [
      .h1('My Library'),

      if (books.isEmpty)
        .p('No books found yet.'),

      for (final book in books)
        .p(book),
    ];
  },
)
```

In this example, we used Dart's `if` and `for` expressions that can be used inside collections.

When we add a new book to the list and the interface is re-evaluated, the new book will automatically be included in the content as well.

For more information about these language features, you can check the [Dart Collections](https://dart.dev/language/collections) documentation.

### When does builder run?

The `builder` function may be called multiple times during the lifetime of the application.

For example:

- When the server generates the initial HTML document,
- When the browser prepares the client-side interface,
- When `setState()` is called,
- When the screen information used by the page changes,
- When an in-app page transition occurs.

For this reason, you should avoid performing operations inside `builder` that you do not want repeated on every call.

The usage below is an example of this.

```dart
builder: (data) {
  Client.send('/api/visit', {});

  return [
    .h1('Home Page'),
  ];
},
```

This approach can cause the same HTTP request to be repeated each time the interface is rebuilt.

For one-time client operations, `pageStarted` can be preferred, and for user-initiated actions, the corresponding event functions can be used.

## 5. The data parameter inside builder

`data`, passed to the `builder` function, carries the information needed when building the page.

This data can be set by the server.

For example, suppose the server generates the following response.

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': 'JeaFriday',
    'age': 25,
    'isPremium': true,
  },
);
```

We can use this data directly inside the page.

```dart
Page(
  path: '/profile',
  builder: (data) {
    final username = data['username'] as String? ?? 'Guest';
    final age = data['age'] as int?;
    final isPremium = data['isPremium'] == true;

    return [
      .h1(username),

      if (age != null)
        .p('Age: $age'),

      if (isPremium)
        .strong('Premium member'),
    ];
  },
)
```

`Server.getPage()` must be used inside the server's `handle` function, and the given path must match the request path.

The passed data must be convertible to JSON format.

### How is data transferred to the browser?

Tutisella! converts the page data coming from the server into JSON format. Then, using UTF-8 and Base64, it places it into a `meta` element in the HTML document.

```html
<meta name="tutisella-page-data" content="...">
```

The client-side JavaScript code reads this data and converts it back into Dart objects. Thus, the server and client can use the same initial data.

**Important for security:** Base64 is an encoding method and does not provide confidentiality. All information you add to `data` can be read by the browser. A value you do not display in the interface can still be found in the HTML source.

Therefore, you should not include passwords, private API keys, or information that must remain strictly on the server inside `data`.

Related implementations:

- [Preparing page data on the server side](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart)
- [Reading page data on the client side](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart)

## 6. Configuring page appearance

Tutisella! provides the `decoration` and `theme` parameters to manage the appearance of a page.

### Decoration

The `Decoration` given to the page determines the style properties of the `body` element in the HTML document.

```dart
Page(
  path: '/',
  decoration: Decoration(
    display: .flex,
    flexDirection: .column,
    alignItems: .center,
    justifyContent: .center,
    minHeight: .vh(100),
    backgroundColor: Color(0x171717),
    scrollBar: ScrollBar(visible: false),
  ),
  builder: (_) => [
    .h1('Hello World!'),
    .p('I am at the center of the page.'),
  ],
)
```

In this example, the components directly under the page are centered horizontally and vertically.

### Theme

`TutisellaTheme` determines the overall appearance of the components used within the page.

```dart
final theme = TutisellaTheme(
  background: Color(0x0A0A0A),
  primary: Colors.turquoise,
  surface: Color(0x171717),
  textColor: Color(0xFAFAFA),
  secondaryTextColor: Color(0xA1A1A1),
  colorScheme: .dark,
);
```

We can use the theme we created across multiple pages.

```dart
Page(
  path: '/',
  theme: theme,
  builder: (_) => [
    .h1('Home Page'),
  ],
)
```

The default value of the `isDarkTheme` parameter is set to `true`. This parameter controls sending dark color scheme metadata to the browser. Theme colors, on the other hand, are configured via `TutisellaTheme`.

[View source code | TutisellaTheme](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/theme.dart)

## 7. External resources and SEO

### Imports

You may want to use external fonts, CSS files, or JavaScript libraries within a page.

These resources can be defined using the `imports` parameter.

```dart
Page(
  path: '/',
  imports: [
    Import.googleFont('Ubuntu Mono'),
    Import.css('/assets/styles.css'),
    Import.js('/assets/script.js'),
  ],
  builder: (_) => [
    .h1('Home Page'),
  ],
)
```

Tutisella! adds the defined resources to the `head` section of the HTML document.

Supported resource types include `googleFont`, `localFont`, `css`, `js`, and `favicon`.

[View source code | Import](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/assets/import.dart)

### SEO

Each page can have its own search engine and social media information.

```dart
Page(
  path: '/about',
  seo: const Seo(
    title: 'About Us',
    description: 'Information about our team and our work.',
    language: 'en',
    keywords: [
      'Tutisella',
      'Dart',
      'Web development',
    ],
    includeInSitemap: true,
  ),
  builder: (_) => [
    .h1('About Us'),
  ],
)
```

Tutisella! merges the global SEO settings defined in `Tutisella().init()` with the page-specific settings.

This way, you do not have to redefine information common to all pages every time.

[View source code | Seo](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/seo.dart)

## 8. Page lifecycle

When a page begins to be displayed and when the current page is closed as the user navigates to another page are two important stages the application must manage.

Tutisella! provides the `pageStarted` and `pageClosed` functions for these operations.

```dart
Page(
  path: '/profile',

  pageStarted: () {
    print('Profile page started.');
  },

  pageClosed: () {
    print('Left the profile page.');
  },

  builder: (_) => [
    .h1('Profile'),
  ],
)
```

### pageStarted

Executed after the client-side interface of the page has been prepared.

It can be used for the following operations.

- Making HTTP requests.
- Reading data from the local database.
- Starting an animation.
- Creating a timer.
- Updating the state of a specific component.

```dart
Page(
  path: '/profile',

  pageStarted: () async {
    final result = await Client.send('/api/profile', {});

    if (result == null) {
      State('username').setText('Could not load information.');
      return;
    }

    State('username').setText(
      result['username'] as String? ?? 'Guest',
    );
  },

  builder: (_) => [
    .h1('Profile'),
    .p('Loading...', id: 'username'),
  ],
)
```

In this example, a loading text is shown to the user when the page is first created. When the server response is received, the content of the corresponding component is updated.

### pageClosed

Executed when leaving the current page during in-app page transitions managed by Tutisella!.

It is especially useful for releasing resources you have created.

```dart
import 'dart:async';
import 'package:tutisella/tutisella.dart';

Timer? timer;

Page clockPage() {
  return Page(
    path: '/clock',

    pageStarted: () {
      timer = Timer.periodic(
        const Duration(seconds: 1),
        (_) {
          State('clock').setText(
            DateTime.now().toString(),
          );
        },
      );
    },

    pageClosed: () {
      timer?.cancel();
      timer = null;
    },

    builder: (_) => [
      .h1('Clock'),
      .p('Preparing...', id: 'clock'),
    ],
  );
}
```

When the user navigates to another page, the timer is stopped. This prevents unnecessary operations from continuing for a page that is no longer displayed.

When closing a browser tab or fully reloading the page, `pageClosed` is not guaranteed to run. You should not rely solely on this function for critical data persistence.

## 9. Page events

In addition to lifecycle functions, you can also listen directly to events generated by the browser.

```dart
Page(
  path: '/',

  onResize: (details) {
    print('Screen width: ${Page.info.width}');
  },

  onOnline: (details) {
    print('Internet connection restored.');
  },

  onOffline: (details) {
    print('Internet connection lost.');
  },

  builder: (_) => [
    .h1('Home Page'),
  ],
)
```

Commonly used page events are listed below.

| Event | Trigger condition |
|---|---|
| `onLoad` | When the page and its related resources finish loading |
| `onResize` | When the browser window size changes |
| `onScroll` | When the document is scrolled |
| `onFocus` | When the browser window gains focus |
| `onBlur` | When the browser window loses focus |
| `onOnline` | When the browser goes online |
| `onOffline` | When the browser goes offline |
| `onVisibilityChange` | When the document visibility state changes |
| `onHashChange` | When the fragment in the URL changes |
| `onPopState` | When the active entry in browser history changes |
| `onBeforeUnload` | When the document is about to be closed or reloaded |

For more specific event definitions, you can use the `windowEvents` and `documentEvents` parameters.

For detailed information on how browser events work, refer to the [MDN Web Events](https://developer.mozilla.org/en-US/docs/Web/Events) documentation.

## 10. Accessing page information with Page.info

`Page.info` is a static property that provides information about the current page and runtime environment.

You do not need to create a new `Page` object to access this property.

```dart
final info = Page.info;
```

For example, we can change the content of the page according to the user's screen width.

```dart
Page(
  path: '/',
  builder: (data) {
    final info = Page.info;

    return [
      .h1('Home Page'),

      if (info.isMobile)
        .p('Mobile view'),

      if (info.isTablet)
        .p('Tablet view'),

      if (info.isDesktop)
        .p('Desktop view'),
    ];
  },
)
```

Tutisella! tracks the screen information read inside `builder`. When one of the relevant values changes, it ensures that the interface is re-evaluated.

| Property | Description |
|---|---|
| `width`, `height` | Dimensions of the browser viewport |
| `screenWidth`, `screenHeight` | Screen dimensions |
| `isMobile` | If the width is less than 768 pixels |
| `isTablet` | If the width is between 768 and 1024 pixels |
| `isDesktop` | If the width is at least 1024 pixels |
| `isBrowser` | If the code is running in a browser environment |
| `isDebugMode` | If development mode is enabled |
| `isStatic` | If currently on a statically generated page |
| `path` | Address path of the current page |
| `queryParameters` | URL query parameters |
| `seo` | SEO information of the current page |

Since the user's actual screen dimensions are not yet known on the server side, the default values of 1024×768 are used. Once the browser starts running, the actual dimensions are obtained.

`Page.info` uses different implementations depending on the platform.

- [PageInfo class](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page_info.dart)
- [Server implementation](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page_info_server.dart)
- [Browser implementation](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page_info_web.dart)

## 11. Caching and preloading

Tutisella! offers an optional caching system to speed up transitions between pages.

```dart
Page(
  path: '/about',
  cacheEnabled: true,
  preloadEnabled: true,
  cacheDuration: const Duration(minutes: 10),
  builder: (_) => [
    .h1('About Us'),
  ],
)
```

The default values of these properties are as follows.

| Parameter | Default value |
|---|---|
| `cacheEnabled` | `false` |
| `preloadEnabled` | `false` |
| `cacheDuration` | 5 minutes |

### Caching

When caching is enabled, Tutisella! can store eligible page responses in client memory.

For server-generated pages, `ETag` and `If-None-Match` mechanisms are used. If the content has not changed, the server can return a `304 Not Modified` response.

This prevents the same HTML content from being transferred again.

### Preloading

To preload a page that the user is likely to visit, the following method can be used.

```dart
Navigator.preloadPage('/about');
```

For preloading to work, both `cacheEnabled` and `preloadEnabled` must be enabled on the target page.

Pages that use the session system are not cached in order to protect user-specific data.

You can examine the details of this mechanism in the following resources.

- [Tutisella! Navigator](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigator_web.dart)
- [Server cache responses](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigation_response.dart)
- [MDN | HTTP Caching](https://developer.mozilla.org/en-US/docs/Web/HTTP/Guides/Caching)

## 12. Static pages

Pages whose content does not change frequently and can be generated identically for every visitor can be exported statically.

```dart
Page(
  path: '/about',
  exportStatic: true,
  builder: (_) => [
    .h1('About Us'),
    .p('Information about our team.'),
  ],
)
```

During the production build, this page is exported to the following location.

```text
build/static/about/index.html
```

Statically generated pages can also support user interactions via JavaScript. However, a separate running server is required for operations performed on the server side.

Dynamic paths such as `/products/:id` cannot be exported statically directly. During static export, the address of the page must be predetermined.

[View source code | StaticExport](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/static_export.dart)

## 13. What happens when a page is not found?

When Tutisella! cannot find a page matching the visited address, it generates a default 404 page.

To design your own error page, you can define a `Page` with the `/404` path.

```dart
Page notFoundPage() {
  return Page(
    path: '/404',
    seo: const Seo(
      title: 'Page not found',
      noIndex: true,
    ),
    builder: (_) => [
      .column(
        mainAlignment: .center,
        crossAlignment: .center,
        gap: .px(12),
        decoration: Decoration(
          minHeight: .vh(100),
        ),
        contents: [
          .h1('404'),
          .p('The page you are looking for could not be found.'),
          .link('/', text: 'Back to home page'),
        ],
      ),
    ],
  );
}
```

Adding this page to the `pages()` function just like your other pages is sufficient.

```dart
List<Page> pages() => [
  homePage(),
  aboutPage(),
  notFoundPage(),
];
```

Tutisella! uses this page for unmatched addresses and sets the HTTP status code to `404`.

There is an important detail regarding dynamic paths. When the `/books/:id` route is defined, `/books/999` is a valid route match. However, the framework cannot automatically know whether a book with ID 999 exists in the data source.

In such cases, it is the application's responsibility to check for the existence of the record on the server side and generate the appropriate HTTP response.