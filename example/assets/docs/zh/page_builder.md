# 页面结构

在 Web 应用中，用户通过访问不同的地址来获取不同的内容。购物网站的首页、商品详情、用户个人资料和购物车都可以作为这种情况的示例。

在 Tutisella! 中，这些页面中的每一个都通过 `Page` 类来定义。页面的地址、内容、外观、生命周期以及与浏览器的交互都通过此类进行管理。

在本节中，我们将了解 `Page` 类的结构、它可以接收的参数以及如何创建页面。

## 1. 定义一个页面

在最基础的形式下，可以按如下方式创建一个页面。

```dart
Page(
  path: '/',
  builder: (data) {
    return [
      Block.h1('首页'),
      Block.p('欢迎访问我的网站。'),
    ];
  },
)
```

`Page` 类唯一必需的参数是 `path` 值。不过，为了能够显示内容，我们还需要定义 `builder` 函数。

也可以在一个单独的 Dart 函数中定义页面。

```dart
Page homePage() {
  return Page(
    path: '/',
    builder: (data) {
      return [
        .h1('首页'),
        .p('欢迎访问我的网站。'),
      ];
    },
  );
}
```

随后，我们可以在 `app.dart` 中注册我们创建的页面。

```dart
List<Page> pages() => [
  homePage(),
];
```

随着项目规模的扩大，将每个页面定义在单独的文件中会提高源代码的可读性和可维护性。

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

该目录结构仅作为建议。Tutisella! 对你如何组织子目录来存放页面不做强制要求。

## 2. Page 参数

`Page` 类提供了多种参数，用于管理页面的不同特性。

| 参数 | 类型 | 说明 |
|---|---|---|
| `path` | `String` | 指定页面的地址。 |
| `builder` | `Function` | 构建页面的界面。 |
| `decoration` | `Decoration?` | 指定页面主体的 CSS 属性。 |
| `theme` | `TutisellaTheme?` | 指定页面的整体主题。 |
| `isDarkTheme` | `bool?` | 管理与深色主题相关的浏览器通知。 |
| `seo` | `Seo?` | 定义页面专属的 SEO 信息。 |
| `imports` | `List<Import>?` | 向页面添加外部资源。 |
| `pageStarted` | `Function?` | 当页面在客户端启动时运行。 |
| `pageClosed` | `Function?` | 当应用内页面切换导致当前页面关闭时运行。 |
| `exportStatic` | `bool?` | 允许将页面导出为静态页面。 |
| `cacheEnabled` | `bool` | 启用页面缓存。 |
| `cacheDuration` | `Duration` | 指定页面可在缓存中保留的时长。 |
| `preloadEnabled` | `bool` | 允许预先加载该页面。 |
| `windowEvents` | `Map<String, EventCallback>` | 定义属于浏览器窗口的事件。 |
| `documentEvents` | `Map<String, EventCallback>` | 定义属于 HTML 文档的事件。 |

除了这些参数外，还可以直接通过 `Page` 类定义大量浏览器事件。

你可以在 [Page 源代码](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page.dart) 中查看该类的所有参数及其默认值。

## 3. Path 与页面地址

`path` 决定了可以通过哪个 URL 路径访问某个页面。

```dart
Page(
  path: '/about',
  builder: (data) => [
    .h1('关于我们'),
  ],
)
```

在开发环境中，可以通过 `http://localhost:8884/about` 地址访问该页面。

让我们定义多个页面。

```dart
List<Page> pages() => [
  Page(
    path: '/',
    builder: (_) => [
      .h1('首页'),
    ],
  ),
  Page(
    path: '/about',
    builder: (_) => [
      .h1('关于我们'),
    ],
  ),
  Page(
    path: '/contact',
    builder: (_) => [
      .h1('联系我们'),
    ],
  ),
];
```

Tutisella! 会将传入请求的地址与已注册的页面进行比对，从而决定构建哪个页面。

| 请求地址 | 将显示的页面 |
|---|---|
| `/` | 首页 |
| `/about` | 关于我们 |
| `/contact` | 联系我们 |
| `/example` | 404 页面未找到 |

