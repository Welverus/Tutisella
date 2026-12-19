# SEO və Manifest

Bir veb saytın axtarış sistemlərində düzgün başlıqla görünməsi, sosial mediada paylaşılarkən şəkil və xülasə çıxarması, həmçinin cihazlara tətbiq kimi əlavə oluna bilməsi üçün meta məlumatları və konfiqurasiya faylları lazımdır.

Tutisella! bütün bunları `Seo` sinfi və `manifestData` üzərindən avtomatik olaraq yaradır və təqdim edir.

| Çıxış | Haradan idarə olunur? | Nə işə yarayır? |
|---|---|---|
| HTML meta teqləri | `Seo` | Başlıq, təsvir, axtarış sistemi qaydaları, sosial media kartları. |
| `manifest.json` | `Seo` və `manifestData` | Brauzer və mobil cihazlar üçün tətbiq məlumatları. |
| `robots.txt` | `Seo` | Axtarış sistemi skanerlərinin hansı ünvanlara girə biləcəyi. |
| `sitemap.xml` | `Seo` və `Page` | Axtarış sistemlərinə bildiriləcək səhifələrin siyahısı. |

## 1. Ümumi və səhifə əsaslı SEO

Tətbiqin ortaq məlumatlarını `Tutisella().init()` daxilində, səhifəyə məxsus məlumatları isə hər `Page` daxilində təyin edirsən.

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

Səhifədə təyin etdiyin `Seo`, ümumi tənzimləmələrin üzərinə yazılır (birləşdirilir).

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

> Ümumi `Seo` daxilində `siteUrl` təyin etmək çox vacibdir. Mütləq ünvanlar (`canonical`, `og:image`, `sitemap.xml`) bu sahə üzərindən həll edilir.

### Birləşdirmə davranışı

Bir səhifədə yalnız `title` və ya `description` dəyişdirsən, Tutisella! ümumi tənzimləmədən gələn köhnə `ogTitle` və ya `ogDescription` dəyərlərini sıfırlayır. Beləliklə, sosial media kartı köhnə səhifə başlığı ilə qalmır. Səhifəyə məxsus başqa bir `ogTitle` vermək istəsən birbaşa təyin edə bilərsən.

## 2. Əsas meta teqləri və ikonalar

| Parametr | İzah |
|---|---|
| `siteUrl` | Saytın əsas ünvanı (`https://ornek.com`). |
| `siteName` | Saytın ümumi adı. |
| `title` | Brauzer vərəqi və axtarış nəticəsi başlığı. |
| `description` | Səhifə təsviri. |
| `language` | HTML `lang` atributu (`tr`, `en` və s.). |
| `locale` | Open Graph dil və bölgə kodu (`tr_TR`). |
| `keywords` | Açar sözlər siyahısı. |
| `canonical` | Səhifənin əsas ünvanı. Verilməzsə `siteUrl` və səhifə yolundan yaradılır. |
| `author`, `publisher`, `copyright` | Müəllif, naşir və müəllif hüquqları məlumatları. |
| `applicationName`, `themeColor` | Tətbiq adı və tema rəngi. |
| `favicon`, `faviconType`, `faviconSizes` | Əsas sayt ikonu. |
| `favicons` | Ölçüyə görə birdən çox ikon (`{'32x32': '/assets/icon-32.png'}`). |
| `appleTouchIcon`, `maskIcon`, `maskIconColor` | Apple və Safari ikon tənzimləmələri. |
| `alternateLanguages` | Fərqli dillərdəki səhifələr (`{'en': '/en/about'}`). |
| `meta` | Əlavə xüsusi meta teqləri (`Map<String, String>`). |

## 3. Sosial media kartları (Open Graph və Twitter)

Bir keçid paylaşıldıqda görünəcək başlığı, təsviri və şəkli təyin edə bilərsən.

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

`ogTitle` verilməzsə `title`, `ogDescription` verilməzsə `description` istifadə olunur. `twitterImage` verilməzsə `ogImage` istifadə olunur.

Xüsusi açarlar əlavə etmək üçün `openGraph` və `twitter` xəritələri də var.

## 4. Axtarış sistemi doğrulaması və JSON-LD

### Sayt doğrulaması

Axtarış sistemlərinin sahibliyi doğrulama kodlarını birbaşa verə bilərsən.

| Parametr | Yaratdığı teq |
|---|---|
| `googleVerification` | `google-site-verification` |
| `bingVerification` | `msvalidate.01` |
| `yandexVerification` | `yandex-verification` |
| `facebookVerification` | `facebook-domain-verification` |
| `pinterestVerification` | `p:domain_verify` |

### Strukturlaşdırılmış verilənlər (jsonLd)

Axtarış sistemlərinə məqalə, məhsul və ya təşkilat kimi strukturlaşdırılmış verilənlər təqdim etmək üçün `jsonLd` siyahısı istifadə olunur.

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

Tutisella! bu xəritəni təhlükəsiz şəkildə `<script type="application/ld+json">` teqinə çevirir.

