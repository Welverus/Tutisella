# Navigation with Navigator!

In a web application, users need to move between different pages. Viewing a product's details, switching to the user dashboard after logging in, or returning to a previously visited page are examples of these actions.

In Tutisella!, we can manage transitions between pages with the `Navigator` class.

In addition to page transitions, `Navigator` also handles managing browser history, preloading pages, caching, and preserving scroll positions.

## 1. What is Navigator?

`Navigator` is Tutisella!'s client-side navigation class.

Because all of its methods are defined as static, you do not need to create a `Navigator` instance.

```dart
Navigator.goPage('/about');
```

This statement navigates the user to `/about`.

For example, we can open the profile page when a button is clicked.

```dart
Block.button(
  text: 'View my profile',
  onClick: (details) {
    Navigator.goPage('/profile');
  },
)
```

Under suitable conditions, Tutisella! can render the target page without completely reloading the current HTML document. Thus, it provides an SPA (Single Page Application)-like navigation experience between pages with independent addresses.

> `Navigator` runs in the browser environment. For HTTP redirects performed on the server side, you should use the `handle` and `Response` classes.

[View source code | Navigator class](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigator_web.dart)

## 2. Navigator methods and properties

All public methods and properties provided by the `Navigator` class are listed in the table below.

| Method or property | Return type | Purpose |
|---|---|---|
| `goPage(path)` | `Future<bool>` | Navigates to the specified address. |
| `replacePage(path)` | `Future<bool>` | Switches to another page by replacing the current history entry. |
| `backPage()` | `void` | Goes back in browser history. |
| `forwardPage()` | `void` | Goes forward in browser history. |
| `reloadPage()` | `Future<bool>` | Reloads the current page with its latest content. |
| `preloadPage(path)` | `Future<bool>` | Attempts to preload the target page. |
| `clearPageCache()` | `void` | Clears the page cache. |
| `isNavigating` | `bool` | Reports whether an in-app navigation request is in progress. |
| `cacheCount` | `int` | Returns the number of valid pages currently in the cache. |

## 3. Changing pages with GoPage

The `goPage()` method is used to navigate to the specified address.

Let's prepare a simple application consisting of two different pages.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      Block.h1('Home'),

      Block.button(
        text: 'About Us',
        onClick: (details) {
          Navigator.goPage('/about');
        },
      ),
    ],
  ),

  Page(
    path: '/about',
    builder: (data) => [
      Block.h1('About Us'),

      Block.button(
        text: 'Back to home',
        onClick: (details) {
          Navigator.goPage('/');
        },
      ),
    ],
  ),
];
```

When the user clicks the About Us button, the browser address changes to `/about` and the content of the corresponding page is displayed.

### Asynchronous usage

The `goPage()` method returns a `Future<bool>`.

```dart
Block.button(
  text: 'Go to my profile',
  onClick: (details) async {
    final result = await Navigator.goPage('/profile');

    if (!result) {
      print('Page navigation failed.');
    }
  },
)
```

It may return `false` when the transition request is cancelled or cannot be processed.

A value of `true` indicates that the navigation operation was performed or delegated to the browser's standard navigation mechanism. It does not guarantee that the target server returned a successful HTTP response.

### Navigating to external addresses

`goPage()` can also be used to navigate to a different website.

```dart
Navigator.goPage(
  'https://github.com/Welverus/Tutisella',
);
```

For external HTTP and HTTPS addresses, the browser's standard navigation mechanism is used.

## 4. ReplacePage and browser history

The fundamental difference between the `goPage()` and `replacePage()` methods is how they manage browser history.

Suppose a user visits the following pages in order.

```text
Home → Log In → User Dashboard
```

If we perform the following operation after the user successfully logs in:

```dart
Navigator.goPage('/dashboard');
```

The browser history will look like this.

```text
/
└── /login
    └── /dashboard