在定义页面地址时，请注意大小写以及地址末尾的 `/` 字符。在当前的路由系统中，`/about` 和 `/about/` 会被视为不同的地址。

### 动态页面地址

假设在一个图书销售应用中有成千上万本不同的图书。我们可以不使用为每本书单独定义一个 `Page` 的方式，而是使用动态地址。

```dart
Page(
  path: '/books/:id',
  builder: (data) {
    final id = data['routeParams']['id'] as String;

    return [
      .h1('图书详情'),
      .p('图书编号：$id'),
    ];
  },
)
```

地址中的 `:id` 表达式定义了一个动态参数。

| 访问的地址 | `id` 值 |
|---|---|
| `/books/1` | `1` |
| `/books/42` | `42` |
| `/books/abc` | `abc` |

动态地址参数以 `String` 类型传递。如果你需要的是数值，则必须自行执行转换和校验操作。

```dart
final id = int.tryParse(data['routeParams']['id']);
```

你也可以定义多个动态参数。

```dart
Page(
  path: '/categories/:category/books/:id',
  builder: (data) {
    final params = data['routeParams'];

    return [
      .h1('分类：${params['category']}'),
      .p('图书：${params['id']}'),
    ];
  },
)
```

当访问 `/categories/history/books/25` 地址时，`routeParams` 包含以下数据。

```json
{
  "category": "history",
  "id": "25"
}
```

Tutisella! 会先匹配固定地址，然后再匹配动态地址。因此，当同时定义了 `/books/new` 和 `/books/:id` 时，对 `/books/new` 的请求会匹配到固定页面。

这些操作由 `Page` 类中的 `isDynamic`、`matchPath()` 和 `find()` 方法完成。

