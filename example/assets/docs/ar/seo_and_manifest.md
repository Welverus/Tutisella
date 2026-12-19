# SEO وManifest

لكي يظهر الموقع الإلكتروني بالعنوان الصحيح في محركات البحث، ويعرض صورة وملخصاً عند مشاركته على وسائل التواصل الاجتماعي، وكذلك ليتمكن المستخدمون من إضافته إلى الأجهزة كتطبيق، يلزم توفير بيانات وصفية وملفات تهيئة.

تُنشئ Tutisella! كل ذلك وتقدمه تلقائياً عبر فئة `Seo` و`manifestData`.

| المخرج | من أين يُدار؟ | ما فائدته؟ |
|---|---|---|
| وسوم meta في HTML | `Seo` | العنوان، الوصف، قواعد محركات البحث، بطاقات التواصل الاجتماعي. |
| `manifest.json` | `Seo` و`manifestData` | معلومات التطبيق للمتصفح والأجهزة المحمولة. |
| `robots.txt` | `Seo` | العناوين التي يُسمح لزواحف محركات البحث بدخولها. |
| `sitemap.xml` | `Seo` و`Page` | قائمة الصفحات التي تُبلّغ بها محركات البحث. |

## 1. SEO العام والخاص بالصفحة

تُعرّف المعلومات المشتركة للتطبيق داخل `Tutisella().init()`، بينما تُعرّف المعلومات الخاصة بكل صفحة داخل كل `Page`.

```dart
void main(List<String> arguments) {
  Tutisella().init(
    pages,
    seo: const Seo(
      siteUrl: 'https://ornek.com',
      siteName: 'موقعي',
      language: 'tr',
      locale: 'tr_TR',
      author: 'الفريق',
      themeColor: '#171717',
      favicon: '/assets/favicon.png',
      faviconType: 'image/png',
    ),
  );
}
```

يُكتب `Seo` الذي تعرّفه في الصفحة فوق الإعدادات العامة (يُدمج معها).

```dart
Page(
  path: '/about',
  seo: const Seo(
    title: 'من نحن',
    description: 'معلومات عن فريقنا ومشاريعنا.',
    keywords: ['Tutisella', 'Dart', 'Web'],
    includeInSitemap: true,
  ),
  builder: (_) => [
    .h1('من نحن'),
  ],
)
```

> من المهم جداً تعريف `siteUrl` داخل `Seo` العام. تُحلّ العناوين المطلقة (`canonical`، `og:image`، `sitemap.xml`) بناءً على هذا الحقل.

### سلوك الدمج

إذا غيّرت في صفحةٍ ما `title` أو `description` فقط، فإن Tutisella! تُصفّر قيمتي `ogTitle` أو `ogDescription` القديمتين القادمتين من الإعدادات العامة. بذلك لا تبقى بطاقة التواصل الاجتماعي بعنوان الصفحة القديمة. وإذا أردت إعطاء `ogTitle` آخر خاصاً بالصفحة، يمكنك تعريفه مباشرةً.

## 2. وسوم meta الأساسية والأيقونات

| المعامل | الوصف |
|---|---|
| `siteUrl` | العنوان الرئيسي للموقع (`https://ornek.com`). |
| `siteName` | الاسم العام للموقع. |
| `title` | عنوان علامة تبويب المتصفح ونتائج البحث. |
| `description` | وصف الصفحة. |
| `language` | سمة `lang` في HTML (`tr`، `en` إلخ). |
| `locale` | رمز اللغة والمنطقة لـ Open Graph (`tr_TR`). |
| `keywords` | قائمة الكلمات المفتاحية. |
| `canonical` | العنوان الأساسي للصفحة. إذا لم يُعطَ، يُولّد من `siteUrl` ومسار الصفحة. |
| `author`, `publisher`, `copyright` | معلومات المؤلف والناشر وحقوق النشر. |
| `applicationName`, `themeColor` | اسم التطبيق ولون السمة. |
| `favicon`, `faviconType`, `faviconSizes` | أيقونة الموقع الرئيسية. |
| `favicons` | أيقونات متعددة حسب الحجم (`{'32x32': '/assets/icon-32.png'}`). |
| `appleTouchIcon`, `maskIcon`, `maskIconColor` | إعدادات أيقونات Apple وSafari. |
| `alternateLanguages` | الصفحات بلغات مختلفة (`{'en': '/en/about'}`). |
| `meta` | وسوم meta مخصصة إضافية (`Map<String, String>`). |