```

When the user presses the browser's back button, they will return to `/login`.

However, after logging in, we can use the following method instead.

```dart
Navigator.replacePage('/dashboard');
```

In this case, the current `/login` entry is replaced with `/dashboard`.

```text
/
└── /dashboard
```

When the user presses the back button, they return to the home page.

| Usage | Behavior in browser history |
|---|---|
| `goPage('/profile')` | Creates a new entry when navigating to a different address. |
| `replacePage('/profile')` | Replaces the current entry. |

`replacePage()` is especially useful in the following cases.

- Navigating to the user dashboard after a successful login.
- Opening the profile page after registration is complete.
- Leaving a temporary loading screen.
- Preventing unnecessary history entries from being created when search filters change.

These operations are performed through the browser's History API mechanism.

- [MDN | History.pushState](https://developer.mozilla.org/en-US/docs/Web/API/History/pushState)
- [MDN | History.replaceState](https://developer.mozilla.org/en-US/docs/Web/API/History/replaceState)

## 5. Moving through browser history

### BackPage

Used to go back to the previous entry in browser history.

```dart
Block.button(
  text: 'Go back',
  onClick: (details) {
    Navigator.backPage();
  },
)
```

### ForwardPage

Used to go to the forward entry in browser history.

```dart
Block.button(
  text: 'Go forward',
  onClick: (details) {
    Navigator.forwardPage();
  },
)
```

Suppose we have the following navigation history.

```text
Home → Books → Book Details
```

If we call `backPage()` while on the book details page, we return to the books page.

```text
Home → [Books] → Book Details
```

If we then call `forwardPage()`, we reach the book details again.

```text
Home → Books → [Book Details]
```

These methods use the browser's own history. Therefore, the user's history may also include websites outside the application.

If you want to ensure that the user reaches a specific page, you should explicitly specify that address via `goPage()` or `replacePage()`.

## 6. Refreshing the page with ReloadPage

You can use the `reloadPage()` method to fetch the latest content of the current page.

```dart
Block.button(
  text: 'Refresh',
  onClick: (details) async {
    await Navigator.reloadPage();
  },
)
```

While reloading the current address, this method does not use the existing copy in Tutisella!'s page cache and does not add a new entry to browser history.

It is especially useful when data modified on the server side needs to be fetched again.

### Difference between ReloadPage and setState

Both methods can cause the displayed content to change. However, their working principles are different.

| Feature | `setState()` | `Navigator.reloadPage()` |
|---|---|---|
| Re-evaluates the current interface | Yes | Yes |
| Requests up-to-date page content from the server | No | Yes |
| Preserves the current address | Yes | Yes |
| Creates a new history entry | No | No |
| Runs the page transition lifecycle | No | Yes for in-app reload |

For example, you can use `setState()` when changing a counter value, and `reloadPage()` when you want to re-fetch a product list updated on the server.

## 7. Navigating between dynamic pages

Tutisella!'s dynamic page addresses are supported by `Navigator`.

Let's define a book details page.

```dart
Page(
  path: '/books/:id',
  builder: (data) {
    final id = data['routeParams']['id'] as String;

    return [
      Block.h1('Book Details'),
      Block.p('Book ID: $id'),
    ];
  },
)
```

Then we can navigate to the page of whichever book we want.

```dart
Navigator.goPage('/books/42');
```

In this case, `routeParams` contains the following data.

```json
{
  "id": "42"
}
```

In a real application, we can obtain the address from variables.

```dart
Block bookButton(String id, String title) {
  return Block.button(
    text: title,
    onClick: (details) {
      Navigator.goPage('/books/${Uri.encodeComponent(id)}');
    },
  );
}
```

We can use the function we created for different books.

```dart
Page(
  path: '/books',
  builder: (data) => [
    bookButton('42', 'Çalıkuşu'),
    bookButton('43', 'İnce Memed'),
    bookButton('44', 'Kürk Mantolu Madonna'),
  ],
)
```

Thus, with a single dynamic `Page` definition, we can navigate between pages belonging to different books.

### Query parameters

It is also possible to send additional parameters through the URL during navigation.

```dart
Navigator.goPage('/search?q=dart&page=2');
```

When building an address with values taken from the user, you can use Dart's `Uri` class.

```dart
final url = Uri(
  path: '/search',
  queryParameters: {
    'q': 'Dart Programming',
    'page': '2',
  },
);

