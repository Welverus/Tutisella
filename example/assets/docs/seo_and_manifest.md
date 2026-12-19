# SEO ve Manifest

Bir web sitesinin arama motorlarında doğru başlıkla görünmesi, sosyal medyada paylaşılırken görsel ve özet çıkarması, ayrıca cihazlara uygulama gibi eklenebilmesi için meta bilgileri ve yapılandırma dosyaları gerekir.

Tutisella!, tüm bunları `Seo` sınıfı ve `manifestData` üzerinden otomatik olarak üretir ve sunar.

| Çıktı | Nereden yönetilir? | Ne işe yarar? |
|---|---|---|
| HTML meta etiketleri | `Seo` | Başlık, açıklama, arama motoru kuralları, sosyal medya kartları. |
| `manifest.json` | `Seo` ve `manifestData` | Tarayıcı ve mobil cihazlar için uygulama bilgileri. |
| `robots.txt` | `Seo` | Arama motoru tarayıcılarının hangi adreslere girebileceği. |
| `sitemap.xml` | `Seo` ve `Page` | Arama motorlarına bildirilecek sayfaların listesi. |

## 1. Genel ve sayfa bazlı SEO

Uygulamanın ortak bilgilerini `Tutisella().init()` içinde, sayfaya özel bilgileri ise her `Page` içinde tanımlarsın.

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

Sayfada tanımladığın `Seo`, genel ayarların üzerine yazılır (birleştirilir).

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

> Genel `Seo` içinde `siteUrl` tanımlamak çok önemlidir. Mutlak adresler (`canonical`, `og:image`, `sitemap.xml`) bu alan üzerinden çözülür.

### Birleştirme davranışı

Bir sayfada yalnızca `title` veya `description` değiştirirsen, Tutisella! genel ayardan gelen eski `ogTitle` veya `ogDescription` değerlerini sıfırlar. Böylece sosyal medya kartı eski sayfa başlığıyla kalmaz. Sayfaya özel başka bir `ogTitle` vermek istersen doğrudan tanımlayabilirsin.

## 2. Temel meta etiketleri ve simgeler

| Parametre | Açıklama |
|---|---|
| `siteUrl` | Sitenin ana adresi (`https://ornek.com`). |
| `siteName` | Sitenin genel adı. |
| `title` | Tarayıcı sekmesi ve arama sonucu başlığı. |
| `description` | Sayfa açıklaması. |
| `language` | HTML `lang` niteliği (`tr`, `en` vb.). |
| `locale` | Open Graph dil ve bölge kodu (`tr_TR`). |
| `keywords` | Anahtar kelimeler listesi. |
| `canonical` | Sayfanın birincil adresi. Verilmezse `siteUrl` ve sayfa yolundan üretilir. |
| `author`, `publisher`, `copyright` | Yazar, yayıncı ve telif bilgileri. |
| `applicationName`, `themeColor` | Uygulama adı ve tema rengi. |
| `favicon`, `faviconType`, `faviconSizes` | Ana site simgesi. |
| `favicons` | Boyuta göre birden çok simge (`{'32x32': '/assets/icon-32.png'}`). |
| `appleTouchIcon`, `maskIcon`, `maskIconColor` | Apple ve Safari simge ayarları. |
| `alternateLanguages` | Farklı dillerdeki sayfalar (`{'en': '/en/about'}`). |
| `meta` | Ek özel meta etiketleri (`Map<String, String>`). |

## 3. Sosyal medya kartları (Open Graph ve Twitter)

Bir bağlantı paylaşıldığında görünecek başlık, açıklama ve görseli belirleyebilirsin.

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

`ogTitle` verilmezse `title`, `ogDescription` verilmezse `description` kullanılır. `twitterImage` verilmezse `ogImage` kullanılır.

Özel anahtarlar eklemek için `openGraph` ve `twitter` haritaları da vardır.

## 4. Arama motoru doğrulama ve JSON-LD

### Site doğrulama

Arama motorlarının sahiplik doğrulama kodlarını doğrudan verebilirsin.

| Parametre | Oluşturduğu etiket |
|---|---|
| `googleVerification` | `google-site-verification` |
| `bingVerification` | `msvalidate.01` |
| `yandexVerification` | `yandex-verification` |
| `facebookVerification` | `facebook-domain-verification` |
| `pinterestVerification` | `p:domain_verify` |

### Yapılandırılmış veri (jsonLd)

Arama motorlarına makale, ürün veya organizasyon gibi yapılandırılmış veriler sunmak için `jsonLd` listesi kullanılır.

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

Tutisella! bu haritayı güvenli biçimde `<script type="application/ld+json">` etiketine dönüştürür.

