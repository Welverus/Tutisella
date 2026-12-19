# Yayımlama

Tərtibat zamanı səhifələrini sürətlə sınaqdan keçirmək istəyirsən; yayımlayarkən isə sürət, təhlükəsizlik, sıxılma, sıxlıq qorunması və daşınabilənlik ön plana çıxır.

Tutisella!, `Tutisella().init()` parametrləri ilə tərtibat və istehsalat rejimlərini bir-birindən ayırır; kompilyasiyanı, statik ixracı, sıxılmanı, sorğu növbəsini və Docker fayllarını özü hazırlayır.

## 1. Tərtibat və istehsalat rejimi (isDebugMode)

`isDebugMode` susmaya görə `false` dəyərindədir. İki rejim arasındakı əsas fərqlər bunlardır:

| Xüsusiyyət | `isDebugMode: true` | `isDebugMode: false` |
|---|---|---|
| Dinlədiyi ünvan | `127.0.0.1:8884` | `0.0.0.0:8884` |
| Müştəri kompilyasiyası | Dəyişiklikləri izləyir, canlı yeniləyir | Tam optimallaşdırılmış JS (`build/main.js`) yaradır |
| `robots.txt` | Bütün skanlamaları bağlayır (`Disallow: /`) | `Seo` qaydalarına görə yaradılır |
| `/sitemap.xml` | `404` qaytarır | `siteUrl` varsa təqdim olunur |
| `Session` çərəzləri | HTTP üzərində işləyir | `Secure` və `__Host-` qorumalıdır |
| Docker istehsalı | Edilmir | `generateDocker: true` isə edilir |
| Statik ixrac | Edilmir | `exportStatic: true` səhifələr yaradılır |

> Mühit dəyişəni olaraq `TUTISELLA_CONTAINER=1` təyin olunubsa Tutisella!, kodda `isDebugMode: true` yazılı olsa belə avtomatik olaraq istehsalat rejiminə keçir.

## 2. İstehsalat başlatma nümunəsi

```dart
import 'package:tutisella/tutisella.dart';
import 'app.dart';

void main(List<String> arguments) {
  Tutisella().init(
    pages,
    isDebugMode: false,
    seo: const Seo(
      siteUrl: 'https://ornek.com',
      siteName: 'Uygulamam',
      language: 'tr',
    ),
    maxConcurrentRequests: 100,
    maxQueuedRequests: 1000,
    requestQueueTimeout: Duration(seconds: 5),
    gzipEnabled: true,
    gzipLevel: 6,
    gzipMinSize: 1024,
    generateDocker: true,
  );
}
```

Server hər iki rejimdə də `8884` portundan yayım edir və növbədən asılı olmayan sağlamlıq yoxlaması ünvanı təqdim edir: `GET /_tutisella/health` (cavab: `200 OK`).

## 3. Kompilyasiya və sharedFiles

İstehsalat rejimində `Tutisella().init()` başladıqda `app.dart` daxilindəki kodlar JavaScript-ə kompilyasiya olunub `build/main.js` faylına yazılır.

Kompilyasiyadan əvvəl Tutisella! asılılıq yoxlaması aparır. Serverə məxsus bir paketi (`dart:io`, `shelf`, verilənlər bazası drayveri kimi) müştəri tərəfindəki səhifələrə bağlasan kompilyasiya təhlükəsizlik səbəbindən dayandırılır.

