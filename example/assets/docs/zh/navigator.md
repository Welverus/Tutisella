# 使用 Navigator 进行页面导航！

在 Web 应用中，用户需要在不同页面之间来回切换。例如查看商品详情、登录后进入用户面板，或返回之前访问过的页面，都属于这类操作。

在 Tutisella! 中，我们可以使用 `Navigator` 类来管理页面之间的跳转。

除了页面跳转之外，`Navigator` 还负责管理浏览器历史记录、页面预加载、页面缓存以及保持滚动位置等操作。

## 1. 什么是 Navigator？

`Navigator` 是 Tutisella! 在客户端运行的导航类。

由于其所有方法均定义为静态方法，因此你无需创建 `Navigator` 实例。

```dart
Navigator.goPage('/about');
```

这条语句会引导用户前往 `/about` 地址。

例如，当用户点击某个按钮时，我们可以打开个人资料页面。

```dart
Block.button(
  text: '查看我的个人资料',
  onClick: (details) {
    Navigator.goPage('/profile');
  },
)
```

在满足条件的情况下，Tutisella! 可以无需完全重新加载当前 HTML 文档即可渲染目标页面。从而在拥有独立地址的页面之间提供类似 SPA (Single Page Application) 的导航体验。

> `Navigator` 运行在浏览器环境中。如需在服务器端执行 HTTP 重定向，你应当使用 `handle` 和 `Response` 类。

[查看源码 | Navigator 类](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigator_web.dart)

## 2. Navigator 的方法与属性

下表列出了 `Navigator` 类提供的所有公共方法与属性。

| 方法或属性 | 返回类型 | 作用 |
|---|---|---|
| `goPage(path)` | `Future<bool>` | 跳转到指定地址。 |
| `replacePage(path)` | `Future<bool>` | 替换当前历史记录并跳转到另一页面。 |
| `backPage()` | `void` | 在浏览器历史记录中后退。 |
| `forwardPage()` | `void` | 在浏览器历史记录中前进。 |
| `reloadPage()` | `Future<bool>` | 使用最新内容重新加载当前页面。 |
| `preloadPage(path)` | `Future<bool>` | 尝试预先加载目标页面。 |
| `clearPageCache()` | `void` | 清空页面缓存。 |
| `isNavigating` | `bool` | 指示当前是否存在正在进行中的应用内导航请求。 |
| `cacheCount` | `int` | 返回缓存中当前有效页面的数量。 |

## 3. 使用 GoPage 切换页面

`goPage()` 方法用于跳转到指定的地址。

让我们准备一个包含两个不同页面的简单应用。

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      Block.h1('首页'),

      Block.button(
        text: '关于我们',
        onClick: (details) {
          Navigator.goPage('/about');
        },
      ),
    ],
  ),

  Page(
    path: '/about',
    builder: (data) => [
      Block.h1('关于我们'),

      Block.button(
        text: '返回首页',
        onClick: (details) {
          Navigator.goPage('/');
        },
      ),
    ],
  ),
];
```

当用户点击“关于我们”按钮时，浏览器地址会变为 `/about`，并显示相应页面的内容。

### 异步使用

`goPage()` 方法会返回一个 `Future<bool>`。

```dart
Block.button(
  text: '前往我的个人资料',
  onClick: (details) async {
    final result = await Navigator.goPage('/profile');

    if (!result) {
      print('页面跳转未能完成。');
    }
  },
)
```

当跳转请求被取消或无法处理时，可能会返回 `false`。

返回 `true` 表示导航操作已执行，或已交由浏览器的标准导航机制处理，但并不保证目标服务器一定返回了成功的 HTTP 响应。

### 跳转到外部地址

`goPage()` 也可以用于跳转到其他网站。

```dart
Navigator.goPage(
  'https://github.com/Welverus/Tutisella',
);
```

对于外部 HTTP 和 HTTPS 地址，将使用浏览器的标准导航机制。

## 4. ReplacePage 与浏览器历史记录

`goPage()` 与 `replacePage()` 方法之间的主要区别在于它们管理浏览器历史记录的方式不同。

假设用户依次访问了以下页面。

```text
首页 → 登录 → 用户面板
```

如果用户在成功登录后执行以下操作：

```dart
Navigator.goPage('/dashboard');
```

浏览器历史记录将如下所示。

```text
/
└── /login
    └── /dashboard
