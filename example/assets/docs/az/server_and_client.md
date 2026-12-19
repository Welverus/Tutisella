# Server və Klient Əlaqəsi

Tutisella! ilə tətbiq hazırlayarkən həm server, həm də klient tərəfindəki kodlarımızı Dart proqramlaşdırma dili ilə yazırıq. Lakin bu kodlar fərqli iş mühitlərində, fərqli səlahiyyətlərlə icra olunur.

Server verilənlər bazasına qoşula, fayl sisteminə daxil ola və məxfi API açarlarından istifadə edə bilər. Klient isə istifadəçinin brauzerində işləyir və istifadəçi interfeysinin idarə olunmasına cavabdehdir.

Bu iki iş mühitinin sərhədlərini düzgün başa düşmək, təhlükəsiz və davamlı bir Tutisella! tətbiqi hazırlamaq baxımından olduqca vacibdir.

Bu bölmədə klient kodlarının necə kompilyasiya olunduğunu, server ilə klientin necə əlaqə saxladığını və məxfi məlumatların necə qorunmalı olduğunu araşdıracağıq.

## 1. Server və klient nədir?

Veb tətbiqlərində geniş istifadə olunan arxitekturalardan biri **Client-Server Architecture**, Azərbaycan dilində qarşılığı ilə **Klient-Server Arxitekturası** adlanır.

Bu arxitekturada klient bir xidmət tələb edir, server isə bu tələbi qiymətləndirərək uyğun bir cavab yaradır.

```text
┌─────────────────────┐
│       Klient        │
│                     │
│  İstifadəçi interf. │
│  Brauzer hadisələri │
│  DOM idarəetməsi    │
└──────────┬──────────┘
           │
           │ HTTP Sorğusu
           ▼
┌─────────────────────┐
│       Server        │
│                     │
│  Verilənlər bazası  │
│  Səlahiyyətləndirmə │
│  Biznes məntiqi     │
└──────────┬──────────┘
           │
           │ HTTP Cavabı
           ▼
        Klient
```

Tutisella! daxilində bu iki mühitin məsuliyyətlərini aşağıdakı kimi təsnif edə bilərik.

| Əməliyyat | Server | Klient |
|---|---|---|
| İlk HTML sənədini yaratmaq | Bəli | Xeyr |
| İstifadəçi interfeysini yenidən qiymətləndirmək | Bəli | Bəli |
| Düymə kliklərini dinləmək | Xeyr | Bəli |
| Serverdəki verilənlər bazasına birbaşa qoşulmaq | Bəli | Xeyr |
| Məxfi API açarlarını saxlamaq | Bəli | Xeyr |
| Brauzer tarixçəsini idarə etmək | Xeyr | Bəli |
| Server fayl sisteminə daxil olmaq | Bəli | Xeyr |
| İstifadəçi səlahiyyətlərini doğrulamaq | Bəli | Etibarlı deyil |
| Brauzerdəki IndexedDB verilənlərinə daxil olmaq | Xeyr | Bəli |

**Klient tərəfində işləyən kodların istifadəçi tərəfindən araşdırıla, dəyişdirilə və təqlid edilə biləcəyini həmişə nəzərə almalısan.**

## 2. Tutisella!-nın iş arxitekturası

Bir Tutisella! layihəsi yaradarkən aşağıdakı fayl strukturu ilə qarşılaşmışdıq.

```text
my_app/
├── bin/
│   ├── my_app.dart
│   └── app.dart
├── assets/
└── pubspec.yaml
```

Burada iki fərqli Dart faylı mühüm vəzifələr daşıyır.

### my_app.dart

Tətbiqin server tərəfindəki giriş nöqtəsidir.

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

Bu fayl Dart VM üzərində icra olunur.

Verilənlər bazası bağlantıları, server xidmətləri, xüsusi konfiqurasiyalar və HTTP sorğularının idarə olunması bu fayl üzərindən təşkil edilə bilər.

### app.dart

Tətbiqin səhifələrini və istifadəçi interfeysini təyin edən fayldır.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      Block.h1('Merhaba Dünya!'),
      Block.button(
        text: 'Tıkla',
        onClick: (details) {
          print('Butona tıklandı.');
        },
      ),
    ],
  ),
];
```

Burada olduqca vacib bir təfərrüat var.

**`app.dart` həm server, həm də klient tərəfindən istifadə olunur.**

Server bu fayldakı səhifə təriflərindən istifadə edərək HTML sənədini yaradır. Klient isə eyni səhifə təriflərinin JavaScript-ə kompilyasiya olunmuş formasından istifadə edərək interfeys qarşılıqlı əlaqələrini idarə edir.

```text
                  app.dart
                     │
          ┌──────────┴──────────┐
          ▼                     ▼
      Dart VM              JavaScript
          │                     │
          ▼                     ▼
    HTML yaratma         DOM idarəetməsi
   Səhifə yaratma       Hadisə idarəetməsi
  Server əməliyyatları  İnterfeys yeniləmə
