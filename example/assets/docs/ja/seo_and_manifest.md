# SEO と Manifest

Web サイトが検索エンジンに正しいタイトルで表示され、SNS で共有されたときに画像や概要が表示され、さらに端末へアプリのように追加できるようにするには、メタ情報と設定ファイルが必要です。

Tutisella! はこれらすべてを `Seo` クラスと `manifestData` を通じて自動生成し、配信します。

| 出力 | 管理元 | 用途 |
|---|---|---|
| HTML メタタグ | `Seo` | タイトル、説明、検索エンジンルール、SNS カード。 |
| `manifest.json` | `Seo` と `manifestData` | ブラウザおよびモバイル端末向けのアプリ情報。 |
| `robots.txt` | `Seo` | 検索エンジンクローラーがアクセスできる URL の指定。 |
| `sitemap.xml` | `Seo` と `Page` | 検索エンジンに通知するページの一覧。 |

## 1. グローバル SEO とページ単位の SEO

アプリケーション共通の情報は `Tutisella().init()` 内で定義し、ページ固有の情報は各 `Page` 内で定義します。

```dart
void main(List<String> arguments) {
  Tutisella().init(
    pages,
    seo: const Seo(
      siteUrl: 'https://ornek.com',
      siteName: 'Sitem',
      language: 'tr',
      locale: 'tr_TR',
      author: 'Ekip',
      themeColor: '#171717',
      favicon: '/assets/favicon.png',
      faviconType: 'image/png',
    ),
  );
}
```

ページで定義した `Seo` は、グローバル設定に上書き（マージ）されます。

```dart
Page(
  path: '/about',
  seo: const Seo(
    title: 'Hakkımızda',
    description: 'Ekibimiz ve projelerimiz hakkında bilgiler.',
    keywords: ['Tutisella', 'Dart', 'Web'],
    includeInSitemap: true,
  ),
  builder: (_) => [
    .h1('Hakkımızda'),
  ],
)
```

> グローバル `Seo` 内に `siteUrl` を定義することは非常に重要です。絶対 URL（`canonical`、`og:image`、`sitemap.xml`）はこのフィールドをもとに解決されます。

### マージの挙動

あるページで `title` または `description` のみを変更した場合、Tutisella! はグローバル設定から引き継がれた古い `ogTitle` や `ogDescription` の値をリセットします。これにより、SNS カードが古いページタイトルのまま残るのを防ぎます。ページ専用の別の `ogTitle` を指定したい場合は、直接定義できます。

## 2. 基本メタタグとアイコン

| パラメータ | 説明 |
|---|---|
| `siteUrl` | サイトのベース URL（`https://ornek.com`）。 |
| `siteName` | サイト全体の名称。 |
| `title` | ブラウザタブおよび検索結果のタイトル。 |
| `description` | ページの説明。 |
| `language` | HTML の `lang` 属性（`tr`、`en` など）。 |
| `locale` | Open Graph の言語および地域コード（`tr_TR`）。 |
| `keywords` | キーワードのリスト。 |
| `canonical` | ページの正規 URL。指定しない場合は `siteUrl` とページパスから生成されます。 |
| `author`、`publisher`、`copyright` | 著者、発行者、著作権情報。 |
| `applicationName`、`themeColor` | アプリケーション名とテーマカラー。 |
| `favicon`、`faviconType`、`faviconSizes` | メインサイトアイコン。 |
| `favicons` | サイズ別の複数アイコン（`{'32x32': '/assets/icon-32.png'}`）。 |
| `appleTouchIcon`、`maskIcon`、`maskIconColor` | Apple および Safari 用アイコン設定。 |
| `alternateLanguages` | 他言語ページ（`{'en': '/en/about'}`）。 |
| `meta` | 追加のカスタムメタタグ（`Map<String, String>`）。 |

## 3. SNS カード（Open Graph と Twitter）

リンクが共有されたときに表示されるタイトル、説明、画像を指定できます。

```dart
Page(
  path: '/blog/merhaba',
  seo: const Seo(
    title: 'Merhaba Tutisella!',
    description: 'Dart ile baştan sona web geliştirme.',
    ogType: 'article',
    ogImage: '/assets/kapak.png',
    ogImageAlt: 'Kapak görseli',
    ogImageWidth: 1200,
    ogImageHeight: 630,
    twitterCard: 'summary_large_image',
    twitterSite: '@welverus',
  ),
  builder: (_) => [
    .h1('Merhaba Tutisella!'),
  ],
)
```

`ogTitle` が指定されていない場合は `title`、`ogDescription` が指定されていない場合は `description` が使用されます。`twitterImage` が指定されていない場合は `ogImage` が使用されます。

カスタムキーを追加するための `openGraph` および `twitter` マップも用意されています。

## 4. 検索エンジン認証と JSON-LD

### サイト所有権の確認

検索エンジンの所有権確認コードを直接指定できます。

| パラメータ | 生成されるタグ |
|---|---|
| `googleVerification` | `google-site-verification` |
| `bingVerification` | `msvalidate.01` |
| `yandexVerification` | `yandex-verification` |
| `facebookVerification` | `facebook-domain-verification` |
| `pinterestVerification` | `p:domain_verify` |