```

当用户按下浏览器的后退按钮时，将会返回到 `/login` 地址。

不过，在登录完成后，我们可以使用以下方法。

```dart
Navigator.replacePage('/dashboard');
```

此时，当前的 `/login` 记录会被替换为 `/dashboard`。

```text
/
└── /dashboard
```

用户按下后退按钮时，就会直接回到首页。

| 用法 | 在浏览器历史记录中的行为 |
|---|---|
| `goPage('/profile')` | 跳转到另一地址时创建一条新记录。 |
| `replacePage('/profile')` | 替换当前记录。 |

`replacePage()` 在以下场景中尤为实用。

- 成功登录后进入用户面板。
- 注册完成后打开个人资料页面。
- 离开临时的加载画面。
- 在搜索筛选条件变更时避免产生多余的历史记录。

这些操作通过浏览器的 History API 机制完成。

- [MDN | History.pushState](https://developer.mozilla.org/en-US/docs/Web/API/History/pushState)
- [MDN | History.replaceState](https://developer.mozilla.org/en-US/docs/Web/API/History/replaceState)

## 5. 在浏览器历史记录中移动

### BackPage

用于返回浏览器历史记录中的上一条记录。

```dart
Block.button(
  text: '返回',
  onClick: (details) {
    Navigator.backPage();
  },
)
```

### ForwardPage

用于前进到浏览器历史记录中的下一条记录。

```dart
Block.button(
  text: '前进',
  onClick: (details) {
    Navigator.forwardPage();
  },
)
```

假设我们拥有如下浏览历史。

```text
首页 → 图书 → 图书详情
```

当处于图书详情页面时，如果调用 `backPage()`，就会回到图书页面。

```text
首页 → [图书] → 图书详情
```

随后如果调用 `forwardPage()`，则会再次回到图书详情页面。

```text
首页 → 图书 → [图书详情]
```

这些方法使用的是浏览器自身的历史记录。因此，用户的历史记录中也可能包含应用之外的网站。

如果你希望确保用户准确到达某个特定页面，应当通过 `goPage()` 或 `replacePage()` 明确指定目标地址。

## 6. 使用 ReloadPage 刷新页面

你可以使用 `reloadPage()` 方法获取当前页面的最新内容。

```dart
Block.button(
  text: '刷新',
  onClick: (details) async {
    await Navigator.reloadPage();
  },
)
```

该方法在重新加载当前地址时，不会使用 Tutisella! 页面缓存中的现有副本，也不会向浏览器历史记录添加新记录。

当需要重新获取服务器端已变更的数据时，这非常有用。

### ReloadPage 与 setState 之间的区别

这两种方式都会导致界面显示的内容发生变化，但它们的工作原理不同。

| 特性 | `setState()` | `Navigator.reloadPage()` |
|---|---|---|
| 重新评估当前界面 | 是 | 是 |
| 向服务器请求最新页面内容 | 否 | 是 |
| 保留当前地址 | 是 | 是 |
| 创建新的历史记录 | 否 | 否 |
| 执行页面跳转生命周期 | 否 | 在应用内刷新时为是 |

例如，当你修改一个计数器的值时可以使用 `setState()`，而当你想重新获取服务器上更新的商品列表时则可以使用 `reloadPage()`。

## 7. 在动态页面之间导航

Tutisella! 的动态页面地址受 `Navigator` 支持。

让我们定义一个图书详情页面。

```dart
Page(
  path: '/books/:id',
  builder: (data) {
    final id = data['routeParams']['id'] as String;

    return [
      Block.h1('图书详情'),
      Block.p('图书编号: $id'),
    ];
  },
)
```

接着我们就可以跳转到任意图书的页面。

```dart
Navigator.goPage('/books/42');
```

此时 `routeParams` 包含如下数据。

```json
{
  "id": "42"
}
```

在实际应用中，我们可以根据变量生成地址。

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

我们可以将创建好的函数用于不同的图书。

```dart
Page(
  path: '/books',
  builder: (data) => [
    bookButton('42', '林莺'),
    bookButton('43', '瘦子麦麦德'),
    bookButton('44', '穿皮大衣的麦当娜'),
  ],
)
```

这样一来，只需一个动态 `Page` 定义，就能在不同图书对应的页面之间实现切换。

### 查询参数

在导航过程中，也可以通过 URL 传递额外参数。

```dart
Navigator.goPage('/search?q=dart&page=2');
```

使用用户输入的值构造地址时，可以借助 Dart 的 `Uri` 类。

```dart
final url = Uri(
  path: '/search',
  queryParameters: {
    'q': 'Dart 编程',
    'page': '2',
  },
);