```

Bu səbəbdən `app.dart` və onun klient kompilyasiyasına daxil olan asılılıqları brauzer mühitində işləməyə uyğun olmalıdır.

## 3. Klient kodları necə kompilyasiya olunur?

Tutisella! tətbiqini aşağıdakı əmrlə işə saldığımızı düşünək.

```bash
dart run bin/my_app.dart
```

`main()` funksiyası icra olunur və `Tutisella().init()` metodu çağırılır.

Bu əməliyyat zamanı Tutisella! klient tərəfində istifadə olunacaq JavaScript faylını yaratmaq üçün öz kompilyasiya prosesini başladır.

Tutisella!-nın klient kompilyasiya əməliyyatları `compileClient()` funksiyası tərəfindən həyata keçirilir.

### Addım 1 | app.dart faylının tapılması

Tutisella! əvvəlcə tətbiqin giriş faylının yerləşdiyi qovluğu müəyyən edir.

Mənbə kodunda bu əməliyyat aşağıdakı kimi həyata keçirilir.

```dart
final directory = File.fromUri(Platform.script).parent;
final app = File("${directory.path}/app.dart");
```

Ardınca `app.dart` faylının mövcud olub-olmadığını yoxlayır.

Bu faylın tapılmaması halında kompilyasiya prosesi dayandırılır.

`app.dart` faylının giriş faylı ilə eyni qovluqda yerləşməsinin səbəbi budur.

### Addım 2 | Müvəqqəti giriş faylının yaradılması

Dart kodlarının JavaScript-ə kompilyasiya oluna bilməsi üçün klientə aid bir giriş nöqtəsi lazımdır.

Tutisella! bu giriş nöqtəsini avtomatik olaraq yaradır.

Yaradılan müvəqqəti faylın sadələşdirilmiş məzmunu aşağıdakı kimidir.

```dart
import 'package:tutisella/client.dart';

import '../app.dart';

void main() {
  initClient(
    pages,
    buildId: '...',
  );
}
```

Burada tətbiqin server giriş faylı olan `my_app.dart` idxal olunmur.

Klient kompilyasiyası `app.dart` və onun ehtiyac duyduğu asılılıqlar üzərindən həyata keçirilir.

### Addım 3 | Asılılıqların yoxlanılması

Tutisella! kompilyasiya əməliyyatından əvvəl server və klient tərəfindəki fayl asılılıqlarını araşdırır.

Klient mühitinə uyğun olmayan kitabxanaları və icazə verilməyən ortaq faylları müəyyən etməyə çalışır.

Bu əməliyyatı sonrakı başlıqlarda ətraflı şəkildə araşdıracağıq.

### Addım 4 | JavaScript çıxışının yaradılması

Asılılıq yoxlaması uğurla tamamlandıqda Dart SDK-nın JavaScript kompilyatoru işə salınır.

Tutisella!-nın həyata keçirdiyi əməliyyatın sadələşdirilmiş əmr qarşılığı belədir.

```bash
dart compile js main.dart -o main.js
```

Kompilyasiya tamamlandıqdan sonra mənbə fayllarının kompilyasiya zamanı dəyişmədiyi təsdiqlənir və təsdiqlənmiş çıxış aşağıdakı yerə köçürülür.

```text
build/
└── main.js
```

Bu əməliyyatları əl ilə yerinə yetirməyinə ehtiyac yoxdur. Tutisella! bütün prosesi avtomatik olaraq idarə edir.

[Mənbə kodunu araşdır | compileClient](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile.dart)

[Dart | JavaScript kompilyasiya əməliyyatları](https://dart.dev/tools/dart-compile)

## 4. Brauzerə hansı kodlar göndərilir?

Aşağıdakı layihə strukturuna malik olduğumuzu düşünək.

```text
bin/
├── my_app.dart
├── app.dart
├── server/
│   ├── database.dart
│   ├── authentication.dart
│   └── configuration.dart
└── app/
    ├── home_page.dart
    ├── profile_page.dart
    └── components/
        └── profile_card.dart
```

Server giriş faylımızın aşağıdakı asılılıqlara malik olduğunu fərz edək.

```dart
// my_app.dart

import 'package:tutisella/tutisella.dart';

import 'app.dart';
import 'server/database.dart';
import 'server/authentication.dart';
import 'server/configuration.dart';
```

`app.dart` faylımız isə aşağıdakı asılılıqlardan istifadə etsin.

```dart
// app.dart

import 'package:tutisella/tutisella.dart';

import 'app/home_page.dart';
import 'app/profile_page.dart';
```

Bu halda asılılıq əlaqəsi ümumi olaraq aşağıdakı kimi olacaqdır.

```text
my_app.dart
├── server/database.dart
├── server/authentication.dart
├── server/configuration.dart
└── app.dart
    ├── app/home_page.dart
    └── app/profile_page.dart
        └── app/components/profile_card.dart
```

Klient kompilyatoru `app.dart` üzərindən əlçatan olan və klient üçün seçilmiş asılılıqları qiymətləndirir.

| Fayl | Klient kompilyasiyasının əhatə dairəsindədirmi? |
|---|---|
| `my_app.dart` | Xeyr |
| `server/database.dart` | Xeyr |
| `server/authentication.dart` | Xeyr |
| `server/configuration.dart` | Xeyr |
| `app.dart` | Bəli |
| `app/home_page.dart` | Bəli |
| `app/profile_page.dart` | Bəli |
| `app/components/profile_card.dart` | Bəli |

Bu cədvəl yuxarıda yaratdığımız asılılıq strukturu üçün keçərlidir.

Bir faylın `server` adlı qovluqda yerləşməsi təkbaşına təhlükəsizlik təmin etmir. Faylın hansı kodlar tərəfindən idxal olunduğu müəyyənedicidir.

Məsələn, aşağıdakı istifadə xətalıdır.

```dart
// app.dart