## 5. Skanlama qaydaları və robots.txt

### Səhifə səviyyəsində qaydalar

Bir səhifənin axtarış sistemlərində indekslənməsini və ya keçidlərin izlənməsini idarə edə bilərsən.

| Parametr | İzah |
|---|---|
| `noIndex` | `true` isə səhifə axtarış nəticələrində göstərilmir. |
| `noFollow` | `true` isə səhifədəki keçidlər izlənmir. |
| `noArchive` | Keşlənməsinin qarşısını alır. |
| `noSnippet` | Axtarış nəticəsində mətn xülasəsi çıxmasının qarşısını alır. |
| `noTranslate` | Tərcümə təklifinin qarşısını alır. |
| `noImageIndex` | Səhifədəki şəkillərin indekslənməsinin qarşısını alır. |
| `maxSnippet`, `maxVideoPreview`, `maxImagePreview` | Ön baxış ölçü limitləri. |
| `botRules` | Müəyyən botlara məxsus qaydalar (`{'googlebot': 'noindex'}`). |

### robots.txt faylı

Başlatma zamanı `build/robots.txt` faylı yaradılır və `/robots.txt` ünvanından təqdim olunur.

```dart
seo: const Seo(
  siteUrl: 'https://ornek.com',
  robotsAllow: ['/'],
  robotsDisallow: ['/admin', '/private'],
),
```

`isDebugMode: true` açıq olduqda Tutisella! tərtibat saytlarının axtarış sistemlərinə düşməsinin qarşısını almaq üçün avtomatik olaraq bütün skanlamanı bağlayır (`Disallow: /`) və bütün səhifələrə `noindex` əlavə edir. Eyni hal tapılmayan (`/404`) səhifələr üçün də keçərlidir.

## 6. Sayt xəritəsi (sitemap.xml)

Tutisella! sabit yol təyin olunmuş səhifələri skanlayaraq `build/sitemap.xml` faylını yaradır. Bir səhifənin xəritəyə düşməsi üçün bu üç şərt ödənilməlidir.

1. Ümumi `Seo` daxilində etibarlı bir `siteUrl` təyin olunmuş olmalıdır.
2. Səhifənin `Seo` tənzimləməsində `includeInSitemap: true` olmalıdır.
3. Səhifədə `noIndex: true` olmamalıdır və səhifə yolu dinamik (`/docs/:id` kimi) olmamalıdır.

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

> `isDebugMode: true` olduqda və ya `siteUrl` təyin olunmamışsa `/sitemap.xml` sorğusu `404` qaytarır.

## 7. Veb tətbiq manifesti (manifest.json)

Tutisella! başlatma zamanı `build/manifest.json` faylını yaradır və susmaya görə `<link rel="manifest" href="/manifest.json">` teqini səhifələrə əlavə edir.

Əsas sahələr (`name`, `short_name`, `description`, `lang`, `theme_color`, `icons`) avtomatik olaraq `Seo` tənzimləmələrindən götürülür. Əlavə etmək və ya dəyişdirmək istədiyin sahələri `Tutisella().init()` daxilindəki `manifestData` xəritəsi ilə verə bilərsən.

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

`manifestData` daxilində verdiyin dəyərlər, avtomatik yaradılan sahələrin üzərinə yazılır.

## 8. Tez-tez edilən səhvlər

**`/sitemap.xml` ünvanına girdikdə 404 alıram.**
İki səbəbi ola bilər: `isDebugMode: true` açıqdır və ya ümumi `Seo` daxilində `siteUrl` təyin olunmayıb. Hər ikisini yoxla.

**Səhifəm `sitemap.xml` daxilində görünmür.**
Səhifənin `seo` sahəsində `includeInSitemap: true` verdiyindən əmin ol. Bundan əlavə `/docs/:id` kimi dinamik marşrutlar avtomatik əlavə olunmur.

**`robots.txt` daxilində daim `Disallow: /` yazılır.**
Tərtibat rejimindəsən (`isDebugMode: true`). Yayımlayarkən `isDebugMode: false` et.

**Sosial media paylaşımında şəkil çıxmır.**
`ogImage` ünvanının `https://...` şəklində açıla bilməsi üçün ümumi `Seo` daxilində `siteUrl` təyin olunmalıdır.

## Xülasə

| Ehtiyac | İstifadə et |
|---|---|
| Sayt üzrə ümumi meta tənzimləmələri | `Tutisella().init(pages, seo: Seo(...))` |
| Səhifəyə məxsus başlıq və təsvir | `Page(seo: Seo(...))` |
| Sosial media paylaşım kartları | `ogImage`, `ogTitle`, `twitterCard` |
| Axtarış sistemindən gizlətmək | `noIndex: true`, `noFollow: true` |
| `robots.txt` qaydaları | `robotsAllow`, `robotsDisallow` |
| `sitemap.xml` qeydi | `siteUrl` + `includeInSitemap: true` |
| `manifest.json` fərdiləşdirmək | `Tutisella().init(..., manifestData: {...})` |
