# Başlanğıc Funksiyası

Dart tətbiqinin işləməyə başladığı nöqtə `main()` funksiyasıdır. Tutisella! tətbiqlərində isə bu funksiyanın daxilində bir `Tutisella` obyekti yaradır və `init()` metodunu çağırırıq.

`init()` metodu tətbiqin konfiqurasiyasından müştəri kodlarının kompilyasiyasına, HTTP serverinin işə salınmasından gələn sorğuların idarə edilməsinə qədər bir çox əməliyyatı yerinə yetirir.

Bu bölmədə `init()` metodunun parametrlərini və tətbiqin işə salınması zamanı baş verən əməliyyatları nəzərdən keçirəcəyik.

## 1. Tətbiqi işə salmaq

Tutisella! tətbiqini işə salmağın ən sadə yolu aşağıdakı kimidir.

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

void main() {
  Tutisella().init(pages);
}
```

Bu istifadədə Tutisella! bütün konfiqurasiya seçimləri üçün standart dəyərlərdən istifadə edir.

Təkmilləşdirmə prosesində isə adətən aşağıdakı konfiqurasiyadan istifadə etməyinizi tövsiyə edirik.

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

void main() {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
  );
}
```

`init()` asinxron işləyən və `Future<void>` qaytaran bir metoddur. İşə salma əməliyyatının tamamlanmasını gözləmək istəyirsinizsə, `await` istifadə edə bilərsiniz.

```dart
Future<void> main() async {
  await Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
  );
}
```