import 'server/database.dart';
```

Eyni şəkildə dolayı bir asılılıq da problem yarada bilər.

```text
app.dart
└── profile_page.dart
    └── profile_card.dart
        └── database.dart
```

`app.dart` birbaşa `database.dart` faylını idxal etməsə belə asılılıq zənciri üzərindən bu fayla çatılır.

## 5. DependencyCheck və təhlükəsizlik yoxlaması

Tutisella!, serverə məxsus kodların səhvən klient kompilyasiyasına daxil edilməsi riskini azaltmaq üçün `DependencyCheck` adlı bir asılılıq yoxlama mexanizmindən istifadə edir.

Bu mexanizm Dart mənbə kodlarını AST üzərindən araşdırır.

### AST nədir?

AST, **Abstract Syntax Tree** ifadəsinin qısaltmasıdır. Azərbaycan dilinə Mücərrəd Sintaksis Ağacı kimi tərcümə edilə bilər.

Bir proqramlaşdırma dilində yazılmış mənbə kodunun struktur baxımından təmsil olunmasını təmin edir.

Məsələn, aşağıdakı Dart kodunu nəzərdən keçirək.

```dart
import 'database.dart';

void main() {
  connectDatabase();
}
```

Bu kodun olduqca sadələşdirilmiş bir AST təsviri aşağıdakı kimi düşünülə bilər.

```text
CompilationUnit
├── ImportDirective
│   └── database.dart
└── FunctionDeclaration
    ├── main
    └── MethodInvocation
        └── connectDatabase
```

Tutisella! asılılıq yoxlaması zamanı xüsusilə aşağıdakı Dart direktivlərini araşdırır.

- `import`
- `export`
- `part`
- Şərti idxal və ixraclar

Bu araşdırmadan sonra serverə və klientə aid asılılıq siyahıları yaradılır.

```text
Server asılılıqları
         │
         ├── database.dart
         ├── authentication.dart
         └── book.dart
                   │
                   └── Ortaq asılılıq
                   │
Klient asılılıqları
         │
         ├── book.dart
         ├── home_page.dart
         └── profile_page.dart
```

Tutisella! öz ortaq framework asılılıqlarını və icazə verilən faylları nəzərə alaraq iki asılılıq siyahısını müqayisə edir.

İcazə verilməyən bir toqquşma aşkar edilərsə kompilyasiya əməliyyatı ləğv edilir.

Bundan əlavə, klientdə istifadə oluna bilməyən SDK kitabxanaları da yoxlanılır.

Məsələn, aşağıdakı kitabxana server fayl sisteminə və əməliyyat sistemi resurslarına giriş təmin edə bildiyi üçün klient kodlarında istifadə oluna bilməz.

```dart
import 'dart:io';
```

> Asılılıq yoxlaması təhlükəsizlik baxımından köməkçi bir mexanizmdir. Bir dəyişənin parol və ya API açarı ehtiva etdiyini avtomatik olaraq anlaya bilməz. Həssas məlumatları düzgün mühitdə saxlamaq məsuliyyəti tərtibatçıya aiddir.

[Mənbə kodunu araşdır | DependencyCheck](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/dependency_check.dart)

## 6. SharedFiles ilə ortaq kod istifadə etmək

Bəzi hallarda server və klient tərəfində eyni verilən modellərinə və ya köməkçi funksiyalara ehtiyac duya bilərik.

Məsələn, bir kitabı təmsil edən aşağıdakı Dart sinfini nəzərdən keçirək.

```dart
class Book {
  final String id;
  final String title;
  final String author;

  const Book({
    required this.id,
    required this.title,
    required this.author,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'author': author,
  };

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: json['id'] as String,
      title: json['title'] as String,
      author: json['author'] as String,
    );
  }
}
```

Bu sinfi aşağıdakı yerdə saxladığımızı düşünək.

```text
bin/
├── my_app.dart
├── app.dart
└── shared/
    └── book.dart
```

Həm server, həm də klient tərəfində istifadə edəcəyimiz bu fayla `sharedFiles` vasitəsilə icazə verə bilərik.

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'shared/book.dart',
  ],
);
```

Fayl yolları server giriş faylının yerləşdiyi qovluğa görə qiymətləndirilir.

### Hansı fayllar paylaşıla bilər?

| Fayl məzmunu | Paylaşılması uyğundurmu? |
|---|---|
| Verilən modelləri | Bəli |
| Riyazi hesablamalar | Bəli |
| Tarix formatlama funksiyaları | Bəli |
| Ümumi doğrulama funksiyaları | Bəli |
| Hər kəsə açıq sabit dəyərlər | Bəli |
| Verilənlər bazası bağlantı məlumatları | Xeyr |
| Məxfi API açarları | Xeyr |
| Şifrələmə üçün istifadə olunan gizli açarlar | Xeyr |
| Serverə məxsus kimlik doğrulama xidmətləri | Xeyr |

`sharedFiles` parametri bir faylın ortaq istifadəsinə icazə verir. Faylın daxilindəki məlumatları gizlətmir və ya şifrələmir.