## 5. Tarama kuralları ve robots.txt

### Sayfa düzeyinde kurallar

Bir sayfanın arama motorlarında dizine eklenmesini veya bağlantıların izlenmesini kontrol edebilirsin.

| Parametre | Açıklama |
|---|---|
| `noIndex` | `true` ise sayfa arama sonuçlarında gösterilmez. |
| `noFollow` | `true` ise sayfadaki bağlantılar izlenmez. |
| `noArchive` | Önbelleğe alınmasını engeller. |
| `noSnippet` | Arama sonucunda metin özeti çıkmasını engeller. |
| `noTranslate` | Çeviri önerisini engeller. |
| `noImageIndex` | Sayfadaki görsellerin dizine eklenmesini engeller. |
| `maxSnippet`, `maxVideoPreview`, `maxImagePreview` | Önizleme boyut sınırları. |
| `botRules` | Belirli botlara özel kurallar (`{'googlebot': 'noindex'}`). |

### robots.txt dosyası

Başlatma sırasında `build/robots.txt` dosyası üretilir ve `/robots.txt` adresinden sunulur.

```dart
seo: const Seo(
  siteUrl: 'https://ornek.com',
  robotsAllow: ['/'],
  robotsDisallow: ['/admin', '/private'],
),
```

`isDebugMode: true` açıkken Tutisella! geliştirme sitelerinin arama motorlarına girmesini önlemek için otomatik olarak tüm taramayı kapatır (`Disallow: /`) ve tüm sayfalara `noindex` ekler. Aynı durum bulunamayan (`/404`) sayfalar için de geçerlidir.

## 6. Site haritası (sitemap.xml)

Tutisella!, sabit yol tanımlı sayfaları tarayarak `build/sitemap.xml` dosyasını üretir. Bir sayfanın haritaya girmesi için şu üç koşulun sağlanması gerekir.

1. Genel `Seo` içinde geçerli bir `siteUrl` tanımlanmış olmalıdır.
2. Sayfanın `Seo` ayarında `includeInSitemap: true` olmalıdır.
3. Sayfada `noIndex: true` olmamalıdır ve sayfa yolu dinamik (`/docs/:id` gibi) olmamalıdır.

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

> `isDebugMode: true` iken veya `siteUrl` tanımlanmamışsa `/sitemap.xml` isteği `404` döndürür.

## 7. Web uygulaması manifesti (manifest.json)

Tutisella!, başlatma sırasında `build/manifest.json` dosyasını üretir ve varsayılan olarak `<link rel="manifest" href="/manifest.json">` etiketini sayfalara ekler.

Temel alanlar (`name`, `short_name`, `description`, `lang`, `theme_color`, `icons`) otomatik olarak `Seo` ayarlarından alınır. Eklemek veya değiştirmek istediğin alanları `Tutisella().init()` içindeki `manifestData` haritasıyla verebilirsin.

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

`manifestData` içinde verdiğin değerler, otomatik üretilen alanların üzerine yazılır.

## 8. Sık yapılan hatalar

**`/sitemap.xml` adresine girince 404 alıyorum.**
İki nedeni olabilir: `isDebugMode: true` açıktır ya da genel `Seo` içinde `siteUrl` tanımlanmamıştır. İkisini de kontrol et.

**Sayfam `sitemap.xml` içinde görünmüyor.**
Sayfanın `seo` alanında `includeInSitemap: true` verdiğinden emin ol. Ayrıca `/docs/:id` gibi dinamik rotalar otomatik eklenmez.

**`robots.txt` içinde sürekli `Disallow: /` yazıyor.**
Geliştirme modundasın (`isDebugMode: true`). Yayına alırken `isDebugMode: false` yap.

**Sosyal medya paylaşımında görsel çıkmıyor.**
`ogImage` adresinin `https://...` biçiminde açılabilmesi için genel `Seo` içinde `siteUrl` tanımlı olmalıdır.

## Özet

| İhtiyaç | Kullan |
|---|---|
| Site geneli meta ayarları | `Tutisella().init(pages, seo: Seo(...))` |
| Sayfaya özel başlık ve açıklama | `Page(seo: Seo(...))` |
| Sosyal medya paylaşım kartları | `ogImage`, `ogTitle`, `twitterCard` |
| Arama motorundan gizlemek | `noIndex: true`, `noFollow: true` |
| `robots.txt` kuralları | `robotsAllow`, `robotsDisallow` |
| `sitemap.xml` kaydı | `siteUrl` + `includeInSitemap: true` |
| `manifest.json` özelleştirmek | `Tutisella().init(..., manifestData: {...})` |