Navigator.goPage(url.toString());
```

The `Uri` class handles the necessary URL encoding for spaces and special characters.

On the server side, you can access these parameters inside `handle` via `request.url.queryParameters`.

## 8. Jumping to a specific section inside a page

The part of a URL after the `#` character is called a **fragment**.

Using a fragment, we can reach a specific HTML element inside a page.

```dart
Page(
  path: '/article',
  builder: (data) => [
    Block.h1('Dart Programming'),

    Block.button(
      text: 'Go to comments',
      onClick: (details) {
        Navigator.goPage('/article#comments');
      },
    ),

    Block.p('Article content...'),

    Block.h2(
      'Comments',
      id: 'comments',
    ),
  ],
)
```

When the user clicks the button, Tutisella! finds the element with the ID `comments` and scrolls it into view.

When the only difference between the current address and the target address is the fragment, Tutisella! can perform this action without re-requesting the page's HTML content.

```dart
Navigator.goPage('#comments');
```

This feature is especially useful on long documentation pages, articles, and table of contents sections.

## 9. Relationship between Block.link and Navigator

You do not always need to define a button and an `onClick` function to navigate to a page.

Tutisella! provides a built-in link component for this purpose.

```dart
Block.link(
  '/about',
  text: 'About Us',
)
```

This component generates an `a` element on the HTML side.

```html
<a href="/about" data-tutisella-navigate="1">
  About Us
</a>
```

The `data-tutisella-navigate` attribute indicates that the link can be managed by Tutisella!'s navigation system under suitable conditions.

When the user clicks the link, Tutisella! evaluates the target address and, if a matching in-app page exists, navigates via `Navigator.goPage()`.

### Using standard browser behavior

If you want a link to be handled directly by the browser, you can use the `native` parameter.

```dart
Block.link(
  '/about',
  text: 'About Us',
  native: true,
)
```

### Opening in a new tab

```dart
Block.link(
  'https://github.com/Welverus/Tutisella',
  text: 'View on GitHub',
  target: '_blank',
)
```

When `target: '_blank'` is used, Tutisella! also adds the `rel="noopener noreferrer"` attribute by default.

### Creating a navigation menu

We can group multiple links inside `Block.nav()`.

```dart
Block.nav(
  label: 'Main Menu',
  contents: [
    Block.link('/', text: 'Home'),
    Block.link('/books', text: 'Books'),
    Block.link('/about', text: 'About Us'),
    Block.link('/contact', text: 'Contact'),
  ],
)
```

Using `Block.link()` for regular page links preserves built-in browser features such as copying links and opening them in a new tab.

When you want to change pages programmatically as the result of an action, you can use the `Navigator` methods.

[View source code | Navigation and Block.link](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/navigation.dart)

## 10. Page cache

Consider an application where a user visits the same pages repeatedly.

Retransferring the same HTML content on every transition can increase network traffic. Tutisella! provides a caching mechanism that can reduce this cost by storing eligible page contents in client memory.

Cache behavior can be configured separately for each page.

```dart
Page(
  path: '/about',
  cacheEnabled: true,
  cacheDuration: const Duration(minutes: 10),
  builder: (data) => [
    Block.h1('About Us'),
    Block.p('Our company information.'),
  ],
)
```

| Parameter | Default value | Purpose |
|---|---|---|
| `cacheEnabled` | `false` | Allows the page to be cached. |
| `cacheDuration` | 5 minutes | Sets how long the page can be kept in the cache. |
| `preloadEnabled` | `false` | Allows the page to be preloaded. |

### How does the cache work?

For server-generated pages that are allowed to be cached, Tutisella! uses HTTP's `ETag` mechanism.

The server generates an `ETag` value from the SHA-256 digest of the HTML content it produces.

When the user revisits the same page, the client sends the validation info of the cached content to the server.

```http
If-None-Match: "abc123"
```

If the content has not changed, the server can respond with the following status code.

```http
304 Not Modified
```

In this case, the client uses the HTML content it stored earlier.

If the content has changed, the server sends the updated HTML document and the cache is refreshed.