Navigator.goPage(url.toString());
```

`Uri` 类会自动处理空格和特殊字符所需的 URL 编码操作。

在服务器端，你可以在 `handle` 中通过 `request.url.queryParameters` 访问这些参数。

## 8. 跳转到页面内的特定区域

在 URL 中位于 `#` 字符之后的部分称为 **fragment**。

借助 fragment，我们可以定位到页面内的某个特定 HTML 元素。

```dart
Page(
  path: '/article',
  builder: (data) => [
    Block.h1('Dart 编程'),

    Block.button(
      text: '跳转到评论',
      onClick: (details) {
        Navigator.goPage('/article#comments');
      },
    ),

    Block.p('文章内容...'),

    Block.h2(
      '评论',
      id: 'comments',
    ),
  ],
)
```

当用户点击按钮时，Tutisella! 会找到标识为 `comments` 的元素并将其滚动到可视区域内。

当当前地址与目标地址之间唯一的差异就是 fragment 时，Tutisella! 无需重新请求页面的 HTML 内容即可完成该操作。

```dart
Navigator.goPage('#comments');
```

这一特性在长篇文档页面、文章以及目录区域中尤为实用。

## 9. Block.link 与 Navigator 的关系

每次跳转页面时，并不一定非要定义一个按钮和 `onClick` 函数。

Tutisella! 为此提供了开箱即用的链接组件。

```dart
Block.link(
  '/about',
  text: '关于我们',
)
```

该组件会在 HTML 中生成一个 `a` 元素。

```html
<a href="/about" data-tutisella-navigate="1">
  关于我们
</a>
```

`data-tutisella-navigate` 属性表示在条件允许时，该链接可以由 Tutisella! 的导航系统接管处理。

当用户点击该链接时，Tutisella! 会评估目标地址；如果存在匹配的应用内页面，则会通过 `Navigator.goPage()` 执行跳转。

### 使用标准浏览器行为

如果你希望某个链接直接由浏览器处理，可以使用 `native` 参数。

```dart
Block.link(
  '/about',
  text: '关于我们',
  native: true,
)
```

### 在新标签页中打开

```dart
Block.link(
  'https://github.com/Welverus/Tutisella',
  text: '在 GitHub 上查看',
  target: '_blank',
)
```

使用 `target: '_blank'` 时，Tutisella! 默认还会自动添加 `rel="noopener noreferrer"` 属性。

### 创建导航菜单

我们可以将多个链接组合在 `Block.nav()` 中。

```dart
Block.nav(
  label: '主菜单',
  contents: [
    Block.link('/', text: '首页'),
    Block.link('/books', text: '图书'),
    Block.link('/about', text: '关于我们'),
    Block.link('/contact', text: '联系我们'),
  ],
)
```

在普通页面链接中使用 `Block.link()`，可以保留浏览器的内置功能，例如复制链接地址和在新标签页中打开。

而当你想在某项操作结束后以编程方式切换页面时，则可以使用 `Navigator` 的方法。

[查看源码 | Navigation 与 Block.link](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/navigation.dart)

## 10. 页面缓存

想象一个用户会反复访问相同页面的应用。

每次切换都重新传输相同的 HTML 内容可能会增加网络流量。Tutisella! 提供了一种缓存机制，可以将符合条件的页面内容保存在客户端内存中，从而降低这一开销。

缓存行为可以针对每个页面单独进行配置。

```dart
Page(
  path: '/about',
  cacheEnabled: true,
  cacheDuration: const Duration(minutes: 10),
  builder: (data) => [
    Block.h1('关于我们'),
    Block.p('我们的企业信息。'),
  ],
)
```

| 参数 | 默认值 | 作用 |
|---|---|---|
| `cacheEnabled` | `false` | 允许对该页面进行缓存。 |
| `cacheDuration` | 5 分钟 | 指定页面可以在缓存中保留的时长。 |
| `preloadEnabled` | `false` | 允许对该页面进行预加载。 |

### 缓存是如何工作的？

对于由服务器生成且允许缓存的页面，Tutisella! 会利用 HTTP 的 `ETag` 机制。

服务器会根据生成的 HTML 内容的 SHA-256 摘要生成一个 `ETag` 值。

当用户再次访问同一页面时，客户端会将缓存内容的校验信息发送给服务器。

```http
If-None-Match: "abc123"
```

如果内容未发生变化，服务器可以返回以下状态码。

```http
304 Not Modified
```