[Mənbə koduna baxın | Tutisella sinfi və init metodu](https://github.com/Welverus/Tutisella/blob/main/lib/src/services/initialize.dart)

## 2. Init parametrləri

`init()` metodunun mənbə kodundakı tərifı aşağıdakı kimidir.

```dart
Future<void> init(
  List<Page> Function() pages, {
  PrintLang systemLanguage = PrintLang.enEN,
  List<String> languages = const [],
  String? defaultLanguage,
  bool iWorkJustDesign = false,
  bool isDebugMode = false,
  List<String> sharedFiles = const [],
  Seo seo = const Seo(),
  Map<String, dynamic> manifestData = const {},
  bool generateDocker = true,
  String? dockerImage,
  FileUpload? fileUpload,
  int maxConcurrentRequests = 100,
  int maxQueuedRequests = 1000,
  Duration requestQueueTimeout = const Duration(seconds: 5),
  bool gzipEnabled = true,
  int gzipLevel = 6,
  int gzipMinSize = 1024,
  FutureOr<Response?> Function(Request request)? handle,
  Function(String e)? onClientError,
  Function(String log)? onClientLOG,
})
```

Bu parametrlərdən yalnız birincisi məcburidir. Digər parametrlər tətbiqin ehtiyaclarına uyğun olaraq konfiqurasiya edilə bilər.

| Parametr | Standart | Vəzifəsi |
|---|---|---|
| `pages` | Məcburi | Tətbiqin səhifələrini təmin edən funksiyadır. |
| `systemLanguage` | `.enEN` | Sistem mesajlarının dilini müəyyən edir. |
| `languages` | `[]` | Dəstəklənən tətbiq dilləri. Boş siyahı çoxdilli yönləndirməni söndürür. |
| `defaultLanguage` | `null` | Standart tətbiq dili. Verilməzsə və ya dəstəklənməzsə, siyahıdakı ilk dil istifadə olunur. |
| `iWorkJustDesign` | `false` | Əvvəlki kompilyasiyadan istifadə etmək üçün köhnə konfiqurasiya seçimidir. |
| `isDebugMode` | `false` | Təkmilləşdirmə rejimini idarə edir. |
| `sharedFiles` | `[]` | Server və müştəri arasında paylaşılmasına icazə verilən faylları müəyyən edir. |
| `seo` | `Seo()` | Tətbiqin ümumi SEO konfiqurasiyasını müəyyən edir. |
| `manifestData` | `{}` | Veb tətbiq manifestini fərdiləşdirir. |
| `generateDocker` | `true` | Docker konfiqurasiya fayllarının yaradılmasını idarə edir. |
| `dockerImage` | `null` | Docker əsas imicini müəyyən edir. |
| `fileUpload` | `null` | Fayl yükləmə sistemini konfiqurasiya edir. |
| `maxConcurrentRequests` | `100` | Eyni vaxtda emal edilə biləcək sorğu sayını müəyyən edir. |
| `maxQueuedRequests` | `1000` | Növbədə gözləyə biləcək sorğu sayını müəyyən edir. |
| `requestQueueTimeout` | `5 saniyə` | Bir sorğunun növbədə gözləyə biləcəyi müddəti müəyyən edir. |
| `gzipEnabled` | `true` | Gzip sıxılmasını idarə edir. |
| `gzipLevel` | `6` | Sıxılma səviyyəsini müəyyən edir. |
| `gzipMinSize` | `1024` | Sıxılma üçün minimum cavab ölçüsünü bayt ilə müəyyən edir. |
| `handle` | `null` | Gələn HTTP sorğularını emal etmək üçün istifadə olunur. |
| `onClientError` | `null` | Müştəridən bildirilən xətaları tutur. |
| `onClientLOG` | `null` | Müştəridən ötürülən digər jurnal qeydlərini tutur. |

## 3. Pages funksiyası

`init()` metodunun ilk parametri aşağıdakı tipə malikdir.

```dart
List<Page> Function() pages
```

Bu ifadə heç bir parametr qəbul etməyən və geriyə `List<Page>` qaytaran bir funksiyanı təmsil edir.

`app.dart` daxilində aşağıdakı kimi təyin edilə bilər.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      .h1('Ana Sayfa'),
    ],
  ),
  Page(
    path: '/about',
    builder: (data) => [
      .h1('Hakkımızda'),
    ],
  ),
];
```

Burada diqqət etməli olduğunuz vacib bir detal var.

```dart
Tutisella().init(pages);
```

Yuxarıdakı istifadə düzgündür.

```dart
Tutisella().init(pages());
```

Bu istifadə isə tip uyğunsuzluğuna səbəb olur.

| İfadə | Tip |
|---|---|
| `pages` | `List<Page> Function()` |
| `pages()` | `List<Page>` |

`pages` ifadəsi funksiyanın özünü, `pages()` ifadəsi isə funksiyanın işlədilməsi nəticəsində əldə edilən siyahını təmsil edir.

Tutisella! səhifə siyahısını ehtiyac duyduğu vaxtlarda yenidən yarada bilmək üçün funksiyanın özünü qəbul edir.

Buna görə də `pages()` daxilində yalnız bir dəfə yerinə yetirilməsini istədiyiniz verilənlər bazası bağlantısı qurmaq və ya fayl yaratmaq kimi əməliyyatlardan çəkinməlisiniz.

Tutisella! həmçinin müştəri kodlarını kompilyasiya edərkən giriş faylının yerləşdiyi qovluqdakı `app.dart` faylını idxal edir və daxilindəki `pages` funksiyasından istifadə edir. Dolayısı ilə bu faylın adı, yeri və funksiyanın adı vacibdir.

[Dart | Funksiyalar və funksiya tipləri](https://dart.dev/language/functions)

[Mənbə koduna baxın | Müştəri kompilyatoru](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile.dart)

## 4. Təkmilləşdirmə və buraxılış rejimləri

Tutisella! iki əsas iş rejiminə malikdir. Hansı rejimin istifadə olunacağını `isDebugMode` parametri müəyyən edir.

### Təkmilləşdirmə rejimi

```dart
Tutisella().init(
  pages,
  isDebugMode: true,
);
```

Təkmilləşdirmə rejimi aktivləşdirildikdə Tutisella! layihə daxilindəki Dart fayllarında baş verən dəyişiklikləri izləyir.

Dəyişiklik aşkar edildikdə müştəri kodları yenidən kompilyasiya olunur. Kompilyasiya uğurlu olduqda brauzer yeni versiyanı aşkar edir və səhifəni yeniləyir.

Bu mexanizmə **Live Reload** deyilir.

Tutisella! fayl dəyişikliklərini 500 millisaniyəlik intervallarla yoxlayır.

Server tərəfində işləyən `handle`, `init()` konfiqurasiyası və ya digər server kodlarında etdiyiniz dəyişikliklərin tətbiq olunması üçün tətbiqi yenidən işə salmalısınız.

### Buraxılış rejimi

```dart
Tutisella().init(
  pages,
  isDebugMode: false,
);
```

Buraxılış rejimi standart iş rejimidir. Müştəri kodları kompilyasiya olunur, yayım faylları hazırlanır və aktivləşdirilibsə, statik səhifə çıxışları yaradılır.

| Xüsusiyyət | Təkmilləşdirmə rejimi | Buraxılış rejimi |
|---|---|---|
| `isDebugMode` | `true` | `false` |
| Server ünvanı | `127.0.0.1` | `0.0.0.0` |
| Port | `8884` | `8884` |
| JavaScript kompilyasiyası | Var | Var |
| Avtomatik yenidən kompilyasiya | Var | Yoxdur |
| Live Reload | Var | Yoxdur |
| Statik səhifə yaradılması | Yoxdur | İstəyə bağlı |
| Docker faylı yaradılması | Yoxdur | İstəyə bağlı |
| Məcburi `noindex` | Var | Yoxdur |

`0.0.0.0` ünvanı serverin mövcud IPv4 şəbəkə interfeyslərində dinləmə aparmasını təmin edir. Buna görə buraxılış rejimində tətbiqin şəbəkə üzərindən əlçatanlığı təhlükəsizlik divarı və şəbəkə konfiqurasiyanızdan asılıdır.

### iWorkJustDesign

```dart
iWorkJustDesign: true,
```

Bu parametr mövcud mənbə kodunda qalmağa davam edir. Lakin cari tətbiqdə təhlükəsizlik səbəbindən əvvəlki JavaScript kompilyasiyasının yenidən istifadə olunmasına icazə verilmir.

Parametr aktivləşdirilsə belə, buraxılış rejimində yeni kompilyasiya həyata keçirilir.

[Mənbə koduna baxın | DebugCompiler](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile_debug.dart)

## 5. Sistem dili

`systemLanguage` Tutisella! tərəfindən yaradılan sistem mesajlarının hansı dildə göstəriləcəyini müəyyən edir.

```dart
Tutisella().init(
  pages,
  systemLanguage: PrintLang.trTR,
);
```

Mövcud dil seçimləri aşağıdakılardır.

| Dəyər | Dil |
|---|---|
| `PrintLang.trTR` | Türk dili |
| `PrintLang.enEN` | İngilis dili |

Dart-ın kontekstə əsaslanan qısa yazılış xüsusiyyətindən yararlanaraq aşağıdakı kimi də istifadə edə bilərsiniz.

```dart
systemLanguage: .trTR,
```

Bu parametr kompilyasiya mesajlarına, xəbərdarlıqlara, xəta bildirişlərinə və dəstəklənən digər sistem jurnallarına təsir edir.

Veb saytın məzmun dilini isə `Seo` sinfinin `language` parametri ilə müəyyən edə bilərsiniz.

## 6. SEO və Manifest konfiqurasiyası

Tutisella! tətbiqin bütün səhifələrində qüvvədə olacaq ortaq SEO məlumatlarını `init()` vasitəsilə təyin etməyə imkan verir.

```dart
Tutisella().init(
  pages,
  seo: const Seo(
    siteUrl: 'https://example.com',
    siteName: 'Kitaplığım',
    title: 'Kitaplığım',
    description: 'Kişisel kitap koleksiyonum.',
    language: 'tr',
    locale: 'tr_TR',
    author: 'JeaFriday',
    favicon: '/assets/images/favicon.png',
    faviconType: 'image/png',
  ),
);
```

Burada təyin edilən məlumatlar tətbiqin ümumi SEO konfiqurasiyasını təşkil edir.

Bir səhifənin özünəməxsus SEO məlumatları varsa, Tutisella! ümumi konfiqurasiya ilə səhifəyə aid konfiqurasiyanı birləşdirir. Səhifə səviyyəsində təyin edilən dəyərlər üstünlük təşkil edir.

### Manifest

Veb tətbiq manifesti brauzerlərə tətbiqin adı, ikonaları, başlanğıc ünvanı və göstərilmə forması kimi məlumatları təqdim edən JSON sənədidir.

```dart
Tutisella().init(
  pages,
  manifestData: {
    'name': 'Kitaplığım',
    'short_name': 'Kitaplık',
    'start_url': '/',
    'display': 'standalone',
    'background_color': '#FFFFFF',
    'theme_color': '#171717',
  },
);
```

Tutisella! manifest üçün lazım olan əsas dəyərləri SEO konfiqurasiyasından yaradır. `manifestData` daxilində verdiyiniz dəyərlər müvafiq standart sahələrin üzərinə yazılır.

İşə salma əməliyyatı zamanı aşağıdakı fayllar avtomatik olaraq yaradılır.

```text
build/
├── main.js
├── manifest.json
├── robots.txt
└── sitemap.xml
```

| Fayl | Vəzifəsi |
|---|---|
| `main.js` | Brauzerdə işləyəcək kompilyasiya olunmuş Dart kodlarını ehtiva edir. |
| `manifest.json` | Veb tətbiqinin manifest məlumatlarını ehtiva edir. |
| `robots.txt` | Axtarış sistemi skanerləri üçün qaydaları ehtiva edir. |
| `sitemap.xml` | Axtarış sistemlərinə təqdim olunan səhifə ünvanlarını ehtiva edir. |

[Mənbə koduna baxın | SEO konfiqurasiyası](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/seo.dart)

[Mənbə koduna baxın | Yayım fayllarının yaradılması](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/deployment_files.dart)

## 7. SharedFiles və asılılıq yoxlaması

Tutisella! tətbiqlərində Dart kodları iki fərqli iş mühitində istifadə oluna bilər.

- Server üzərində işləyən Dart kodları.
- JavaScript-ə kompilyasiya olunaraq brauzerdə işləyən Dart kodları.

Bu iki mühitin əldə edə bildiyi resurslar bir-birindən fərqlidir. Məsələn, serverdə istifadə olunan verilənlər bazası bağlantısının və ya məxfi API açarının müştəri kodlarına daxil edilməsi ciddi təhlükəsizlik probleminə səbəb ola bilər.

Tutisella! kompilyasiya zamanı server və müştəri asılılıqlarını yoxlayaraq icazə verilməyən fayl ortaqlıqlarını aşkar edir.

Lakin bəzi faylları hər iki mühitdə istifadə etmək istəyə bilərsiniz.

```text
bin/
├── my_app.dart
├── app.dart
├── server/
│   └── database.dart
└── shared/
    └── book.dart