## 3. بطاقات التواصل الاجتماعي (Open Graph وTwitter)

يمكنك تحديد العنوان والوصف والصورة التي ستظهر عند مشاركة رابط.

```dart
Page(
  path: '/blog/merhaba',
  seo: const Seo(
    title: 'مرحباً Tutisella!',
    description: 'تطوير الويب من البداية إلى النهاية باستخدام Dart.',
    ogType: 'article',
    ogImage: '/assets/kapak.png',
    ogImageAlt: 'صورة الغلاف',
    ogImageWidth: 1200,
    ogImageHeight: 630,
    twitterCard: 'summary_large_image',
    twitterSite: '@welverus',
  ),
  builder: (_) => [
    .h1('مرحباً Tutisella!'),
  ],
)
```

إذا لم يُعطَ `ogTitle` يُستخدم `title`، وإذا لم يُعطَ `ogDescription` يُستخدم `description`. وإذا لم تُعطَ `twitterImage` تُستخدم `ogImage`.

تتوفر أيضاً خرائط `openGraph` و`twitter` لإضافة مفاتيح مخصصة.

## 4. التحقق من محركات البحث وJSON-LD

### التحقق من الموقع

يمكنك تمرير رموز التحقق من الملكية لمحركات البحث مباشرةً.

| المعامل | الوسم الذي ينشئه |
|---|---|
| `googleVerification` | `google-site-verification` |
| `bingVerification` | `msvalidate.01` |
| `yandexVerification` | `yandex-verification` |
| `facebookVerification` | `facebook-domain-verification` |
| `pinterestVerification` | `p:domain_verify` |

### البيانات المهيكلة (jsonLd)