[查看源代码 | 页面匹配算法](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/page.dart#L144-L186)

## 4. Builder 函数

`builder` 是用于生成向用户展示的页面内容的函数。

它在源代码中的定义如下。

```dart
final List<Block> Function(Map<String, dynamic> data)? builder;
```

从这个定义中我们可以得出三个重要结论。

- `builder` 接收一个 `Map<String, dynamic>` 作为参数。
- 它返回一个 `List<Block>`。
- 它是一个同步执行的函数。

在 `builder` 内部，你可以使用 Dart 的条件语句、循环、变量和函数。

```dart
Page(
  path: '/books',
  builder: (data) {
    final books = [
      '鹪鹩',
      '穿皮大衣的麦当娜',
      '瘦子麦迈德',
    ];

    return [
      .h1('我的书架'),

      if (books.isEmpty)
        .p('暂无图书。'),

      for (final book in books)
        .p(book),
    ];
  },
)
```

在这个示例中，我们使用了 Dart 可在集合内部使用的 `if` 和 `for` 语句。

当我们向列表中添加新图书并重新评估界面时，新图书也会自动出现在内容中。

如需了解更多关于这些语言特性的信息，可以查看 [Dart Collections](https://dart.dev/language/collections) 文档。

### Builder 何时运行？

在应用的运行期间，`builder` 函数可能会被多次调用。

例如：

- 服务器生成初始 HTML 文档时，
- 浏览器在客户端准备界面时，
- 调用 `setState()` 时，
- 页面所使用的屏幕信息发生变化时，
- 发生应用内页面跳转时。

因此，应避免在 `builder` 内部执行不希望在每次调用时都重复的操作。

下面的用法就是一个例子。

```dart
builder: (data) {
  Client.send('/api/visit', {});

  return [
    .h1('首页'),
  ];
},
```

这种方式可能会导致每当界面重新构建时，相同的 HTTP 请求被重复发送。

对于只需执行一次的客户端操作，建议使用 `pageStarted`；对于由用户触发的操作，则可以使用相应的事件函数。

## 5. Builder 中的 data 参数

传递给 `builder` 函数的 `data` 携带了页面构建过程中所需的数据。

这些数据可以由服务器指定。

例如，假设服务器返回了以下响应。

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

我们可以在页面中直接使用这些数据。

```dart
Page(
  path: '/profile',
  builder: (data) {
    final username = data['username'] as String? ?? '访客';
    final age = data['age'] as int?;
    final isPremium = data['isPremium'] == true;

    return [
      .h1(username),

      if (age != null)
        .p('年龄：$age'),

      if (isPremium)
        .strong('高级会员'),
    ];
  },
)
```

`Server.getPage()` 必须在服务器的 `handle` 函数内部使用，且提供的地址必须与请求地址一致。

传递的数据必须能够转换为 JSON 格式。

### 数据如何传递到浏览器？

Tutisella! 会将来自服务器的页面数据转换为 JSON 格式，随后使用 UTF-8 和 Base64 将其放入 HTML 文档中的一个 `meta` 元素里。

```html
<meta name="tutisella-page-data" content="...">
```

客户端的 JavaScript 代码会读取该数据并将其还原为 Dart 对象。这样服务器和客户端就可以使用相同的初始数据。

**安全方面的重要提示：** Base64 是一种编码方式，并不提供保密性。你添加到 `data` 中的所有信息都可以被浏览器读取。即使是没有在界面上显示的值，也可能存在于 HTML 源码中。

因此，不应将密码、私有 API 密钥以及仅应保留在服务器上的信息添加到 `data` 中。

相关实现：

- [服务器端页面数据的准备](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart)
- [客户端页面数据的读取](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart)

## 6. 配置页面的外观

Tutisella! 提供了 `decoration` 和 `theme` 参数来管理页面的外观。

### Decoration

传给页面的 `Decoration` 用于指定 HTML 文档中 `body` 元素的样式属性。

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
    .h1('你好，世界！'),
    .p('我在页面正中央。'),
  ],
)
```

在这个示例中，直接位于页面下的组件在水平和垂直方向上都进行了居中对齐。

### Theme

`TutisellaTheme` 决定了页面中所使用组件的整体外观。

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

我们可以将创建好的主题用于多个页面。

```dart
Page(
  path: '/',
  theme: theme,
  builder: (_) => [
    .h1('首页'),
  ],
)
```

`isDarkTheme` 参数的默认值设为 `true`。该参数控制向浏览器发送与深色配色方案相关的元数据，而主题颜色则通过 `TutisellaTheme` 进行配置。

[查看源代码 | TutisellaTheme](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/theme.dart)

## 7. 外部资源与 SEO

### Imports

你可能希望在页面中使用外部字体、CSS 文件或 JavaScript 库。

这些资源可以通过 `imports` 参数来定义。

```dart
Page(
  path: '/',
  imports: [
    Import.googleFont('Ubuntu Mono'),
    Import.css('/assets/styles.css'),
    Import.js('/assets/script.js'),
  ],
  builder: (_) => [
    .h1('首页'),
  ],
)
```

Tutisella! 会将定义的资源添加到 HTML 文档的 `head` 部分。

支持的资源类型包括 `googleFont`、`localFont`、`css`、`js` 和 `favicon`。

[查看源代码 | Import](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/assets/import.dart)

### SEO

每个页面都可以拥有各自专属的搜索引擎和社交媒体信息。

```dart
Page(
  path: '/about',
  seo: const Seo(
    title: '关于我们',
    description: '关于我们团队与工作的介绍。',
    language: 'tr',
    keywords: [
      'Tutisella',
      'Dart',
      'Web 开发',
    ],
    includeInSitemap: true,
  ),
  builder: (_) => [
    .h1('关于我们'),
  ],
)
```

Tutisella! 会将在 `Tutisella().init()` 中定义的全局 SEO 设置与页面专属设置合并。

这样你就不必在每个页面中重复定义所有页面通用的信息。

[查看源代码 | Seo](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/seo.dart)

## 8. 页面生命周期

页面开始显示，以及当用户切换到其他页面时关闭当前页面，是应用需要管理的两个重要阶段。

Tutisella! 为这些操作提供了 `pageStarted` 和 `pageClosed` 函数。

```dart
Page(
  path: '/profile',

  pageStarted: () {
    print('个人资料页面已启动。');
  },

  pageClosed: () {
    print('已离开个人资料页面。');
  },

  builder: (_) => [
    .h1('个人资料'),
  ],
)
```

### pageStarted

在页面客户端界面准备完成后执行。

可用于以下操作：

- 发起 HTTP 请求。
- 从本地数据库读取信息。
- 启动动画。
- 创建定时器。
- 更新特定组件的状态。

```dart
Page(
  path: '/profile',

  pageStarted: () async {
    final result = await Client.send('/api/profile', {});

    if (result == null) {
      State('username').setText('无法获取信息。');
      return;
    }

    State('username').setText(
      result['username'] as String? ?? '访客',
    );
  },

  builder: (_) => [
    .h1('个人资料'),
    .p('加载中...', id: 'username'),
  ],
)
```

在这个示例中，页面初次构建时会向用户显示加载中的提示文本。当收到服务器响应时，会更新对应组件的内容。

### pageClosed

在由 Tutisella! 管理的应用内页面跳转过程中，离开当前页面时执行。

这对于释放你创建的资源尤其有用。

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
      .h1('时钟'),
      .p('准备中...', id: 'clock'),
    ],
  );
}
```