```

Məsələn, `book.dart` daxilində həm serverdə, həm də müştəridə istifadə edəcəyimiz bir məlumat modelinin olduğunu düşünək.

```dart
class Book {
  final String title;
  final String author;

  const Book({
    required this.title,
    required this.author,
  });
}
```

Bu faylın iki mühit arasında paylaşılmasına açıq şəkildə icazə verə bilərik.

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'shared/book.dart',
  ],
);
```

Fayl yolları tətbiqin giriş faylının yerləşdiyi qovluğa görə həll edilir.

`sharedFiles` daxilinə əlavə etdiyiniz faylların brauzer mühitində işləməyə uyğun olduğundan və həssas məlumatlar ehtiva etmədiyindən əmin olmalısınız.

[Mənbə koduna baxın | DependencyCheck](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/dependency_check.dart)

## 8. Sorğu növbəsi və eyni vaxtlılıq

Bir veb serverinə eyni anda çox sayda HTTP sorğusu göndərilə bilər. Serverin resurs istifadəsini nəzarətdə saxlamaq üçün Tutisella! daxilində sorğu növbəsi mexanizmi mövcuddur.

```dart
Tutisella().init(
  pages,
  maxConcurrentRequests: 100,
  maxQueuedRequests: 1000,
  requestQueueTimeout: const Duration(seconds: 5),
);
```