### 構造化データ（jsonLd）

検索エンジンに記事、製品、組織などの構造化データを提供するには、`jsonLd` リストを使用します。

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
    .h1('Ana Sayfa'),
  ],
)
```

Tutisella! はこのマップを安全に `<script type="application/ld+json">` タグへ変換します。

## 5. クロールルールと robots.txt

### ページ単位のルール

ページを検索エンジンにインデックスさせるか、リンクをたどらせるかを制御できます。

| パラメータ | 説明 |
|---|---|
| `noIndex` | `true` の場合、検索結果にページを表示しません。 |
| `noFollow` | `true` の場合、ページ内のリンクをたどりません。 |
| `noArchive` | キャッシュ保存を禁止します。 |
| `noSnippet` | 検索結果でのテキストスニペット表示を禁止します。 |
| `noTranslate` | 翻訳の提案を禁止します。 |
| `noImageIndex` | ページ内の画像のインデックス登録を禁止します。 |
| `maxSnippet`、`maxVideoPreview`、`maxImagePreview` | プレビューサイズの制限。 |
| `botRules` | 特定のボット向けの個別ルール（`{'googlebot': 'noindex'}`）。 |

### robots.txt ファイル

起動時に `build/robots.txt` ファイルが生成され、`/robots.txt` から配信されます。

```dart
seo: const Seo(
  siteUrl: 'https://ornek.com',
  robotsAllow: ['/'],
  robotsDisallow: ['/admin', '/private'],
),
```

`isDebugMode: true` が有効な間、Tutisella! は開発サイトが検索エンジンに登録されるのを防ぐため、自動的にすべてのクロールを拒否（`Disallow: /`）し、すべてのページに `noindex` を付与します。見つからないページ（`/404`）についても同様です。

## 6. サイトマップ（sitemap.xml）

Tutisella! は固定パスが定義されたページをスキャンして `build/sitemap.xml` ファイルを生成します。ページがサイトマップに含まれるには、次の 3 つの条件を満たす必要があります。

1. グローバル `Seo` 内に有効な `siteUrl` が定義されていること。
2. ページの `Seo` 設定に `includeInSitemap: true` が指定されていること。
3. ページに `noIndex: true` が設定されておらず、ページパスが動的（`/docs/:id` など）でないこと。

```dart
Page(
  path: '/pricing',
  seo: Seo(
    title: 'Fiyatlandırma',
    includeInSitemap: true,
    lastModified: DateTime.utc(2026, 12, 18),
  ),
  builder: (_) => [
    .h1('Fiyatlandırma'),
  ],
)
```

> `isDebugMode: true` の場合、または `siteUrl` が未定義の場合、`/sitemap.xml` へのリクエストは `404` を返します。

## 7. Web アプリマニフェスト（manifest.json）

Tutisella! は起動時に `build/manifest.json` ファイルを生成し、デフォルトで `<link rel="manifest" href="/manifest.json">` タグをページに追加します。

基本フィールド（`name`、`short_name`、`description`、`lang`、`theme_color`、`icons`）は `Seo` 設定から自動的に取得されます。追加または変更したいフィールドは、`Tutisella().init()` 内の `manifestData` マップで指定できます。

```dart
Tutisella().init(
  pages,
  seo: const Seo(
    siteName: 'Kitaplığım',
    language: 'tr',
    themeColor: '#171717',
    favicon: '/assets/icon.png',
    faviconSizes: '512x512',
    faviconType: 'image/png',
  ),
  manifestData: {
    'short_name': 'Kitaplık',
    'display': 'standalone',
    'background_color': '#0A0A0A',
    'start_url': '/',
  },
);
```

`manifestData` 内で指定した値は、自動生成されるフィールドを上書きします。

## 8. よくあるエラー

**`/sitemap.xml` にアクセスすると 404 になります。**
2 つの原因が考えられます。`isDebugMode: true` が有効になっているか、グローバル `Seo` 内に `siteUrl` が定義されていません。両方を確認してください。

**自分のページが `sitemap.xml` に表示されません。**
ページの `seo` フィールドで `includeInSitemap: true` を指定しているか確認してください。また、`/docs/:id` のような動的ルートは自動追加されません。

**`robots.txt` に常に `Disallow: /` と書かれています。**
開発モード（`isDebugMode: true`）になっています。公開時は `isDebugMode: false` にしてください。

**SNS で共有したときに画像が表示されません。**
`ogImage` の URL を `https://...` 形式で解決できるように、グローバル `Seo` 内に `siteUrl` が定義されている必要があります。

## まとめ

| 目的 | 使用する設定 |
|---|---|
| サイト全体のメタ設定 | `Tutisella().init(pages, seo: Seo(...))` |
| ページ固有のタイトルと説明 | `Page(seo: Seo(...))` |
| SNS 共有カード | `ogImage`、`ogTitle`、`twitterCard` |
| 検索エンジンから隠す | `noIndex: true`、`noFollow: true` |
| `robots.txt` ルール | `robotsAllow`、`robotsDisallow` |
| `sitemap.xml` 登録 | `siteUrl` + `includeInSitemap: true` |
| `manifest.json` のカスタマイズ | `Tutisella().init(..., manifestData: {...})` |