当用户跳转到其他页面时，定时器会停止。这样就不会继续为已经不再显示的页面执行不必要的操作。

在关闭浏览器标签页或完全重新加载页面时，无法保证 `pageClosed` 函数一定会运行。不要将关键数据的保存仅依赖于该函数。

## 9. 页面事件

除了生命周期函数外，你还可以直接监听浏览器触发的事件。

```dart
Page(
  path: '/',

  onResize: (details) {
    print('屏幕宽度：${Page.info.width}');
  },

  onOnline: (details) {
    print('已连接互联网。');
  },

  onOffline: (details) {
    print('互联网连接已断开。');
  },

  builder: (_) => [
    .h1('首页'),
  ],
)
```

常用的页面事件如下。

| 事件 | 触发条件 |
|---|---|
| `onLoad` | 当页面及相关资源加载完成时 |
| `onResize` | 当浏览器窗口大小改变时 |
| `onScroll` | 当文档滚动时 |
| `onFocus` | 当浏览器窗口获得焦点时 |
| `onBlur` | 当浏览器窗口失去焦点时 |
| `onOnline` | 当浏览器进入在线状态时 |
| `onOffline` | 当浏览器进入离线状态时 |
| `onVisibilityChange` | 当文档的可见性状态改变时 |
| `onHashChange` | 当 URL 中的片段（fragment）改变时 |
| `onPopState` | 当浏览器历史记录中的活动条目改变时 |
| `onBeforeUnload` | 当文档即将关闭或重新加载时 |

如需更定制化的事件定义，可以使用 `windowEvents` 和 `documentEvents` 参数。