在这种情况下，客户端会使用之前保存的 HTML 内容。

如果内容发生了变化，服务器会发送最新的 HTML 文档，并刷新缓存。

```text
页面请求
     │
     ▼
缓存中是否有记录？
     │
     ├── 否 → 获取 HTML 内容
     │
     └── 是 → 在服务器上验证
                    │
                    ├── 304 → 使用缓存中的内容
                    │
                    └── 200 → 使用新内容
```

因此，启用缓存并不总是意味着完全消除 HTTP 请求。在验证内容时效性的同时，可以避免重复传输相同的 HTML 文档。

### 查看缓存中的页面数量

```dart
final count = Navigator.cacheCount;

print('缓存中有 $count 个页面。');
```

### 清空缓存

```dart
Navigator.clearPageCache();
```

此操作会清空 Tutisella! 的导航缓存，并取消正在进行的预加载任务。

浏览器历史记录、IndexedDB 数据以及其他存储空间不会受到此操作的影响。

### 缓存限制

在当前的 Navigator 实现中，为了限制内存占用，设定了一些上限。

| 属性 | 上限 |
|---|---|
| 缓存中的页面数量 | 12 |
| 总 HTML 长度 | 2,097,152 个字符 |
| 单页 HTML 长度 | 524,288 个字符 |
| 缓存时长 | 30 分钟 |
| 并发预加载 | 2 |

使用了会话信息的服务器响应以及带有 `Cache-Control: no-store` 响应头的响应不会被纳入导航缓存。

- [查看源码 | Navigator 缓存机制](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigator_web.dart)
- [查看源码 | NavigationResponse](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigation_response.dart)
- [MDN | ETag](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/ETag)

## 11. 使用 PreloadPage 预加载页面

预加载（英文对应为 **preloading**），是指在用户尚未跳转到某个可能会访问的页面之前，提前准备该页面内容的过程。

假设正在浏览图书列表的用户很有可能会点击查看某本图书的详情。

首先，让我们在目标页面上启用所需属性。

```dart
Page(
  path: '/books/:id',
  cacheEnabled: true,
  preloadEnabled: true,
  cacheDuration: const Duration(minutes: 5),
  builder: (data) {
    final id = data['routeParams']['id'];

    return [
      Block.h1('图书详情'),
      Block.p('图书编号: $id'),
    ];
  },
)
```

现在我们可以尝试预先加载该页面。

```dart
final result = await Navigator.preloadPage('/books/42');

if (result) {
  print('图书页面已在缓存中就绪。');
}
```

此操作不会改变用户当前所在的页面或浏览器历史记录。

### 随鼠标移动自动预加载

Tutisella! 为符合条件的 `Block.link()` 链接提供自动预加载支持。

```dart
Block.link(
  '/books/42',
  text: '林莺',
)
```

当用户将鼠标指针悬停在链接上时，Tutisella! 会检查目标页面的预加载配置。

当鼠标在链接上停留约 100 毫秒时，即可触发预加载操作。

借助这一行为，在用户点击链接之前，目标页面的内容就已经开始准备了。

为了使预加载生效，目标页面必须满足以下条件。

```dart
cacheEnabled: true,
preloadEnabled: true,
```

此外，缓存时长必须大于零，且服务器响应需要符合缓存条件。

对每个链接都进行预加载可能会造成不必要的网络流量。将此功能用于访问概率较高的页面会更加高效。