Bir asılılıq xətası ilə qarşılaşdıqda müvafiq faylı birbaşa `sharedFiles` siyahısına əlavə etməzdən əvvəl məzmununu və asılılıqlarını araşdırmalısan.

## 7. Eyni paket iki fərqli mühitdə necə işləyir?

Server və klient tərəfində aşağıdakı paketdən istifadə etdiyimizi fərq etmiş ola bilərsən.

```dart
import 'package:tutisella/tutisella.dart';
```

Bəs eyni paket bir-birindən fərqli iki iş mühitindəki xüsusiyyətləri necə idarə edir?

Tutisella! bunun üçün Dart-ın **Conditional Exports**, yəni şərti ixrac xüsusiyyətindən yararlanır.

Məsələn, mənbə kodunda `Client` sinfi aşağıdakı şəkildə ixrac olunur.

```dart
export 'src/utils/network/client_server.dart'
    if (dart.library.js_interop)
        'src/utils/network/client_web.dart';
```

Kompilyasiya mühitinə görə fərqli fayllar seçilir.

```text
                 Client
                    │
        ┌───────────┴───────────┐
        ▼                       ▼
     Server                  Brauzer
        │                       │
client_server.dart       client_web.dart
```

Brauzer tərəfində `Client.send()` real bir HTTP sorğusu həyata keçirir.

Server tərəfindəki qarşılığı isə bu metodun yalnız brauzerdə istifadə oluna biləcəyini bildirir və `null` qaytarır.

Oxşar yanaşma aşağıdakı strukturlarda da istifadə olunur.

- `Navigator`
- `State`
- `Session`
- `Assets`
- `TutisellaDB`
- Picker sistemləri
- Animasiya sistemləri

Bu mexanizm sayəsində eyni Dart interfeysi üzərindən fərqli iş mühitlərinə uyğun tətbiqlər seçilə bilər.