تُستخدم قائمة `jsonLd` لتقديم بيانات مهيكلة مثل المقالات أو المنتجات أو المؤسسات لمحركات البحث.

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
    .h1('الصفحة الرئيسية'),
  ],
)
```

تحوّل Tutisella! هذه الخريطة بأمان إلى وسم `<script type="application/ld+json">`.

## 5. قواعد الزحف وrobots.txt

### قواعد على مستوى الصفحة

يمكنك التحكم في فهرسة الصفحة في محركات البحث أو تتبع الروابط.

| المعامل | الوصف |
|---|---|
| `noIndex` | إذا كان `true` لا تظهر الصفحة في نتائج البحث. |
| `noFollow` | إذا كان `true` لا يتم تتبع الروابط الموجودة في الصفحة. |
| `noArchive` | يمنع التخزين المؤقت للصفحة. |
| `noSnippet` | يمنع ظهور مقتطف نصي في نتائج البحث. |
| `noTranslate` | يمنع اقتراح الترجمة. |
| `noImageIndex` | يمنع فهرسة الصور الموجودة في الصفحة. |
| `maxSnippet`, `maxVideoPreview`, `maxImagePreview` | حدود حجم المعاينة. |
| `botRules` | قواعد مخصصة لبوتات محددة (`{'googlebot': 'noindex'}`). |

### ملف robots.txt

أثناء التشغيل يتم إنشاء ملف `build/robots.txt` وتقديمه عبر المسار `/robots.txt`.

```dart
seo: const Seo(
  siteUrl: 'https://ornek.com',
  robotsAllow: ['/'],
  robotsDisallow: ['/admin', '/private'],
),
```

عندما يكون `isDebugMode: true` مفعّلاً، تغلق Tutisella! تلقائياً الزحف بالكامل (`Disallow: /`) وتضيف `noindex` لجميع الصفحات لمنع دخول مواقع التطوير إلى محركات البحث. وينطبق الأمر نفسه على الصفحات غير الموجودة (`/404`).

## 6. خريطة الموقع (sitemap.xml)

تفحص Tutisella! الصفحات المعرّفة بمسار ثابت وتنشئ ملف `build/sitemap.xml`. ولكي تدخل صفحة في الخريطة يجب تحقق الشروط الثلاثة التالية.

1. يجب تعريف `siteUrl` صالح داخل `Seo` العام.
2. يجب أن يكون `includeInSitemap: true` في إعداد `Seo` الخاص بالصفحة.
3. يجب ألا تحتوي الصفحة على `noIndex: true` وألا يكون مسار الصفحة ديناميكياً (مثل `/docs/:id`).

```dart
Page(
  path: '/pricing',
  seo: Seo(
    title: 'الأسعار',
    includeInSitemap: true,
    lastModified: DateTime.utc(2026, 12, 18),
  ),
  builder: (_) => [
    .h1('الأسعار'),
  ],
)
```

> عندما يكون `isDebugMode: true` أو إذا لم يُعرّف `siteUrl`، يُرجع طلب `/sitemap.xml` استجابة `404`.

## 7. بيان تطبيق الويب (manifest.json)

تنشئ Tutisella! أثناء التشغيل ملف `build/manifest.json` وتضيف افتراضياً وسم `<link rel="manifest" href="/manifest.json">` إلى الصفحات.

تُؤخذ الحقول الأساسية (`name`، `short_name`، `description`، `lang`، `theme_color`، `icons`) تلقائياً من إعدادات `Seo`. ويمكنك تمرير الحقول التي تريد إضافتها أو تعديلها عبر خريطة `manifestData` داخل `Tutisella().init()`.

```dart
Tutisella().init(
  pages,
  seo: const Seo(
    siteName: 'مكتبتي',
    language: 'tr',
    themeColor: '#171717',
    favicon: '/assets/icon.png',
    faviconSizes: '512x512',
    faviconType: 'image/png',
  ),
  manifestData: {
    'short_name': 'المكتبة',
    'display': 'standalone',
    'background_color': '#0A0A0A',
    'start_url': '/',
  },
);
```

تُكتب القيم التي تمررها داخل `manifestData` فوق الحقول المُنشأة تلقائياً.

## 8. الأخطاء الشائعة

**أحصل على 404 عند الدخول إلى `/sitemap.xml`.**
قد يكون هناك سببان: إما أن `isDebugMode: true` مفعّل، أو لم يتم تعريف `siteUrl` داخل `Seo` العام. تحقق من كليهما.

**صفحتي لا تظهر داخل `sitemap.xml`.**
تأكد من تمرير `includeInSitemap: true` في حقل `seo` الخاص بالصفحة. كما أن المسارات الديناميكية مثل `/docs/:id` لا تُضاف تلقائياً.

**يُكتب دائماً `Disallow: /` داخل `robots.txt`.**
أنت في وضع التطوير (`isDebugMode: true`). اجعل `isDebugMode: false` عند النشر.

**لا تظهر الصورة عند المشاركة على وسائل التواصل الاجتماعي.**
يجب أن يكون `siteUrl` معرّفاً داخل `Seo` العام حتى يمكن فتح عنوان `ogImage` بصيغة `https://...`.

## الملخص

| الحاجة | استخدم |
|---|---|
| إعدادات meta على مستوى الموقع | `Tutisella().init(pages, seo: Seo(...))` |
| عنوان ووصف خاصان بالصفحة | `Page(seo: Seo(...))` |
| بطاقات المشاركة على التواصل الاجتماعي | `ogImage`, `ogTitle`, `twitterCard` |
| الإخفاء عن محركات البحث | `noIndex: true`, `noFollow: true` |
| قواعد `robots.txt` | `robotsAllow`, `robotsDisallow` |
| التسجيل في `sitemap.xml` | `siteUrl` + `includeInSitemap: true` |
| تخصيص `manifest.json` | `Tutisella().init(..., manifestData: {...})` |