Bu konfiqurasiyada server eyni anda ən çox 100 sorğunu emal edir.

Emal tutumu dolduqda yeni sorğular növbəyə alınır. Növbədə ən çox 1000 sorğu gözləyə bilər.

Növbə dolduqda və ya bir sorğunun gözləmə müddəti 5 saniyəni keçdikdə server `503 Service Unavailable` cavabı qaytarır.

```text
Gələn HTTP Sorğuları
         │
         ▼
    Emal tutumu
         │
    ┌────┴────┐
    │         │
  Uyğun     Dolu
    │         │
    ▼         ▼
  Emal et  Növbəyə al
              │
         ┌────┴────┐
         │         │
       Tutum    Vaxt bitdi
       açıldı   və ya növbə dolu
         │         │
         ▼         ▼
      Emal et     503
```

`requestQueueTimeout` yalnız növbədə keçirilən müddəti məhdudlaşdırır. Emal edilməyə başlanmış bir sorğunun ümumi işləmə müddətini məhdudlaşdırmır.

Bu dəyərləri serverin prosessor tutumuna, yaddaş həcminə və tətbiqin yerinə yetirdiyi əməliyyatlara görə müəyyən edə bilərsiniz.

[Mənbə koduna baxın | RequestQueue](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/request_queue.dart)

