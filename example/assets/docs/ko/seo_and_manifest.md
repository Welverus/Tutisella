# SEO와 Manifest

웹사이트가 검색 엔진에 올바른 제목으로 표시되고, 소셜 미디어에 공유될 때 이미지와 요약이 나타나며, 기기에 앱처럼 추가될 수 있으려면 메타 정보와 구성 파일이 필요합니다.

Tutisella!는 이 모든 것을 `Seo` 클래스와 `manifestData`를 통해 자동으로 생성하고 제공합니다.

| 출력 | 관리 위치 | 용도 |
|---|---|---|
| HTML 메타 태그 | `Seo` | 제목, 설명, 검색 엔진 규칙, 소셜 미디어 카드. |
| `manifest.json` | `Seo` 및 `manifestData` | 브라우저와 모바일 기기를 위한 앱 정보. |
| `robots.txt` | `Seo` | 검색 엔진 크롤러가 접근할 수 있는 주소. |
| `sitemap.xml` | `Seo` 및 `Page` | 검색 엔진에 알릴 페이지 목록. |

## 1. 전역 및 페이지별 SEO

애플리케이션의 공통 정보는 `Tutisella().init()` 안에, 페이지별 정보는 각 `Page` 안에 정의합니다.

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

페이지에 정의한 `Seo`는 전역 설정을 덮어쓰며 병합됩니다.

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

> 전역 `Seo`에 `siteUrl`을 정의하는 것은 매우 중요합니다. 절대 주소(`canonical`, `og:image`, `sitemap.xml`)는 이 필드를 기준으로 해석됩니다.

### 병합 동작

페이지에서 `title`이나 `description`만 변경하면 Tutisella!는 전역 설정에서 온 이전 `ogTitle` 또는 `ogDescription` 값을 초기화합니다. 따라서 소셜 미디어 카드에 이전 페이지 제목이 남지 않습니다. 페이지에 별도의 `ogTitle`을 지정하고 싶다면 직접 정의할 수 있습니다.

## 2. 기본 메타 태그와 아이콘

| 매개변수 | 설명 |
|---|---|
| `siteUrl` | 사이트의 기본 주소 (`https://ornek.com`). |
| `siteName` | 사이트의 전체 이름. |
| `title` | 브라우저 탭 및 검색 결과 제목. |
| `description` | 페이지 설명. |
| `language` | HTML `lang` 속성 (`tr`, `en` 등). |
| `locale` | Open Graph 언어 및 지역 코드 (`tr_TR`). |
| `keywords` | 키워드 목록. |
| `canonical` | 페이지의 대표 주소. 지정하지 않으면 `siteUrl`과 페이지 경로로 생성됩니다. |
| `author`, `publisher`, `copyright` | 작성자, 발행자, 저작권 정보. |
| `applicationName`, `themeColor` | 애플리케이션 이름 및 테마 색상. |
| `favicon`, `faviconType`, `faviconSizes` | 기본 사이트 아이콘. |
| `favicons` | 크기별 다중 아이콘 (`{'32x32': '/assets/icon-32.png'}`). |
| `appleTouchIcon`, `maskIcon`, `maskIconColor` | Apple 및 Safari 아이콘 설정. |
| `alternateLanguages` | 다른 언어 버전 페이지 (`{'en': '/en/about'}`). |
| `meta` | 추가 사용자 지정 메타 태그 (`Map<String, String>`). |

## 3. 소셜 미디어 카드 (Open Graph 및 Twitter)

링크가 공유될 때 표시될 제목, 설명, 이미지를 지정할 수 있습니다.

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

`ogTitle`을 지정하지 않으면 `title`이, `ogDescription`을 지정하지 않으면 `description`이 사용됩니다. `twitterImage`를 지정하지 않으면 `ogImage`가 사용됩니다.

사용자 지정 키를 추가하기 위한 `openGraph`와 `twitter` 맵도 제공됩니다.

## 4. 검색 엔진 인증 및 JSON-LD

### 사이트 소유권 인증

검색 엔진의 소유권 인증 코드를 직접 전달할 수 있습니다.

| 매개변수 | 생성되는 태그 |
|---|---|
| `googleVerification` | `google-site-verification` |
| `bingVerification` | `msvalidate.01` |
| `yandexVerification` | `yandex-verification` |
| `facebookVerification` | `facebook-domain-verification` |
| `pinterestVerification` | `p:domain_verify` |

### 구조화된 데이터 (jsonLd)

검색 엔진에 기사, 제품, 조직과 같은 구조화된 데이터를 제공하려면 `jsonLd` 목록을 사용합니다.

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

Tutisella!는 이 맵을 안전하게 `<script type="application/ld+json">` 태그로 변환합니다.

## 5. 크롤링 규칙과 robots.txt

