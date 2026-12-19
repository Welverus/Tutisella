# SEO and Manifest

For a website to appear with the right title in search engines, display an image and summary when shared on social media, and be installable like an app on devices, metadata and configuration files are required.

Tutisella! automatically generates and serves all of these through the `Seo` class and `manifestData`.

| Output | Where is it managed? | What does it do? |
|---|---|---|
| HTML meta tags | `Seo` | Title, description, search engine rules, social media cards. |
| `manifest.json` | `Seo` and `manifestData` | Application details for browsers and mobile devices. |
| `robots.txt` | `Seo` | Which URLs search engine crawlers are allowed to access. |
| `sitemap.xml` | `Seo` and `Page` | List of pages to report to search engines. |

## 1. Global and per-page SEO

You define your application's shared information inside `Tutisella().init()`, and page-specific information inside each `Page`.

```dart
void main(List<String> arguments) {
  Tutisella().init(
    pages,
    seo: const Seo(
      siteUrl: 'https://ornek.com',
      siteName: 'My Site',
      language: 'tr',
      locale: 'tr_TR',
      author: 'Team',
      themeColor: '#171717',
      favicon: '/assets/favicon.png',
      faviconType: 'image/png',
    ),
  );
}
```

The `Seo` defined on a page overrides (merges with) the global settings.

```dart
Page(
  path: '/about',
  seo: const Seo(
    title: 'About Us',
    description: 'Information about our team and projects.',
    keywords: ['Tutisella', 'Dart', 'Web'],
    includeInSitemap: true,
  ),
  builder: (_) => [
    .h1('About Us'),
  ],
)
```

> Defining `siteUrl` inside the global `Seo` is very important. Absolute URLs (`canonical`, `og:image`, `sitemap.xml`) are resolved using this field.

### Merge behavior

If you only change `title` or `description` on a page, Tutisella! resets the old `ogTitle` or `ogDescription` values inherited from the global settings. That way, the social media card is not left with the old page title. If you want to provide a different page-specific `ogTitle`, you can define it directly.

## 2. Core meta tags and icons

| Parameter | Description |
|---|---|
| `siteUrl` | The main URL of the site (`https://ornek.com`). |
| `siteName` | The overall name of the site. |
| `title` | Browser tab and search result title. |
| `description` | Page description. |
| `language` | HTML `lang` attribute (`tr`, `en`, etc.). |
| `locale` | Open Graph language and region code (`tr_TR`). |
| `keywords` | List of keywords. |
| `canonical` | Primary URL of the page. If omitted, it is generated from `siteUrl` and the page path. |
| `author`, `publisher`, `copyright` | Author, publisher, and copyright information. |
| `applicationName`, `themeColor` | Application name and theme color. |
| `favicon`, `faviconType`, `faviconSizes` | Main site icon. |
| `favicons` | Multiple icons by size (`{'32x32': '/assets/icon-32.png'}`). |
| `appleTouchIcon`, `maskIcon`, `maskIconColor` | Apple and Safari icon settings. |
| `alternateLanguages` | Pages in different languages (`{'en': '/en/about'}`). |
| `meta` | Additional custom meta tags (`Map<String, String>`). |

## 3. Social media cards (Open Graph and Twitter)

You can specify the title, description, and image that appear when a link is shared.

```dart
Page(
  path: '/blog/merhaba',
  seo: const Seo(
    title: 'Hello Tutisella!',
    description: 'End-to-end web development with Dart.',
    ogType: 'article',
    ogImage: '/assets/kapak.png',
    ogImageAlt: 'Cover image',
    ogImageWidth: 1200,
    ogImageHeight: 630,
    twitterCard: 'summary_large_image',
    twitterSite: '@welverus',
  ),
  builder: (_) => [
    .h1('Hello Tutisella!'),
  ],
)
```

If `ogTitle` is not provided, `title` is used; if `ogDescription` is not provided, `description` is used. If `twitterImage` is not provided, `ogImage` is used.

There are also `openGraph` and `twitter` maps for adding custom keys.

## 4. Search engine verification and JSON-LD

### Site verification

You can pass search engine ownership verification codes directly.

| Parameter | Generated tag |
|---|---|
| `googleVerification` | `google-site-verification` |
| `bingVerification` | `msvalidate.01` |
| `yandexVerification` | `yandex-verification` |
| `facebookVerification` | `facebook-domain-verification` |
| `pinterestVerification` | `p:domain_verify` |

### Structured data (jsonLd)