[Mənbə kodunu araşdır | Tutisella! şərti ixracları](https://github.com/Welverus/Tutisella/blob/main/lib/tutisella.dart)

[Dart | Şərti idxal və ixraclar](https://dart.dev/tools/pub/create-packages#conditionally-importing-and-exporting-library-files)

## 8. İlk səhifə sorğusunda nələr baş verir?

Bir istifadəçinin veb saytımızı ilk dəfə ziyarət etdiyini düşünək.

```text
http://localhost:8884/profile
```

Brauzer müvafiq ünvana bir HTTP sorğusu göndərir.

Server sorğunu qiymətləndirir, uyğun səhifəni tapır və `builder` funksiyasını icra edərək HTML sənədini yaradır.

Bu üsula **Server-Side Rendering (SSR)** adı verilir.

```text
Brauzer
    │
    │ GET /profile
    ▼
Tutisella! Serveri
    │
    ├── handle()
    ├── Səhifə uyğunlaşdırma
    ├── builder(data)
    ├── Block.toHTML()
    └── HTML sənədi
            │
            ▼
        Brauzer
```

Brauzer HTML sənədini aldıqdan sonra daxilindəki JavaScript faylını yükləyir.

```html
<script defer src="/main.js"></script>
```

Real tətbiqdə fayl ünvanına kompilyasiya identifikatoru da əlavə edilə bilər.

JavaScript icra olunduqda Tutisella! klient tərəfindəki başlatma əməliyyatlarını həyata keçirir.

1. HTML sənədi ilə JavaScript çıxışının kompilyasiya identifikatorlarını yoxlayır.
2. Serverin göndərdiyi səhifə məlumatlarını oxuyur.
3. Mövcud səhifənin Block strukturunu yenidən qiymətləndirir.
4. Hadisə dinləyicilərini müvafiq HTML elementlərinə bağlayır.
5. Naviqasiya sistemini başladır.
6. Varsa `pageStarted` funksiyasını icra edir.

Serverdə yaradılmış HTML sənədinin klient tərəfində interaktiv hala gətirilməsi ümumi olaraq **hydration** anlayışı ilə izah olunur.

### Builder funksiyası niyə birdən çox dəfə işləyir?

Aşağıdakı nümunəni araşdıraq.

```dart
Page(
  path: '/',
  builder: (data) {
    print('Sayfa oluşturuluyor.');

    return [
      Block.h1('Ana Sayfa'),
    ];
  },
)
```

Bu funksiya həm server HTML sənədini yaradarkən, həm də klient interfeysi hazırlayarkən işləyə bilər.

Bundan əlavə `setState()` və tətbiqdaxili səhifə keçidləri zamanı yenidən qiymətləndirilə bilər.

Bu səbəbdən `builder` daxilində aşağıdakı kimi yan təsirlərə malik əməliyyatlar həyata keçirməkdən çəkinməlisən.

- Verilənlər bazasına yeni qeyd əlavə etmək.
- Ödəniş əməliyyatı başlatmaq.
- E-poçt göndərmək.
- Davamlı yeni taymerlər yaratmaq.
- Hər qiymətləndirmədə HTTP sorğusu göndərmək.

`builder` funksiyasının əsas məsuliyyəti mövcud məlumatlardan istifadəçi interfeysini yaratmaqdır.

[Mənbə kodunu araşdır | Server tərəfində HTML istehsalı](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart)

[Mənbə kodunu araşdır | Klient başlatma mexanizmi](https://github.com/Welverus/Tutisella/blob/main/lib/client.dart)

[Mənbə kodunu araşdır | Reaktiv klient](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart)

## 9. Serverdən klientə məlumat ötürmək

Serverdə əldə etdiyimiz məlumatları bir səhifəyə ötürmək üçün `Server.getPage()` metodundan yararlana bilərik.

```dart
handle: (request) async {
  if (request.url.path == 'profile') {
    return Server.getPage(
      '/profile',
      data: {
        'username': 'JeaFriday',
        'level': 15,
      },
    );
  }

  return null;
},
```

Ardınca `app.dart` daxilində bu məlumatlardan istifadə edə bilərik.

```dart
Page(
  path: '/profile',
  builder: (data) => [
    Block.h1(data['username']),
    Block.p('Seviye: ${data['level']}'),
  ],
)
```

Bəs bu məlumatlar server və klient arasında necə ötürülür?

Tutisella! səhifəyə verilən `data` obyektini əvvəlcə JSON formatına çevirir.

```dart
final json = jsonEncode(data);
```

Ardınca UTF-8 və Base64 kodlamalarını tətbiq edir.

```dart
final encodedData = base64Encode(
  utf8.encode(json),
);
```

Əldə edilən dəyər HTML sənədinin `head` bölməsinə əlavə olunur.

```html
<meta
  name="tutisella-page-data"
  content="..."
>
```

Klient işə salındıqda bu məlumat oxunur, kodlamalar deşifrə olunur və yenidən bir Dart `Map` obyektinə çevrilir.

```dart
final data = jsonDecode(
  utf8.decode(
    base64Decode(encodedData),
  ),
);
```

Beləliklə server və klient eyni səhifə məlumatları üzərindən interfeysi yarada bilər.

### Base64 təhlükəsizdirmi?

**Base64 bir kodlama üsuludur. Kriptoqrafik məxfilik təmin etmir.**

Brauzerə göndərilən Base64 məlumatları asanlıqla deşifrə oluna bilər.

Aşağıdakı istifadə ciddi bir təhlükəsizlik probleminə səbəb olur.

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': 'JeaFriday',
    'password': 'gizli-parola',
    'privateApiKey': 'gizli-anahtar',
  },
);
```

`builder` daxilində yalnız `username` dəyərini göstərsən belə digər sahələr HTML sənədinə daxil edilir.

Bu səbəbdən yalnız klientin ehtiyac duyduğu sahələri göndərməlisən.

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': user.username,
    'profileImage': user.profileImage,
  },
);
```

Bundan əlavə, göndərilən məlumatların JSON formatına çevrilə bilən olması lazımdır.

## 10. Client.send ilə serverə sorğu göndərmək

İstifadəçinin səhifəni ziyarət etdikdən sonra serverlə yenidən əlaqə qurması lazım gələ bilər.

Məsələn:

- Bir məhsulun stok vəziyyətini sorğulamaq.
- İstifadəçi məlumatlarını yeniləmək.
- Bir kitabı sevimlilərə əlavə etmək.
- İstifadəçi girişini həyata keçirmək.
- Axtarış nəticələrini gətirmək.

Tutisella! bu əməliyyatlar üçün üç əsas metod təqdim edir.

| Metod | İş mühiti | Vəzifəsi |
|---|---|---|
| `Client.send()` | Klient | Serverə JSON məlumatı göndərir. |
| `Server.read()` | Server | HTTP sorğusunu doğrulayır və məlumatı oxuyur. |
| `Server.reply()` | Server | JSON formatında cavab yaradır. |

Əlaqə prosesi aşağıdakı kimi baş verir.

```text
Klient                             Server
   │                                  │
   │ Client.send()                    │
   │─────────────────────────────────►│
   │          HTTP POST               │
   │                                  │
   │                          Server.read()
   │                                  │
   │                          Əməliyyatlar
   │                                  │
   │                         Server.reply()
   │◄─────────────────────────────────│
   │          JSON Cavabı             │
   │                                  │
   ▼                                  ▼
İnterfeysi yenilə
```

### Client.send()

```dart
final result = await Client.send(
  '/api/books/find',
  {
    'id': '42',
  },
);
```

Bu əməliyyat eyni mənbəyə bir HTTP `POST` sorğusu göndərir.

Sorğunun gövdəsi JSON formatındadır.

```json
{
  "id": "42"
}
```

Tutisella! lazımi HTTP başlıqlarını avtomatik olaraq yaradır.

```http
Content-Type: application/json; charset=utf-8
Accept: application/json
X-Tutisella-Request: 1
```

### Server.read()

Serverə çatan sorğu `handle` daxilində oxuna bilər.

```dart
final data = await Server.read(request);

if (data == null) return null;

final id = data['id'];
```

`Server.read()` doğrulama uğursuz olduqda `null` qaytarır. Tutisella! müvafiq xəta cavabını avtomatik olaraq hazırlayır.

### Server.reply()

Serverdə həyata keçirilən əməliyyatın nəticəsini klientə göndərmək üçün istifadə olunur.

```dart
return Server.reply({
  'success': true,
  'title': 'Çalıkuşu',
});
```

Klient tərəfində uğurlu cavab bir `Map<String, dynamic>` olaraq əldə edilir.

```dart
if (result != null) {
  print(result['title']);
}
```

Uğursuz HTTP cavablarında, bağlantı xətalarında və ya etibarsız JSON cavablarında `Client.send()` xətanı qeyd edir və `null` qaytarır.

[Mənbə kodunu araşdır | Client.send](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/client_web.dart)

[Mənbə kodunu araşdır | Server.read və Server.reply](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/server.dart)

## 11. Tətbiqi nümunə: Kitab stok sorğulaması

Bir kitab satışı tətbiqi hazırladığımızı düşünək.

Serverdə bir kitabın adı, nömrəsi və anbarda olan ümumi sayı saxlanılır.

İstifadəçinin kitabın stokda olub-olmadığını öyrənməsini istəyirik. Lakin anbarda neçə ədəd kitab olduğu müəssisəyə məxsus bir məlumatdır.

Bu nümunə üzərindən server və klient arasındakı məlumat paylaşımını araşdıraq.

### Server | my_app.dart

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

const book = (
  id: '42',
  title: 'Çalıkuşu',
  stock: 7,
);

Future<void> main() async {
  await Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
    handle: handleRequest,
  );
}

