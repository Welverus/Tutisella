# SEO 与 Manifest

为了让网站在搜索引擎中显示正确的标题、在社交媒体分享时生成图片和摘要，并且能够像应用一样添加到设备中，需要配置元数据和配置文件。

Tutisella! 通过 `Seo` 类和 `manifestData` 自动生成并提供所有这些内容。

| 输出内容 | 在何处管理？ | 作用 |
|---|---|---|
| HTML 元标签 | `Seo` | 标题、描述、搜索引擎规则、社交媒体卡片。 |
| `manifest.json` | `Seo` 与 `manifestData` | 面向浏览器和移动设备的应用信息。 |
| `robots.txt` | `Seo` | 搜索引擎爬虫允许访问的路径。 |
| `sitemap.xml` | `Seo` 与 `Page` | 通知搜索引擎的页面列表。 |

## 1. 全局与页面级 SEO

你在 `Tutisella().init()` 中定义应用的通用信息，在每个 `Page` 中定义页面专属信息。

```dart
void main(List<String> arguments) {
  Tutisella().init(
    pages,
    seo: const Seo(
      siteUrl: 'https://ornek.com',
      siteName: '我的站点',
      language: 'tr',
      locale: 'tr_TR',
      author: '团队',
      themeColor: '#171717',
      favicon: '/assets/favicon.png',
      faviconType: 'image/png',
    ),
  );
}
```

你在页面中定义的 `Seo` 会覆盖（合并）全局设置。

```dart
Page(
  path: '/about',
  seo: const Seo(
    title: '关于我们',
    description: '关于我们团队和项目的信息。',
    keywords: ['Tutisella', 'Dart', 'Web'],
    includeInSitemap: true,
  ),
  builder: (_) => [
    .h1('关于我们'),
  ],
)
```

> 在全局 `Seo` 中定义 `siteUrl` 非常重要。绝对地址（`canonical`、`og:image`、`sitemap.xml`）都会基于该字段进行解析。

### 合并行为

如果你在某个页面中仅修改了 `title` 或 `description`，Tutisella! 会重置来自全局设置的旧 `ogTitle` 或 `ogDescription` 值。这样社交媒体卡片就不会保留旧的页面标题。如果你想为页面单独设置另一个 `ogTitle`，可以直接定义它。

## 2. 基本元标签与图标

| 参数 | 说明 |
|---|---|
| `siteUrl` | 网站的主地址（`https://ornek.com`）。 |
| `siteName` | 网站的通用名称。 |
| `title` | 浏览器标签页和搜索结果标题。 |
| `description` | 页面描述。 |
| `language` | HTML `lang` 属性（`tr`、`en` 等）。 |
| `locale` | Open Graph 语言和地区代码（`tr_TR`）。 |
| `keywords` | 关键词列表。 |
| `canonical` | 页面的规范主地址。若未提供，则根据 `siteUrl` 和页面路径生成。 |
| `author`、`publisher`、`copyright` | 作者、发布者和版权信息。 |
| `applicationName`、`themeColor` | 应用名称和主题颜色。 |
| `favicon`、`faviconType`、`faviconSizes` | 主站点图标。 |
| `favicons` | 按尺寸区分的多个图标（`{'32x32': '/assets/icon-32.png'}`）。 |
| `appleTouchIcon`、`maskIcon`、`maskIconColor` | Apple 与 Safari 图标设置。 |
| `alternateLanguages` | 不同语言的页面映射（`{'en': '/en/about'}`）。 |
| `meta` | 额外的自定义元标签（`Map<String, String>`）。 |

## 3. 社交媒体卡片（Open Graph 与 Twitter）

你可以指定分享链接时显示的标题、描述和图片。

```dart
Page(
  path: '/blog/merhaba',
  seo: const Seo(
    title: '你好 Tutisella!',
    description: '使用 Dart 从头到尾进行 Web 开发。',
    ogType: 'article',
    ogImage: '/assets/kapak.png',
    ogImageAlt: '封面图片',
    ogImageWidth: 1200,
    ogImageHeight: 630,
    twitterCard: 'summary_large_image',
    twitterSite: '@welverus',
  ),
  builder: (_) => [
    .h1('你好 Tutisella!'),
  ],
)
```

如果未提供 `ogTitle` 则使用 `title`，未提供 `ogDescription` 则使用 `description`。如果未提供 `twitterImage` 则使用 `ogImage`。

还可以使用 `openGraph` 和 `twitter` 映射表来添加自定义键。

## 4. 搜索引擎验证与 JSON-LD

### 网站验证

你可以直接传入搜索引擎的所有权验证码。

| 参数 | 生成的标签 |
|---|---|
| `googleVerification` | `google-site-verification` |
| `bingVerification` | `msvalidate.01` |
| `yandexVerification` | `yandex-verification` |
| `facebookVerification` | `facebook-domain-verification` |
| `pinterestVerification` | `p:domain_verify` |

### 结构化数据（jsonLd）

使用 `jsonLd` 列表向搜索引擎提供文章、产品或组织等结构化数据。