```text
Page request
     │
     ▼
Is there an entry in cache?
     │
     ├── No → Fetch HTML content
     │
     └── Yes → Validate on server
                    │
                    ├── 304 → Use cached content
                    │
                    └── 200 → Use new content
```

Therefore, having the cache enabled does not always mean the HTTP request is eliminated. While verifying the freshness of the content, retransferring the same HTML document can be avoided.

### Checking the number of cached pages

```dart
final count = Navigator.cacheCount;

print('There are $count pages in the cache.');
```

### Clearing the cache

```dart
Navigator.clearPageCache();
```

This operation clears Tutisella!'s navigation cache and cancels any ongoing preloading operations.

Browser history, IndexedDB data, and other storage areas are not affected by this operation.

### Cache limits

In the current Navigator implementation, there are certain upper limits to constrain memory consumption.

| Property | Upper limit |
|---|---|
| Number of cached pages | 12 |
| Total HTML length | 2,097,152 characters |
| Single page HTML length | 524,288 characters |
| Cache duration | 30 minutes |
| Concurrent preloading | 2 |

Server responses that use session information and responses with the `Cache-Control: no-store` header are not stored in the navigation cache.

- [View source code | Navigator caching mechanism](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigator_web.dart)
- [View source code | NavigationResponse](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigation_response.dart)
- [MDN | ETag](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/ETag)

## 11. Preloading pages with PreloadPage

**Preloading** is the process of preparing the content of a page that the user is likely to visit before they actually navigate to that page.

Suppose a user viewing a book list has a high probability of going to a book's details.

First, let's enable the required features on the target page.

```dart
Page(
  path: '/books/:id',
  cacheEnabled: true,
  preloadEnabled: true,
  cacheDuration: const Duration(minutes: 5),
  builder: (data) {
    final id = data['routeParams']['id'];

    return [
      Block.h1('Book Details'),
      Block.p('Book ID: $id'),
    ];
  },
)
```

Now we can try preloading the corresponding page.

```dart
final result = await Navigator.preloadPage('/books/42');

if (result) {
  print('Book page is ready in the cache.');
}
```

This operation does not change the user's current page or browser history.

### Automatic preloading on mouse hover

Tutisella! provides automatic preloading support on eligible `Block.link()` links.

```dart
Block.link(
  '/books/42',
  text: 'Çalıkuşu',
)
```

When the user hovers the mouse cursor over the link, Tutisella! checks the preload settings of the target page.

When the mouse stays over the link for about 100 milliseconds, the preloading process can begin.

Thanks to this behavior, the target page's content begins to be prepared before the user clicks the link.

For preloading to work, the following conditions must be met on the target page.

```dart
cacheEnabled: true,
preloadEnabled: true,
```

Additionally, the cache duration must be greater than zero and the server response must be eligible for caching.

Preloading every link can cause unnecessary network traffic. It is more efficient to use this feature on pages with a high probability of being visited.