Future<Response?> handleRequest(Request request) async {
  if (request.url.path.isEmpty) {
    if (request.method != 'GET' &&
        request.method != 'HEAD') {
      return Response(
        405,
        headers: {'Allow': 'GET, HEAD'},
      );
    }

    return Server.getPage(
      '/',
      data: {
        'id': book.id,
        'title': book.title,
      },
    );
  }

  if (request.url.path != 'api/stock') {
    return null;
  }

  final body = await Server.read(request);

  if (body == null) return null;

  final id = body['id'];

  if (id is! String || id.isEmpty) {
    return Server.reply(
      {'error': 'Geçersiz kitap numarası.'},
      statusCode: 400,
    );
  }

  if (id != book.id) {
    return Server.reply(
      {'error': 'Kitap bulunamadı.'},
      statusCode: 404,
    );
  }

  return Server.reply({
    'available': book.stock > 0,
  });
}
```

### Klient | app.dart

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      Block.h1(data['title'] as String),

      Block.button(
        text: 'Stok durumunu öğren',
        onClick: (details) async {
          final result = await Client.send(
            '/api/stock',
            {
              'id': data['id'],
            },
          );

          if (result == null) {
            State('status').setText(
              'Stok bilgisi alınamadı.',
            );

            return;
          }

          State('status').setText(
            result['available'] == true
                ? 'Stokta var.'
                : 'Stokta yok.',
          );
        },
      ),

      Block.p(
        '',
        id: 'status',
      ),
    ],
  ),
];
```

### Məlumat axınını araşdıraq

İstifadəçi ana səhifəni ziyarət etdikdə server aşağıdakı səhifə məlumatlarını göndərir.

```json
{
  "id": "42",
  "title": "Çalıkuşu"
}
```

İstifadəçi stok sorğulama düyməsinə kliklədikdə klient bu məlumatı göndərir.

```json
{
  "id": "42"
}
```

Server öz daxilindəki stok miqdarını qiymətləndirir.

```dart
book.stock > 0
```

Ardınca yalnız əməliyyatın nəticəsini klientə göndərir.

```json
{
  "available": true
}
```

Bu nümunədə serverin malik olduğu məlumatlarla klientin daxil ola bildiyi məlumatlar arasında şüurlu bir ayrım yaratdıq.

| Məlumat | Server | Klient |
|---|---|---|
| Kitab nömrəsi | `42` | `42` |
| Kitab adı | Çalıkuşu | Çalıkuşu |
| Stok miqdarı | `7` | Göndərilmədi |
| Stok vəziyyəti | `true` | `true` |

Real bir tətbiqdə `book` dəyişəninin yerinə verilənlər bazasından alınan bir qeyd istifadə oluna bilər. Əlaqənin əsas prinsipi dəyişməyəcəkdir.

## 12. Məxfi məlumatları necə saxlamalıyıq?

Bir tətbiq hazırlayarkən aşağıdakı kimi məxfi məlumatlara ehtiyac duya bilərsən.

- Verilənlər bazası istifadəçi adı və parolu
- Məxfi API açarları
- E-poçt xidmətlərinin giriş məlumatları
- Ödəniş sistemi açarları
- İmzalama və şifrələmə açarları

Bu məlumatların klient kompilyasiyasına daxil edilməməsi lazımdır.

### Xətalı istifadə

```dart
// app.dart

const apiKey = 'PRIVATE_API_KEY';
```

Bu dəyər klient tərəfindəki bir əməliyyatda istifadə olunursa JavaScript çıxışına daxil edilə bilər.

Dəyişəni məxfi olaraq təyin etmək də bu problemi həll etmir.

```dart
const _apiKey = 'PRIVATE_API_KEY';
```

Dart daxilindəki `_` simvolu kitabxana səviyyəsində giriş məhdudiyyəti təmin edir. Kompilyasiya olunmuş tətbiq daxilindəki bir dəyərin məxfiliyinə zəmanət vermir.

### Server mühit dəyişənlərindən istifadə etmək

Məxfi məlumatları serverin iş mühitindən əldə edə bilərsən.

```dart
// server/configuration.dart

import 'dart:io';

class ServerConfig {
  static String? get apiKey {
    return Platform.environment['PRIVATE_API_KEY'];
  }
}
```