### 페이지 수준 규칙

페이지가 검색 엔진에 색인되거나 링크가 추적되는 방식을 제어할 수 있습니다.

| 매개변수 | 설명 |
|---|---|
| `noIndex` | `true`이면 페이지가 검색 결과에 표시되지 않습니다. |
| `noFollow` | `true`이면 페이지 내 링크를 추적하지 않습니다. |
| `noArchive` | 캐시 저장을 방지합니다. |
| `noSnippet` | 검색 결과에 텍스트 요약이 표시되지 않도록 합니다. |
| `noTranslate` | 번역 제안을 방지합니다. |
| `noImageIndex` | 페이지의 이미지가 색인되지 않도록 합니다. |
| `maxSnippet`, `maxVideoPreview`, `maxImagePreview` | 미리보기 크기 제한. |
| `botRules` | 특정 봇에 대한 개별 규칙 (`{'googlebot': 'noindex'}`). |

### robots.txt 파일

시작 시 `build/robots.txt` 파일이 생성되며 `/robots.txt` 주소로 제공됩니다.

```dart
seo: const Seo(
  siteUrl: 'https://ornek.com',
  robotsAllow: ['/'],
  robotsDisallow: ['/admin', '/private'],
),
```

`isDebugMode: true`가 켜져 있을 때 Tutisella!는 개발 사이트가 검색 엔진에 노출되지 않도록 자동으로 모든 크롤링을 차단하고(`Disallow: /`) 모든 페이지에 `noindex`를 추가합니다. 찾을 수 없는(`/404`) 페이지에도 동일하게 적용됩니다.

## 6. 사이트맵 (sitemap.xml)

Tutisella!는 고정 경로가 정의된 페이지를 스캔하여 `build/sitemap.xml` 파일을 생성합니다. 페이지가 사이트맵에 포함되려면 다음 세 조건을 충족해야 합니다.

1. 전역 `Seo`에 유효한 `siteUrl`이 정의되어 있어야 합니다.
2. 페이지의 `Seo` 설정에 `includeInSitemap: true`가 있어야 합니다.
3. 페이지에 `noIndex: true`가 없어야 하며 페이지 경로가 동적(`/docs/:id` 등)이지 않아야 합니다.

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

> `isDebugMode: true`이거나 `siteUrl`이 정의되지 않은 경우 `/sitemap.xml` 요청은 `404`를 반환합니다.

## 7. 웹 앱 매니페스트 (manifest.json)

Tutisella!는 시작 시 `build/manifest.json` 파일을 생성하고 기본적으로 `<link rel="manifest" href="/manifest.json">` 태그를 페이지에 추가합니다.

기본 필드(`name`, `short_name`, `description`, `lang`, `theme_color`, `icons`)는 `Seo` 설정에서 자동으로 가져옵니다. 추가하거나 변경하고 싶은 필드는 `Tutisella().init()`의 `manifestData` 맵으로 전달할 수 있습니다.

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

`manifestData`에 지정한 값은 자동 생성된 필드를 덮어씁니다.

## 8. 자주 하는 실수

**`/sitemap.xml` 주소로 들어가면 404가 발생합니다.**
두 가지 원인 중 하나일 수 있습니다. `isDebugMode: true`가 켜져 있거나 전역 `Seo`에 `siteUrl`이 정의되지 않았습니다. 두 가지 모두 확인하세요.

**내 페이지가 `sitemap.xml`에 나타나지 않습니다.**
페이지의 `seo` 필드에 `includeInSitemap: true`를 지정했는지 확인하세요. 또한 `/docs/:id` 같은 동적 라우트는 자동으로 추가되지 않습니다.

**`robots.txt`에 계속 `Disallow: /`가 적혀 있습니다.**
개발 모드(`isDebugMode: true`) 상태입니다. 배포할 때는 `isDebugMode: false`로 설정하세요.

**소셜 미디어 공유 시 이미지가 나오지 않습니다.**
`ogImage` 주소가 `https://...` 형식으로 열리려면 전역 `Seo`에 `siteUrl`이 정의되어 있어야 합니다.

## 요약

| 필요한 작업 | 사용 방법 |
|---|---|
| 사이트 전역 메타 설정 | `Tutisella().init(pages, seo: Seo(...))` |
| 페이지별 제목과 설명 | `Page(seo: Seo(...))` |
| 소셜 미디어 공유 카드 | `ogImage`, `ogTitle`, `twitterCard` |
| 검색 엔진에서 숨기기 | `noIndex: true`, `noFollow: true` |
| `robots.txt` 규칙 | `robotsAllow`, `robotsDisallow` |
| `sitemap.xml` 등록 | `siteUrl` + `includeInSitemap: true` |
| `manifest.json` 사용자 지정 | `Tutisella().init(..., manifestData: {...})` |