关于浏览器事件工作原理的详细信息，请参阅 [MDN Web Events](https://developer.mozilla.org/en-US/docs/Web/Events) 文档。

## 10. 通过 Page.info 访问页面信息

`Page.info` 是一个提供当前页面及运行环境相关信息的静态属性。

访问该属性不需要创建新的 `Page` 对象。

```dart
final info = Page.info;
```

例如，我们可以根据用户的屏幕宽度来改变页面的内容。

```dart
Page(
  path: '/',
  builder: (data) {
    final info = Page.info;

    return [
      .h1('首页'),

      if (info.isMobile)
        .p('移动端视图'),

      if (info.isTablet)
        .p('平板端视图'),

      if (info.isDesktop)
        .p('桌面端视图'),
    ];
  },
)
```

Tutisella! 会追踪在 `builder` 中读取的屏幕信息。当相关值之一发生变化时，它会触发界面的重新评估。

| 属性 | 说明 |
|---|---|
| `width`, `height` | 浏览器的视口尺寸 |
| `screenWidth`, `screenHeight` | 屏幕尺寸 |
| `isMobile` | 宽度小于 768 像素时为真 |
| `isTablet` | 宽度在 768 到 1024 像素之间时为真 |
| `isDesktop` | 宽度至少为 1024 像素时为真 |
| `isBrowser` | 代码在浏览器环境中运行时为真 |
| `isDebugMode` | 启用开发模式时为真 |
| `isStatic` | 处于静态生成的页面中时为真 |
| `path` | 当前页面的路径地址 |
| `queryParameters` | URL 查询参数 |
| `seo` | 当前页面的 SEO 信息 |

在服务器端由于尚不知晓用户的实际屏幕尺寸，默认使用 1024×768 作为参考值。当浏览器开始运行时，将获取真实尺寸。

`Page.info` 会根据平台使用不同的实现。

- [PageInfo 类](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page_info.dart)
- [服务器实现](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page_info_server.dart)
- [浏览器实现](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page_info_web.dart)

## 11. 缓存与预加载

Tutisella! 提供了一个可选的缓存系统，用于加快页面之间的切换速度。

```dart
Page(
  path: '/about',
  cacheEnabled: true,
  preloadEnabled: true,
  cacheDuration: const Duration(minutes: 10),
  builder: (_) => [
    .h1('关于我们'),
  ],
)
```

这些属性的默认值如下。

| 参数 | 默认值 |
|---|---|
| `cacheEnabled` | `false` |
| `preloadEnabled` | `false` |
| `cacheDuration` | 5 分钟 |

### 缓存

启用缓存后，Tutisella! 可以将符合条件的页面响应保存在客户端内存中。

对于在服务器端生成的页面，会利用 `ETag` 和 `If-None-Match` 机制。如果内容未发生变化，服务器可以返回 `304 Not Modified` 响应。

这样可以避免重复传输相同的 HTML 内容。

### 预加载

可以使用以下方法预先加载用户可能会访问的页面。

```dart
Navigator.preloadPage('/about');
```

要使预加载生效，目标页面必须同时启用 `cacheEnabled` 和 `preloadEnabled` 属性。

为了保护用户专属数据，使用会话系统的页面不会被缓存。

你可以在以下资源中查看该机制的详细信息。

- [Tutisella! Navigator](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigator_web.dart)
- [服务器缓存响应](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigation_response.dart)
- [MDN | HTTP Caching](https://developer.mozilla.org/en-US/docs/Web/HTTP/Guides/Caching)

## 12. 静态页面

内容不常变化且对每位访客都以相同方式生成的页面，可以导出为静态页面。

```dart
Page(
  path: '/about',
  exportStatic: true,
  builder: (_) => [
    .h1('关于我们'),
    .p('关于我们团队的信息。'),
  ],
)
```

在生产环境构建期间，该页面会被导出到以下位置。

```text
build/static/about/index.html
```

静态生成的页面同样可以通过 JavaScript 支持用户交互。但对于在服务器端执行的操作，仍然需要一个独立运行的服务器。

像 `/products/:id` 这样的动态地址无法直接导出为静态页面。进行静态导出时，页面的地址必须是预先确定的。

[查看源代码 | StaticExport](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/static_export.dart)

## 13. 找不到页面时会发生什么？

当 Tutisella! 找不到与所访问地址匹配的页面时，会生成一个默认的 404 页面。

要设计自己的错误页面，可以定义一个路径为 `/404` 的 Page。

```dart
Page notFoundPage() {
  return Page(
    path: '/404',
    seo: const Seo(
      title: '页面未找到',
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
          .p('未找到您访问的页面。'),
          .link('/', text: '返回首页'),
        ],
      ),
    ],
  );
}
```

你只需像添加其他页面一样，将该页面添加到 `pages()` 函数中即可。

```dart
List<Page> pages() => [
  homePage(),
  aboutPage(),
  notFoundPage(),
];
```

Tutisella! 会对未匹配的地址使用该页面，并将 HTTP 状态码设置为 `404`。

在动态地址中还有一个需要注意的重要细节。当定义了 `/books/:id` 路由时，`/books/999` 是一个有效的路由匹配。但框架本身无法自动得知数据源中是否存在编号为 999 的图书。

在这种情况下，在服务器端检查记录是否存在并生成适当的 HTTP 响应，是应用自身的职责。