## 9. Gzip sıxılması

Gzip HTTP üzərindən ötürülən məlumatların ölçüsünü kiçiltmək üçün istifadə olunan sıxılma üsuludur.

Tutisella! daxilində standart olaraq aktivdir.

```dart
Tutisella().init(
  pages,
  gzipEnabled: true,
  gzipLevel: 6,
  gzipMinSize: 1024,
);
```

| Parametr | İzah |
|---|---|
| `gzipEnabled` | Sıxılmanı aktivləşdirir və ya söndürür. |
| `gzipLevel` | Sıxılma səviyyəsini müəyyən edir. |
| `gzipMinSize` | Sıxıla biləcək minimum cavab ölçüsünü müəyyən edir. |

HTML, CSS, JavaScript, JSON, XML və SVG kimi məzmunlar sıxılma üçün uyğundur.

Tutisella! bir cavabı sıxmadan əvvəl brauzerin Gzip dəstəyini, məzmun tipini, cavab ölçüsünü və müxtəlif HTTP başlıqlarını yoxlayır.

Məsələn, standart konfiqurasiyada 1024 baytdan kiçik cavablar sıxılmır. Kuki və ya səlahiyyətləndirmə başlığı ehtiva edən sorğular da sıxılma əhatəsindən kənarda saxlanılır.

[Mənbə koduna baxın | GzipMiddleware](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/gzip.dart)

## 10. HTTP sorğuları və müştəri jurnalları

`init()` vasitəsilə serverə gələn sorğuları və müştəridən ötürülən jurnal qeydlərini tuta bilərsiniz.

```dart
Tutisella().init(
  pages,
  handle: (request) async {
    if (request.url.path == 'api/status') {
      return Server.reply({
        'online': true,
      });
    }

    return null;
  },
  onClientError: (error) {
    print('İstemci hatası: $error');
  },
  onClientLOG: (log) {
    print('İstemci günlüğü: $log');
  },
);
```

### handle

Gələn HTTP sorğularını tətbiq səviyyəsində emal etməyə imkan verir. Bu funksiya vasitəsilə səhifə yarada, API cavabları qaytara və istifadəçi səlahiyyətləndirməsi həyata keçirə bilərsiniz.

### onClientError

Tutisella!-nın müştəri jurnal sistemi vasitəsilə serverə bildirilən xətaları tutmağa imkan verir.

### onClientLOG

Müştəri tərəfindən serverə ötürülən xətadan kənar jurnal qeydlərini tutmağa imkan verir.

Bu funksiyalardan istifadə edərək öz jurnal qeydiyyatı sisteminizi yarada və ya tətbiqinizi xarici xəta izləmə xidmətinə bağlaya bilərsiniz.

## 11. Docker və fayl yükləmə konfiqurasiyası

Tutisella! tətbiqin Docker mühitində işlədilə bilməsi üçün lazım olan konfiqurasiya fayllarını avtomatik olaraq yarada bilər.

```dart
Tutisella().init(
  pages,
  generateDocker: true,
);
```

Uyğun şərtlərdə buraxılış rejimində aşağıdakı fayllar yaradılır.

```text
my_app/
├── .dockerignore
├── Dockerfile
└── docker-compose.yml
```

Tutisella! mövcud Docker konfiqurasiya fayllarının üzərinə yazmır.

Standart olaraq istifadə edilən Dart SDK versiyasına uyğun bir Docker imici seçilir. İstəsəniz, əsas imici özünüz müəyyən edə bilərsiniz.

```dart
Tutisella().init(
  pages,
  generateDocker: true,
  dockerImage: 'dart:3.14.2-sdk',
);
```

Docker fayllarının avtomatik olaraq yaradılmasını istəmirsinizsə, `generateDocker` parametrini `false` olaraq təyin edə bilərsiniz.

### FileUpload

`fileUpload` parametri Tutisella!-nın daxili fayl yükləmə və fayl təqdimetmə mexanizmini konfiqurasiya etmək üçün istifadə olunur.