Həm serverin, həm də müştərinin ortaq istifadə etməli olduğu köməkçi faylların varsa, bunları `sharedFiles` ilə bildirməlisən.

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'app/shared/models.dart',
  ],
);
```

Yollar giriş faylının yerləşdiyi qovluğa görə həll edilir. Giriş faylı `bin/my_app.dart` isə `bin/app/shared/models.dart` faylı üçün `app/shared/models.dart` yazılır.

## 4. Statik ixrac (build/static)

Serversiz yerləşdirmə mühitləri (CDN və ya statik fayl serverləri) üçün səhifələrini əvvəlcədən HTML olaraq yarada bilərsən. Bunun üçün müvafiq səhifələrdə `exportStatic: true` verməyin kifayətdir.

```dart
Page(
  path: '/about',
  exportStatic: true,
  seo: const Seo(
    title: 'Hakkımızda',
    includeInSitemap: true,
  ),
  builder: (_) => [
    .h1('Hakkımızda'),
  ],
)
```

İstehsalat rejimində (`isDebugMode: false`) server başlayarkən `build/static/` qovluğu avtomatik yaradılır və içinə bunlar yerləşdirilir:

- Seçilmiş hər səhifə üçün `index.html` (məsələn, `/about/index.html`)
- `main.js`, `manifest.json`, `robots.txt`, `sitemap.xml`
- `assets/` və `/_tutisella/assets/` qovluqları

### Məhdudiyyətlər

- `/docs/:id` kimi dinamik marşrutlar statik olaraq ixrac edilə bilməz.
- `/assets` və ya `/_tutisella` ilə başlayan səhifə ünvanları statik olaraq ixrac edilə bilməz.
- Statik səhifələrdə server əsaslı `handle`, `Session`, `Client.send()` və `FileUpload` işləmir; lakin brauzerdaxili qarşılıqlı əlaqələr (`setState`, `State`, animasiyalar, `Navigator`) işləməyə davam edir.

Yaranan `build/static` qovluğunu birbaşa istənilən statik yerləşdirmə xidmətinə yükləyə bilərsən.

## 5. Docker ilə yayımlama

`isDebugMode: false` və `generateDocker: true` (susmaya görə) olduqda Tutisella!, layihə kökündə bu üç faylı avtomatik yaradır:

- `.dockerignore`
- `Dockerfile`
- `docker-compose.yml`

> Bu fayllar artıq mövcuddursa Tutisella! üzərinə yazmır; öz düzəlişlərin qorunur.

Avtomatik yaradılan `Dockerfile`:
- Susmaya görə sistemdəki Dart SDK versiyasına uyğun `dart:<sdk>-sdk` imicindən istifadə edir (istəsən `dockerImage` ilə dəyişə bilərsən).
- `TUTISELLA_CONTAINER=1` mühit dəyişənini təyin edir.
- Tətbiqi root olmayan `tutisella` istifadəçisi ilə işə salır və `8884` portunu açır.

Avtomatik yaradılan `docker-compose.yml`:
- `8884` portunu çölə açmağa hazır şəkildə (`expose`) təyin edir.
- `FileUpload` istifadə etmisənsə yükləmə qovluğunu daimi `uploads` həcminə (`volume`) bağlayır.
- `/_tutisella/health` ünvanı üzərindən avtomatik sağlamlıq yoxlaması aparır.

```bash
docker compose up -d --build
```

Öz əks proksi serverin (Nginx, Caddy və s.) varsa `8884` portuna yönləndirə və ya `docker-compose.yml` daxilində `ports: ["8884:8884"]` sətrini əlavə edərək birbaşa aça bilərsən.

### Xüsusi imic və yükləmə qovluğu qaydaları

```dart
Tutisella().init(
  pages,
  generateDocker: true,
  dockerImage: 'dart:3.14.2-sdk',
);
```

Avtomatik Docker istehsalı üçün başlanğıc faylın layihə qovluğunun içində olmalıdır. Bundan əlavə `FileUpload.directory` yolu `bin`, `lib`, `assets`, `build` kimi sistem qovluqlarının içində olmamalıdır.

## 6. Sıxılma (Gzip)

Tutisella!, şəbəkə trafikini azaltmaq və səhifələrin daha sürətli açılmasını təmin etmək üçün cavabları avtomatik sıxır.

| Parametr | Susmaya görə | İzah |
|---|---|---|
| `gzipEnabled` | `true` | Sıxılmanı açır və ya bağlayır. |
| `gzipLevel` | `6` | Sıxılma səviyyəsi. |
| `gzipMinSize` | `1024` | Bu bayt ölçüsündən kiçik cavablar sıxılmır. |

Təhlükəsizlik və uyğunluq səbəbindən `cookie`, `set-cookie`, `authorization` və ya `range` başlığı daşıyan cavablar ilə `HEAD` sorğuları sıxılmır.

## 7. Sorğu növbəsi

Ani trafik artımlarında serverin çökməsinin qarşısını almaq üçün gələn sorğular növbə qatından keçir.

| Parametr | Susmaya görə | İzah |
|---|---|---|
| `maxConcurrentRequests` | `100` | Eyni anda emal olunan ən çox sorğu sayı. |
| `maxQueuedRequests` | `1000` | Növbədə gözləyə biləcək ən çox sorğu sayı. |
| `requestQueueTimeout` | `5 saniyə` | Bir sorğunun növbədə gözləyəcəyi ən çox müddət. |

Növbə dolarsa və ya gözləmə müddəti aşılarsa müştəriyə `503` status kodu və `Retry-After: 1` başlığı göndərilir. Bu üç dəyərdən biri etibarsız verilərsə (`maxConcurrentRequests < 1` kimi) server başlamır.

## 8. Yayımlamadan əvvəl yoxlama siyahısı

- `isDebugMode` dəyərini `false` et (və ya `TUTISELLA_CONTAINER=1` istifadə et).
- Ümumi `Seo` daxilində etibarlı `siteUrl` təyin et.
- `FileUpload` istifadə edirsənsə `origin` və giriş nəzarətlərini (`onAuthorize`, `onApprove`, `onAccess`) nəzərdən keçir.
- Tətbiqi HTTPS təmin edən bir əks proksi arxasına al (xüsusilə `Session` və `__Host-` çərəzləri üçün).

## 9. Tez-tez edilən səhvlər

**Serveri başlatdım amma çöldən daxil ola bilmirəm.**
`isDebugMode: true` açıq qalmış ola bilər. Tərtibat rejimində server yalnız `127.0.0.1` üzərində dinləyir. İstehsalat üçün `isDebugMode: false` et.

**Docker fayllarında dəyişiklik etdim, yenidən başlatdıqda sıfırlanırmı?**
Xeyr. `DeploymentFiles` yalnız fayl mövcud deyilsə yaradır. Mövcud `.dockerignore`, `Dockerfile` və ya `docker-compose.yml` fayllarına toxunmur.

**`build/static` qovluğu yaranmadı.**
`isDebugMode: false` olduğundan və ən azı bir səhifədə `exportStatic: true` verdiyindən əmin ol.

**`app.dart` kompilyasiya olunarkən asılılıq xətası alıram.**
Müştəri tərəfinə serverə aid bir fayl və ya paket sızıb. Serverə məxsus kodları ayrı bir faylda saxla; ortaq verilənlər modellərini isə `sharedFiles` siyahısına əlavə et.

## Xülasə

| Ehtiyac | İstifadə et |
|---|---|
| İstehsalat rejiminə keçmək | `isDebugMode: false` |
| Ortaq faylları kompilyasiyaya daxil etmək | `sharedFiles: [...]` |
| Statik HTML çıxışı yaratmaq | Səhifədə `exportStatic: true` |
| Docker faylları yaratmaq | `generateDocker: true`, `dockerImage` |
| Cavab sıxılması | `gzipEnabled`, `gzipLevel`, `gzipMinSize` |
| Trafik və yük qorunması | `maxConcurrentRequests`, `maxQueuedRequests`, `requestQueueTimeout` |