Bu fayldan yalnız server tərəfində istifadə etməlisən.

```dart
// my_app.dart

import 'server/configuration.dart';
```

Bir xidmət çağırışı həyata keçirməzdən əvvəl lazımi konfiqurasiyanı yoxlaya bilərsən.

```dart
final apiKey = ServerConfig.apiKey;

if (apiKey == null || apiKey.isEmpty) {
  return Server.reply(
    {'error': 'Servis kullanılamıyor.'},
    statusCode: 503,
  );
}
```

Klient həyata keçirmək istədiyi əməliyyatı öz serverinə bildirir. Server lazımi məxfi açardan istifadə edərək xarici xidmətlə əlaqə qurur və klientə yalnız paylaşılmalı olan nəticəni göndərir.

```text
Brauzer
    │
    │ Əməliyyat tələbi
    ▼
Tutisella! Serveri
    │
    │ Məxfi API açarı
    ▼
Xarici xidmət
    │
    │ Xidmət cavabı
    ▼
Tutisella! Serveri
    │
    │ Paylaşıla bilən nəticə
    ▼
Brauzer
```

[Dart | Platform.environment](https://api.dart.dev/dart-io/Platform/environment.html)

### Assets qovluğuna diqqət yetir

Tutisella! layihəsindəki `assets` qovluğu brauzerə təqdim olunacaq hər kəsə açıq resursları saxlayır.

```text
assets/
├── images/
├── fonts/
├── docs/
└── config.json
```

Məsələn, `config.json` faylına aşağıdakı ünvan vasitəsilə daxil olmaq mümkündür.

```text
http://localhost:8884/assets/config.json
```

Bu səbəbdən xüsusi konfiqurasiya fayllarını, verilənlər bazası ehtiyat nüsxələrini, `.env` fayllarını və gizli açarları `assets` qovluğunda saxlamamalısan.

Bir faylı yalnız serverdə `Assets.readFile()` və ya `Assets.readJson()` ilə oxuyur olmağın həmin faylı məxfi hala gətirmir.

## 13. Klientdən gələn məlumatlara etibar etmək

Server və klient əlaqəsində mühüm təhlükəsizlik prinsiplərindən biri klientdən gələn bütün məlumatların doğrulanmasıdır.

Bir alış-veriş tətbiqində aşağıdakı sorğunun göndərildiyini düşünək.

```dart
await Client.send(
  '/api/purchase',
  {
    'productId': '42',
    'price': 500,
    'quantity': 1,
  },
);
```

İstifadəçi brauzerdən göndərilən bu sorğunu dəyişdirə bilər.

Qiymət məlumatının düzgünlüyünü yalnız klientin göndərdiyi dəyərə görə qəbul edən bir server xətalı qiymətlərlə əməliyyat həyata keçirə bilər.

Daha uyğun yanaşma klientin almaq istədiyi məhsulu və miqdarı bildirməsidir.

```dart
await Client.send(
  '/api/purchase',
  {
    'productId': '42',
    'quantity': 1,
  },
);
```

Server isə aşağıdakı əməliyyatları özü həyata keçirir.

1. İstifadəçinin kimliyini doğrulayır.
2. Müvafiq məhsulu verilənlər bazasından tapır.
3. Tələb olunan miqdarın etibarlılığını yoxlayır.
4. Cari qiyməti etibarlı məlumat mənbəyindən alır.
5. Stok vəziyyətini yoxlayır.
6. Ümumi məbləği hesablayır.
7. İstifadəçinin əməliyyat səlahiyyətini doğrulayır.
8. Lazımi şərtlər təmin olunduqda əməliyyatı həyata keçirir.

Eyni prinsip istifadəçi rolları və giriş səlahiyyətləri üçün də keçərlidir.

```dart
if (isAdmin) {
  // Yönetim panelini görüntüle
}
```

Bir idarəetmə düyməsinin klient tərəfində gizlədilməsi müvafiq server əməliyyatının səlahiyyətsiz istifadəçilərə bağlandığı anlamına gəlmir.

**Səlahiyyətləndirmə qərarı həmişə server tərəfindən verilməlidir.**

## 14. Tutisella!-nın əlaqə yoxlamaları

Tutisella! daxilində `Client.send()` və `Server.read()` müəyyən əlaqə qaydalarına uyğun işləyir.

| Yoxlama | Susmaya görə davranış |
|---|---|
| HTTP metodu | `POST` |
| Məzmun növü | `application/json` |
| Sorğu gövdəsi | JSON obyekti |
| Klient sorğu ölçüsü həddi | 1 MiB |
| Server oxuma ölçüsü həddi | 1 MiB |
| Klient vaxt aşımı | 20 saniyə |
| Server oxuma vaxt aşımı | 10 saniyə |
| Klient sorğu mənbəyi | Eyni mənbə |
| HTTP yönləndirmələri | `Client.send()` tərəfindən rədd edilir. |

Server tərəfindəki bəzi doğrulama xətaları aşağıdakı HTTP status kodları ilə ifadə olunur.

| HTTP kodu | İzah |
|---|---|
| `400` | Etibarsız JSON və ya verilən strukturu |
| `403` | İcazə verilməyən sorğu mənbəyi və ya əskik sorğu başlığı |
| `404` | Müvafiq əməliyyatın tapılmaması |
| `405` | Dəstəklənməyən HTTP metodu |
| `408` | Sorğu oxuma müddətinin aşılması |
| `413` | Sorğu ölçüsünün həddi aşması |
| `415` | Dəstəklənməyən məzmun növü |
| `500` | Gözlənilməyən server xətası |

Bu yoxlamalar məlumat ötürülməsini tənzimləyir və müəyyən etibarsız sorğuları rədd edir.

Lakin `X-Tutisella-Request` başlığının mövcud olması və ya sorğunun gözlənilən JSON strukturuna malik olması istifadəçinin kimliyini sübut etmir.

Kimlik doğrulama, sessiya idarəetməsi, giriş səlahiyyətləri və tətbiqə məxsus məlumat doğrulama əməliyyatları ayrıca həyata keçirilməlidir.

## 15. Tövsiyə olunan layihə arxitekturası

Tutisella! tətbiqin böyüdükcə server, klient və ortaq kodlarını fərqli qovluqlarda təşkil etmək inkişaf prosesini asanlaşdıracaqdır.

```text
my_app/
│
├── bin/
│   ├── my_app.dart
│   ├── app.dart
│   │
│   ├── server/
│   │   ├── configuration.dart
│   │   ├── database.dart
│   │   ├── handle.dart
│   │   ├── authentication.dart
│   │   └── services/
│   │       ├── book_service.dart
│   │       └── user_service.dart
│   │
│   ├── app/
│   │   ├── pages/
│   │   │   ├── home_page.dart
│   │   │   └── profile_page.dart
│   │   ├── components/
│   │   │   └── book_card.dart
│   │   └── services/
│   │       └── book_client.dart
│   │
│   └── shared/
│       └── models/
│           ├── book.dart
│           └── public_user.dart
│
├── assets/
│   ├── images/
│   ├── fonts/
│   └── docs/
│
├── build/
└── pubspec.yaml
```

Bu qovluq strukturu bir arxitektura tövsiyəsidir. Tutisella! tətbiqin bütün alt qovluqlarını bu şəkildə tənzimləməyini məcburi etmir.

Vacib olan fayllar arasındakı asılılıqların düzgün idarə olunmasıdır.

```text
         Server             Klient
            │                  │
            │                  │
            └───────┬──────────┘
                    ▼
              Ortaq Kodlar
```

Ortaq kodlar həm server, həm də klient tərəfindən istifadə oluna bilər. Klientə aid kodlar serverə məxsus asılılıqları idxal etməməlidir.

## Xülasə

Tutisella! eyni proqramlaşdırma dili ilə həm server, həm də klient tərəfli tətbiqlər hazırlamağını təmin edir. Bununla yanaşı iki iş mühiti arasında açıq bir təhlükəsizlik sərhədi mövcuddur.

Bir Tutisella! tətbiqi hazırlayarkən aşağıdakı prinsipləri mənimsəməlisən.

1. `app.dart` faylının həm serverdə, həm də klientdə istifadə olunduğunu unutma.
2. Serverə məxsus əməliyyatları giriş faylında və ya server modullarında həyata keçir.
3. Klient asılılıqlarına gizli məlumatlar daxil etmə.
4. `sharedFiles` parametrindən yalnız şüurlu şəkildə paylaşacağın fayllar üçün istifadə et.
5. `Server.getPage()` və `Server.reply()` vasitəsilə göndərilən bütün məlumatların istifadəçi tərəfindən oxuna biləcəyini qəbul et.
6. Klientdən gələn məlumatları server tərəfində doğrula.
7. Kimlik doğrulama və səlahiyyətləndirmə qərarlarını serverdə həyata keçir.
8. `assets` qovluğunda yalnız paylaşıla bilən faylları saxla.
9. Həssas məlumatları xəta mesajlarına və ya jurnal qeydlərinə daxil etmə.
10. İstehsalat mühitində klient və server arasındakı əlaqəni HTTPS üzərindən həyata keçir.

## Mənbə kodları

Tutisella!-nın server və klient arxitekturasını daha ətraflı araşdırmaq istəsən aşağıdakı mənbə fayllarından yararlana bilərsən.

| Mənbə | Məsuliyyət |
|---|---|
| [initialize.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/services/initialize.dart) | Serverin başladılması və HTTP sorğularının idarə olunması |
| [compile.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile.dart) | Dart kodlarının JavaScript-ə kompilyasiya olunması |
| [compile_debug.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile_debug.dart) | İnkişaf rejimində yenidən kompilyasiya |
| [dependency_check.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/dependency_check.dart) | AST əsaslı asılılıq yoxlaması |
| [page_renderer.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart) | HTML istehsalı və səhifə məlumatlarının ötürülməsi |
| [client.dart](https://github.com/Welverus/Tutisella/blob/main/lib/client.dart) | Klientin başladılması və jurnal sistemi |
| [reactive_web.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart) | Klient interfeysi və DOM idarəetməsi |
| [server.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/server.dart) | HTTP sorğularının oxunması və cavablandırılması |
| [client_web.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/client_web.dart) | Brauzerdən serverə məlumat göndərilməsi |
| [tutisella.dart](https://github.com/Welverus/Tutisella/blob/main/lib/tutisella.dart) | Platformaya məxsus şərti ixraclar |