[查看源码 | 预加载算法](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/navigator/navigator_web.dart#L423-L470)

## 12. 使用 IsNavigating 检查跳转状态

当某次页面跳转正在进行时，你可能希望阻止用户发起新的跳转。

`isNavigating` 属性正可用于此目的。

```dart
Block.button(
  text: '查看图书',
  onClick: (details) async {
    if (Navigator.isNavigating) return;

    await Navigator.goPage('/books');
  },
)
```

在这个示例中，如果存在正在进行中的导航请求，我们就阻止了新操作的发起。

Tutisella! 内部也会管理并发的导航请求。当启动新的导航操作时，先前仍在进行的应用内跳转请求可能会被取消。

这种机制有助于防止较早发起但较晚完成的请求覆盖用户最后选择的页面。

## 13. 页面生命周期与导航

在 Tutisella! 中进行页面跳转时，我们可以利用 `Page` 类提供的两个重要生命周期函数。

- `pageStarted`
- `pageClosed`

```dart
Page(
  path: '/profile',

  pageStarted: () {
    print('个人资料页面已启动。');
  },

  pageClosed: () {
    print('已离开个人资料页面。');
  },

  builder: (data) => [
    Block.h1('个人资料'),
  ],
)
```

`pageStarted` 会在页面在客户端准备就绪后执行。

而 `pageClosed` 则会在由 Tutisella! 管理的应用内页面切换离开当前页面时执行。

例如，我们可以创建一个定期获取数据的定时器。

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
          print('正在检查数据。');
        },
      );
    },

    pageClosed: () {
      timer?.cancel();
      timer = null;
    },

    builder: (data) => [
      Block.h1('控制面板'),
    ],
  );
}
```

当用户进入控制面板时，定时器会启动。当通过应用内跳转前往其他页面时，定时器会停止。

在关闭浏览器标签页或跳转到外部网站等情况下，无法保证 `pageClosed` 函数一定会执行。

## 14. Navigator 在后台是如何工作的？

在 Tutisella! 中从一个页面跳转到另一个页面时，客户端会执行一系列操作。

例如，假设我们调用了以下方法。

```dart
await Navigator.goPage('/books/42');
```

Tutisella! 首先会评估目标地址以及应用中已注册的页面。

当找到适合应用内跳转的页面时，通常会执行以下流程。

```text
Navigator.goPage('/books/42')
           │
           ▼
      验证目标地址
           │
           ▼
     查找已注册页面
           │
           ▼
       评估缓存
           │
           ▼
     获取页面内容
           │
           ▼
     验证 HTML 文档
           │
           ▼
    更新浏览器历史记录
           │
           ▼
    清理上一页面的状态
           │
           ▼
      pageClosed()
           │
           ▼
    插入新的 HTML 内容
           │
           ▼
  创建 Block 与事件绑定
           │
           ▼
     设置滚动位置
           │
           ▼
      pageStarted()
```

在跳转过程中，上一页面所属的事件监听器、临时 State 变更、打开的模态窗口、通知以及正在运行的动画都会被清理。

在生成新页面的 HTML 内容时，文档标题、meta 标签以及页面数据也会随之更新。

### 每次跳转都在应用内完成吗？

在某些情况下，Tutisella! 会回退到浏览器的标准页面加载机制。

例如：

- 目标地址未匹配到任何已注册的页面，
- 目标页面属于不同的应用构建版本，
- 页面之间存在不兼容的 JavaScript 或样式文件，
- 未能从服务器获取到预期的 HTML 文档结构，
- 目标地址属于外部网站。

这些检查有助于防止将与当前应用不兼容的 HTML 文档插入到正在运行的界面中。

### 保持滚动位置

假设你浏览一个长图书列表到了中间位置，并点击进入了某本图书的详情页。

当返回时如果又从列表最顶部开始，可能会影响用户体验。

Tutisella! 会保存浏览器历史记录中每一条记录对应的水平与垂直滚动位置。通过历史记录后退或前进时，会尝试恢复之前保存的位置。

在当前实现中，最多会保存 50 条历史记录的滚动位置。

- [查看源码 | 页面跳转算法](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/navigator/navigator_web.dart#L559-L706)
- [查看源码 | 浏览器事件与历史记录管理](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/navigator/navigator_web.dart#L728-L844)
- [MDN | 使用 History API](https://developer.mozilla.org/en-US/docs/Web/API/History_API/Working_with_the_History_API)

## 总结

在 Tutisella! 中执行导航操作时，你可以根据需求选择合适的方法。

| 你想要执行的操作 | 用法 |
|---|---|
| 跳转到另一个页面 | `Navigator.goPage('/about')` |
| 替换当前历史记录 | `Navigator.replacePage('/about')` |
| 在历史记录中后退 | `Navigator.backPage()` |
| 在历史记录中前进 | `Navigator.forwardPage()` |
| 刷新当前页面 | `Navigator.reloadPage()` |
| 预加载某个页面 | `Navigator.preloadPage('/about')` |
| 清空页面缓存 | `Navigator.clearPageCache()` |
| 获取导航状态 | `Navigator.isNavigating` |
| 获取缓存中的页面数量 | `Navigator.cacheCount` |
| 跳转到特定 HTML 元素 | `Navigator.goPage('#comments')` |
| 创建标准链接 | `Block.link('/about')` |
| 使用浏览器的原生导航 | `Block.link('/about', native: true)` |

`Navigator` 类将 Tutisella! 在服务器端生成的页面结构与浏览器的历史记录、缓存以及 DOM 机制结合在一起，从而实现对应用内导航的管理。