[View source code | Preloading algorithm](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/navigator/navigator_web.dart#L423-L470)

## 12. Checking transition state with IsNavigating

While a page transition is in progress, you may want to prevent the user from starting a new transition.

The `isNavigating` property can be used for this purpose.

```dart
Block.button(
  text: 'View books',
  onClick: (details) async {
    if (Navigator.isNavigating) return;

    await Navigator.goPage('/books');
  },
)
```

In this example, if there is an ongoing navigation request, we prevented a new operation from starting.

Tutisella! also manages concurrent navigation requests internally. When a new navigation operation is started, the previous ongoing in-app transition request can be cancelled.

This mechanism helps prevent a previously started request that finishes late from overwriting the page the user most recently selected.

## 13. Page lifecycle and navigation

In Tutisella!, we can use two important lifecycle functions belonging to the `Page` class during page transitions.

- `pageStarted`
- `pageClosed`

```dart
Page(
  path: '/profile',

  pageStarted: () {
    print('Profile page started.');
  },

  pageClosed: () {
    print('Left the profile page.');
  },

  builder: (data) => [
    Block.h1('Profile'),
  ],
)
```

`pageStarted` is executed after the page is prepared on the client side.

`pageClosed` is executed when leaving the current page during an in-app page change managed by Tutisella!.

For example, we can create a timer that fetches data at specific intervals.

```dart
import 'dart:async';

import 'package:tutisella/tutisella.dart';

Timer? timer;

Page dashboardPage() {
  return Page(
    path: '/dashboard',

    pageStarted: () {
      timer?.cancel();

      timer = Timer.periodic(
        const Duration(seconds: 10),
        (_) {
          print('Checking data.');
        },
      );
    },

    pageClosed: () {
      timer?.cancel();
      timer = null;
    },

    builder: (data) => [
      Block.h1('Dashboard'),
    ],
  );
}
```

When the user enters the dashboard, the timer is started. When navigating to another page via an in-app transition, the timer is stopped.

In cases such as closing the browser tab or navigating to an external website, `pageClosed` is not guaranteed to run.

## 14. How does Navigator work behind the scenes?

In Tutisella!, when a transition from one page to another occurs, several operations are carried out on the client side.

For example, suppose we call the following method.

```dart
await Navigator.goPage('/books/42');
```

Tutisella! first evaluates the target address and the pages registered in the application.

When a suitable page for an in-app transition is found, the following operations are generally performed.

```text
Navigator.goPage('/books/42')
           │
           ▼
   Validate target address
           │
           ▼
   Find registered page
           │
           ▼
   Evaluate cache
           │
           ▼
   Fetch page content
           │
           ▼
   Validate HTML document
           │
           ▼
   Update browser history
           │
           ▼
   Clear previous page state
           │
           ▼
       pageClosed()
           │
           ▼
   Insert new HTML content
           │
           ▼
   Create Block and event bindings
           │
           ▼
   Adjust scroll position
           │
           ▼
       pageStarted()
```

During the transition, event listeners belonging to the previous page, temporary State changes, open modal windows, notifications, and running animations are cleaned up.

While creating the HTML content of the new page, the document title, meta tags, and page data are also updated.

### Does every transition happen inside the app?

In some cases, Tutisella! falls back to the browser's standard page loading mechanism.

For example:

- If the target address does not match a registered page,
- If the target page belongs to a different application build,
- If there are incompatible JavaScript or style files between pages,
- If the expected HTML document structure cannot be obtained from the server,
- If the target address belongs to an external website.

These checks help prevent an HTML document incompatible with the current application from being inserted into the running interface.

### Preserving scroll position

Suppose you scroll halfway down a long book list and enter the details of a book.

When you return, continuing from the very top of the list can negatively affect the user experience.

Tutisella! stores the horizontal and vertical scroll positions associated with entries in browser history. When going back or forward through history, it tries to restore the saved position.

In the current implementation, scroll positions are stored for at most 50 history entries.

- [View source code | Page transition algorithm](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/navigator/navigator_web.dart#L559-L706)
- [View source code | Browser events and history management](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/navigator/navigator_web.dart#L728-L844)
- [MDN | Working with the History API](https://developer.mozilla.org/en-US/docs/Web/API/History_API/Working_with_the_History_API)

## Summary

When performing navigation operations in Tutisella!, you can choose the method that fits your needs.

| Action you want to perform | Usage |
|---|---|
| Go to another page | `Navigator.goPage('/about')` |
| Replace the current history entry | `Navigator.replacePage('/about')` |
| Go back in history | `Navigator.backPage()` |
| Go forward in history | `Navigator.forwardPage()` |
| Refresh the current page | `Navigator.reloadPage()` |
| Preload a page | `Navigator.preloadPage('/about')` |
| Clear the page cache | `Navigator.clearPageCache()` |
| Check the navigation status | `Navigator.isNavigating` |
| Check the number of cached pages | `Navigator.cacheCount` |
| Jump to a specific HTML element | `Navigator.goPage('#comments')` |
| Create a standard link | `Block.link('/about')` |
| Use the browser's native navigation | `Block.link('/about', native: true)` |

The `Navigator` class manages in-app navigation by combining Tutisella!'s server-generated page structure with the browser's history, cache, and DOM mechanisms.