Standart dəyəri `null` olduğu üçün fayl yükləmə sistemi başlanğıcda söndürülmüşdür.

Bu parametr bir `FileUpload` obyekti qəbul edir. Fayl yükləmə qovluğu və giriş qaydaları müvafiq sinif vasitəsilə konfiqurasiya edilir.

[Mənbə koduna baxın | FileUpload](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/file_upload_server.dart)

## 12. Init arxa planda necə işləyir?

`Tutisella().init()` metodunu çağırdığımız zaman bir sıra hazırlıq əməliyyatları həyata keçirilir.

Bu prosesi sadələşdirərək aşağıdakı kimi göstərə bilərik.

```text
main()
  │
  └── Tutisella().init()
          │
          ├── Sistem dilini müəyyən et
          ├── Konfiqurasiya dəyərlərini yoxla
          ├── Sorğu növbəsini yarat
          ├── SEO konfiqurasiyasını hazırla
          ├── Statik resursları hazırla
          ├── Fayl yükləmə sistemini işə sal
          ├── Kompilyasiya identifikatoru yarat
          ├── Asılılıqları yoxla
          ├── Müştəri kodlarını JavaScript-ə kompilyasiya et
          ├── Yayım fayllarını yarat
          ├── Lazım gələrsə, statik səhifələri yarat
          ├── HTTP sorğu emaledicilərini hazırla
          ├── Sessiya idarəetməsini konfiqurasiya et
          ├── Gzip sıxılmasını konfiqurasiya et
          └── HTTP serverini işə sal
```

İşə salma əməliyyatı uğurla tamamlandıqda tətbiq `8884` nömrəli port üzərindən xidmət göstərməyə başlayır.

Tutisella! həmçinin serverin işləyib-işləmədiyini yoxlaya bilməyiniz üçün daxili sağlamlıq yoxlaması ünvanı təqdim edir.

```text
http://localhost:8884/_tutisella/health
```

Server işləyirsə, bu ünvana göndərilən `GET` sorğusu aşağıdakı cavabı qaytarır.

```text
OK
```

Bu ünvan xüsusilə Docker sağlamlıq yoxlamalarında və server izləmə sistemlərində istifadə oluna bilər.

[Mənbə koduna baxın | Tutisella! işə salma alqoritmi](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/services/initialize.dart#L24-L256)

## 13. Nümunə başlanğıc konfiqurasiyası

Öyrəndiyimiz xüsusiyyətlərin bir hissəsini bir araya gətirərək bir kitabxana tətbiqi üçün başlanğıc konfiqurasiyası yaradaq.

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

Future<void> main() async {
  await Tutisella().init(
    pages,

    // Genel yapılandırma
    systemLanguage: .trTR,
    isDebugMode: true,

    // SEO
    seo: const Seo(
      siteName: 'Kitaplığım',
      title: 'Kitaplığım',
      description: 'Kişisel kitap koleksiyonum.',
      language: 'tr',
      locale: 'tr_TR',
    ),

    // Manifest
    manifestData: {
      'name': 'Kitaplığım',
      'short_name': 'Kitaplık',
      'theme_color': '#171717',
    },

    // İstek yönetimi
    maxConcurrentRequests: 100,
    maxQueuedRequests: 1000,
    requestQueueTimeout: const Duration(seconds: 5),

    // Sıkıştırma
    gzipEnabled: true,
    gzipLevel: 6,
    gzipMinSize: 1024,

    // HTTP istekleri
    handle: (request) async {
      if (request.url.path == 'api/status' &&
          request.method == 'GET') {
        return Server.reply({
          'online': true,
        });
      }

      return null;
    },

    // İstemci günlükleri
    onClientError: (error) {
      print('İstemci hatası: $error');
    },
    onClientLOG: (log) {
      print('İstemci günlüğü: $log');
    },
  );
}
```

Hər tətbiqdə bütün bu parametrləri təyin etməyinizə ehtiyac yoxdur. Tutisella! istifadə olunmayan seçimlər üçün standart dəyərləri təmin edir.

Kiçik bir tətbiq hazırlayarkən `pages`, `isDebugMode` və `systemLanguage` parametrləri ilə başlaya, tətbiqin ehtiyacları artdıqca digər konfiqurasiya seçimlərindən yararlana bilərsiniz.