The `jsonLd` list is used to provide structured data such as articles, products, or organizations to search engines.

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
    .h1('Home'),
  ],
)
```

Tutisella! safely converts this map into a `<script type="application/ld+json">` tag.

## 5. Crawling rules and robots.txt

### Page-level rules

You can control whether a page is indexed by search engines or whether its links are followed.

| Parameter | Description |
|---|---|
| `noIndex` | If `true`, the page is not shown in search results. |
| `noFollow` | If `true`, links on the page are not followed. |
| `noArchive` | Prevents the page from being cached. |
| `noSnippet` | Prevents a text snippet from appearing in search results. |
| `noTranslate` | Prevents translation suggestions. |
| `noImageIndex` | Prevents images on the page from being indexed. |
| `maxSnippet`, `maxVideoPreview`, `maxImagePreview` | Preview size limits. |
| `botRules` | Custom rules for specific bots (`{'googlebot': 'noindex'}`). |

### The robots.txt file

During startup, the `build/robots.txt` file is generated and served at `/robots.txt`.

```dart
seo: const Seo(
  siteUrl: 'https://ornek.com',
  robotsAllow: ['/'],
  robotsDisallow: ['/admin', '/private'],
),
```

When `isDebugMode: true` is enabled, Tutisella! automatically blocks all crawling (`Disallow: /`) and adds `noindex` to all pages to prevent development sites from entering search engines. The same applies to not-found (`/404`) pages.

## 6. Sitemap (sitemap.xml)

Tutisella! scans pages with static paths to generate the `build/sitemap.xml` file. For a page to be included in the sitemap, the following three conditions must be met.

1. A valid `siteUrl` must be defined in the global `Seo`.
2. The page's `Seo` configuration must have `includeInSitemap: true`.
3. The page must not have `noIndex: true`, and its path must not be dynamic (such as `/docs/:id`).

```dart
Page(
  path: '/pricing',
  seo: Seo(
    title: 'Pricing',
    includeInSitemap: true,
    lastModified: DateTime.utc(2026, 12, 18),
  ),
  builder: (_) => [
    .h1('Pricing'),
  ],
)
```

> When `isDebugMode: true` or when `siteUrl` is not defined, a request to `/sitemap.xml` returns `404`.

## 7. Web app manifest (manifest.json)

During startup, Tutisella! generates the `build/manifest.json` file and adds the `<link rel="manifest" href="/manifest.json">` tag to pages by default.

Core fields (`name`, `short_name`, `description`, `lang`, `theme_color`, `icons`) are automatically taken from the `Seo` settings. You can pass fields you want to add or override using the `manifestData` map in `Tutisella().init()`.

```dart
Tutisella().init(
  pages,
  seo: const Seo(
    siteName: 'My Library',
    language: 'tr',
    themeColor: '#171717',
    favicon: '/assets/icon.png',
    faviconSizes: '512x512',
    faviconType: 'image/png',
  ),
  manifestData: {
    'short_name': 'Library',
    'display': 'standalone',
    'background_color': '#0A0A0A',
    'start_url': '/',
  },
);
```

Values you provide in `manifestData` override the automatically generated fields.

## 8. Common mistakes

**I get a 404 when visiting `/sitemap.xml`.**
There can be two reasons: either `isDebugMode: true` is enabled, or `siteUrl` is not defined in the global `Seo`. Check both.

**My page does not appear in `sitemap.xml`.**
Make sure `includeInSitemap: true` is set in the page's `seo` field. Also, dynamic routes such as `/docs/:id` are not added automatically.

**`robots.txt` constantly says `Disallow: /`.**
You are in development mode (`isDebugMode: true`). Set `isDebugMode: false` when deploying to production.

**The image does not appear in social media shares.**
For the `ogImage` URL to resolve as `https://...`, `siteUrl` must be defined in the global `Seo`.

## Summary

| Need | Use |
|---|---|
| Site-wide meta settings | `Tutisella().init(pages, seo: Seo(...))` |
| Page-specific title and description | `Page(seo: Seo(...))` |
| Social media share cards | `ogImage`, `ogTitle`, `twitterCard` |
| Hiding from search engines | `noIndex: true`, `noFollow: true` |
| `robots.txt` rules | `robotsAllow`, `robotsDisallow` |
| `sitemap.xml` entry | `siteUrl` + `includeInSitemap: true` |
| Customizing `manifest.json` | `Tutisella().init(..., manifestData: {...})` |