```dart
Page(
  path: '/',
  seo: const Seo(
    jsonLd: [
      {
        '@context': 'https://schema.org',
        '@type': 'WebSite',
        'name': 'Tutisella!',
        'url': 'https://ornek.com',
      },
    ],
  ),
  builder: (_) => [
    .h1('首页'),
  ],
)
```

Tutisella! 会安全地将该映射表转换为 `<script type="application/ld+json">` 标签。

## 5. 抓取规则与 robots.txt

### 页面级规则

你可以控制页面是否被搜索引擎索引或是否跟踪其中的链接。

| 参数 | 说明 |
|---|---|
| `noIndex` | 若为 `true`，页面不会显示在搜索结果中。 |
| `noFollow` | 若为 `true`，不会跟踪页面中的链接。 |
| `noArchive` | 禁止网页被缓存存档。 |
| `noSnippet` | 禁止在搜索结果中显示文本摘要。 |
| `noTranslate` | 禁止提供翻译提示。 |
| `noImageIndex` | 禁止索引页面中的图片。 |
| `maxSnippet`、`maxVideoPreview`、`maxImagePreview` | 预览大小限制。 |
| `botRules` | 针对特定爬虫的自定义规则（`{'googlebot': 'noindex'}`）。 |

### robots.txt 文件

启动时会生成 `build/robots.txt` 文件，并通过 `/robots.txt` 地址提供服务。

```dart
seo: const Seo(
  siteUrl: 'https://ornek.com',
  robotsAllow: ['/'],
  robotsDisallow: ['/admin', '/private'],
),
```

开启 `isDebugMode: true` 时，Tutisella! 会自动禁止所有抓取（`Disallow: /`）并为所有页面添加 `noindex`，以防止开发站点被搜索引擎收录。未找到页面（`/404`）同样适用此规则。

## 6. 站点地图（sitemap.xml）

Tutisella! 会扫描定义了固定路径的页面并生成 `build/sitemap.xml` 文件。页面要被收录进站点地图，必须满足以下三个条件。

1. 全局 `Seo` 中必须定义了有效的 `siteUrl`。
2. 页面的 `Seo` 设置中必须包含 `includeInSitemap: true`。
3. 页面不能设置 `noIndex: true`，且页面路径不能是动态的（例如 `/docs/:id`）。

```dart
Page(
  path: '/pricing',
  seo: Seo(
    title: '定价',
    includeInSitemap: true,
    lastModified: DateTime.utc(2026, 12, 18),
  ),
  builder: (_) => [
    .h1('定价'),
  ],
)
```

> 当 `isDebugMode: true` 或未定义 `siteUrl` 时，请求 `/sitemap.xml` 会返回 `404`。

## 7. Web 应用清单（manifest.json）

Tutisella! 会在启动时生成 `build/manifest.json` 文件，并默认向页面添加 `<link rel="manifest" href="/manifest.json">` 标签。

基本字段（`name`、`short_name`、`description`、`lang`、`theme_color`、`icons`）会自动从 `Seo` 设置中获取。你可以通过 `Tutisella().init()` 中的 `manifestData` 映射表传入需要添加或修改的字段。

```dart
Tutisella().init(
  pages,
  seo: const Seo(
    siteName: '我的书库',
    language: 'tr',
    themeColor: '#171717',
    favicon: '/assets/icon.png',
    faviconSizes: '512x512',
    faviconType: 'image/png',
  ),
  manifestData: {
    'short_name': '书库',
    'display': 'standalone',
    'background_color': '#0A0A0A',
    'start_url': '/',
  },
);
```

你在 `manifestData` 中传入的值会覆盖自动生成的字段。

## 8. 常见错误

**访问 `/sitemap.xml` 时返回 404。**
可能有两个原因：开启了 `isDebugMode: true`，或者全局 `Seo` 中未定义 `siteUrl`。请检查这两项。

**我的页面没有出现在 `sitemap.xml` 中。**
请确保在页面的 `seo` 字段中传入了 `includeInSitemap: true`。此外，像 `/docs/:id` 这样的动态路由不会自动添加。

**`robots.txt` 中一直显示 `Disallow: /`。**
你当前处于开发模式（`isDebugMode: true`）。上线发布时请将 `isDebugMode: false`。

**社交媒体分享时没有显示图片。**
为了使 `ogImage` 地址能够以 `https://...` 形式访问，必须在全局 `Seo` 中定义 `siteUrl`。

## 总结

| 需求 | 使用 |
|---|---|
| 全站通用元信息设置 | `Tutisella().init(pages, seo: Seo(...))` |
| 页面专属标题与描述 | `Page(seo: Seo(...))` |
| 社交媒体分享卡片 | `ogImage`、`ogTitle`、`twitterCard` |
| 对搜索引擎隐藏 | `noIndex: true`、`noFollow: true` |
| `robots.txt` 规则 | `robotsAllow`、`robotsDisallow` |
| 收录到 `sitemap.xml` | `siteUrl` + `includeInSitemap: true` |
| 自定义 `manifest.json` | `Tutisella().init(..., manifestData: {...})` |
