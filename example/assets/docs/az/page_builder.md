# Səhifə Quruluşu

Veb tətbiqində istifadəçilər fərqli ünvanları ziyarət edərək fərqli məzmunlara çatırlar. Bir alış-veriş saytının ana səhifəsi, məhsul təfərrüatları, istifadəçi profili və alış-veriş səbəti bu vəziyyətə nümunə olaraq göstərilə bilər.

Tutisella!-da bu səhifələrin hər biri `Page` sinfi ilə təyin olunur. Səhifənin ünvanı, məzmunu, görünüşü, yaşam dövrü və brauzerlə olan qarşılıqlı əlaqələri bu sinif vasitəsilə idarə olunur.

Bu bölmədə `Page` sinfinin quruluşunu, ala biləcəyi parametrləri və səhifələrin necə yaradıldığını araşdıracağıq.

## 1. Bir səhifə təyin etmək

Ən sadə halı ilə bir səhifə aşağıdakı kimi yaradıla bilər.

```dart
Page(
  path: '/',
  builder: (data) {
    return [
      Block.h1('Ana Səhifə'),
      Block.p('Veb saytıma xoş gəlmisiniz.'),
    ];
  },
)
```

`Page` sinfinin məcburi olan tək parametri `path` dəyəridir. Lakin bir məzmun göstərə bilmək üçün `builder` funksiyasını da təyin etməliyik.

Bir səhifəni ayrıca Dart funksiyası daxilində təyin etmək də mümkündür.

```dart
Page homePage() {
  return Page(
    path: '/',
    builder: (data) {
      return [
        .h1('Ana Səhifə'),
        .p('Veb saytıma xoş gəlmisiniz.'),
      ];
    },
  );
}
```

Daha sonra yaratdığımız səhifəni `app.dart` daxilində qeydiyyata ala bilərik.

```dart
List<Page> pages() => [
  homePage(),
];
```

Layihən böyüdükcə hər səhifəni ayrı bir faylda təyin etmək mənbə kodunun oxunaqlılığını və davamlılığını artıracaqdır.

```text
bin/
├── my_app.dart
├── app.dart
└── app/
    └── pages/
        ├── home_page.dart
        ├── about_page.dart
        └── contact_page.dart
```

Bu qovluq quruluşu bir tövsiyədir. Tutisella!, səhifələrini hansı alt qovluqlarda saxlayacağın barədə bir məcburiyyət qoymur.

## 2. Page parametrləri

`Page` sinfi, bir səhifənin fərqli xüsusiyyətlərini idarə edə bilmək üçün müxtəlif parametrlər təqdim edir.

| Parametr | Növ | İzah |
|---|---|---|
| `path` | `String` | Səhifənin ünvanını müəyyən edir. |
| `builder` | `Function` | Səhifənin interfeysini yaradır. |
| `decoration` | `Decoration?` | Səhifə gövdəsinin CSS xüsusiyyətlərini müəyyən edir. |
| `theme` | `TutisellaTheme?` | Səhifənin ümumi temasını müəyyən edir. |
| `isDarkTheme` | `bool?` | Tünd tema ilə bağlı brauzer bildirişlərini idarə edir. |
| `seo` | `Seo?` | Səhifəyə xas SEO məlumatlarını təyin edir. |
| `imports` | `List<Import>?` | Səhifəyə xarici resurslar əlavə edir. |
| `pageStarted` | `Function?` | Səhifə müştəri tərəfində başladıldıqda işləyir. |
| `pageClosed` | `Function?` | Tətbiqdaxili səhifə keçidində mövcud səhifə bağlandıqda işləyir. |
| `exportStatic` | `bool?` | Səhifənin statik olaraq ixrac edilməsini təmin edir. |
| `cacheEnabled` | `bool` | Səhifə keşini aktivləşdirir. |
| `cacheDuration` | `Duration` | Səhifənin keşdə saxlanıla biləcəyi müddəti müəyyən edir. |
| `preloadEnabled` | `bool` | Səhifənin əvvəlcədən yüklənə bilməsini təmin edir. |
| `windowEvents` | `Map<String, EventCallback>` | Brauzer pəncərəsinə aid hadisələri təyin edir. |
| `documentEvents` | `Map<String, EventCallback>` | HTML sənədinə aid hadisələri təyin edir. |

Bu parametrlərə əlavə olaraq çox sayda brauzer hadisəsi birbaşa `Page` sinfi üzərindən təyin edilə bilər.

Sinfin bütün parametrlərini və standart dəyərlərini [Page mənbə kodundan](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page.dart) araşdıra bilərsən.

## 3. Path və səhifə ünvanları

`path`, bir səhifənin hansı URL yolu üzərindən əlçatan olduğunu müəyyən edir.

```dart
Page(
  path: '/about',
  builder: (data) => [
    .h1('Haqqımızda'),
  ],
)
```

Bu səhifəyə inkişaf mühitində `http://localhost:8884/about` ünvanından daxil olmaq mümkündür.

Birdən çox səhifə təyin edək.

```dart
List<Page> pages() => [
  Page(
    path: '/',
    builder: (_) => [
      .h1('Ana Səhifə'),
    ],
  ),
  Page(
    path: '/about',
    builder: (_) => [
      .h1('Haqqımızda'),
    ],
  ),
  Page(
    path: '/contact',
    builder: (_) => [
      .h1('Əlaqə'),
    ],
  ),
];
```

Tutisella!, gələn sorğunun ünvanını qeydiyyatda olan səhifələrlə müqayisə edərək hansı səhifənin yaradılacağını müəyyən edir.

| Sorğu ünvanı | Göstəriləcək səhifə |
|---|---|
| `/` | Ana Səhifə |
| `/about` | Haqqımızda |
| `/contact` | Əlaqə |
| `/example` | 404 Səhifə tapılmadı |

Səhifə ünvanlarını təyin edərkən böyük və kiçik hərf istifadəsinə, həmçinin ünvanın sonunda olan `/` simvoluna diqqət yetir. Mövcud yönləndirmə sistemində `/about` və `/about/` fərqli ünvanlar kimi qiymətləndirilir.

### Dinamik səhifə ünvanları

Bir kitab satışı tətbiqində minlərlə fərqli kitab olduğunu düşünək. Hər kitab üçün ayrı bir `Page` təyin etmək əvəzinə dəyişən bir ünvan istifadə edə bilərik.

```dart
Page(
  path: '/books/:id',
  builder: (data) {
    final id = data['routeParams']['id'] as String;

    return [
      .h1('Kitab Təfərrüatları'),
      .p('Kitab nömrəsi: $id'),
    ];
  },
)
```

Ünvan daxilindəki `:id` ifadəsi dinamik bir parametr təyin edir.

| Ziyarət edilən ünvan | `id` dəyəri |
|---|---|
| `/books/1` | `1` |
| `/books/42` | `42` |
| `/books/abc` | `abc` |

Dinamik ünvan parametrləri `String` növündə ötürülür. Rəqəmsal bir dəyər gözləyirsənsə, çevirmə və doğrulama əməliyyatlarını özün yerinə yetirməlisən.

```dart
final id = int.tryParse(data['routeParams']['id']);
```

Birdən çox dinamik parametr də təyin edə bilərsən.

```dart
Page(
  path: '/categories/:category/books/:id',
  builder: (data) {
    final params = data['routeParams'];

    return [
      .h1('Kateqoriya: ${params['category']}'),
      .p('Kitab: ${params['id']}'),
    ];
  },
)
```

`/categories/history/books/25` ünvanı ziyarət edildikdə `routeParams` aşağıdakı məlumatı ehtiva edir.

```json
{
  "category": "history",
  "id": "25"
}
```

Tutisella! əvvəlcə sabit ünvanları, sonra isə dinamik ünvanları qiymətləndirir. Beləliklə, `/books/new` və `/books/:id` birlikdə təyin edildikdə `/books/new` ünvanına edilən sorğu sabit səhifə ilə uyğunlaşır.

Bu əməliyyatlar `Page` sinfindəki `isDynamic`, `matchPath()` və `find()` metodları tərəfindən yerinə yetirilir.

[Mənbə kodu araşdır | Səhifə uyğunlaşdırma alqoritmi](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/page.dart#L144-L186)

## 4. Builder funksiyası

`builder`, səhifənin istifadəçiyə göstəriləcək məzmununu yaradan funksiyadır.

Mənbə kodundakı tərifi belədir.

```dart
final List<Block> Function(Map<String, dynamic> data)? builder;
```

Bu tərifdən üç mühüm nəticə çıxara bilərik.

- `builder`, parametr olaraq bir `Map<String, dynamic>` qəbul edir.
- Geri bir `List<Block>` qaytarır.
- Sinxron işləyən bir funksiyadır.

Builder daxilində Dart-ın şərt ifadələrindən, dövrlərindən, dəyişənlərindən və funksiyalarından istifadə edə bilərsən.

```dart
Page(
  path: '/books',
  builder: (data) {
    final books = [
      'Çalıkuşu',
      'Kürk Mantolu Madonna',
      'İnce Memed',
    ];

    return [
      .h1('Kitabxanam'),

      if (books.isEmpty)
        .p('Hələ ki bir kitab yoxdur.'),

      for (final book in books)
        .p(book),
    ];
  },
)
```

Bu nümunədə Dart-ın kolleksiyalar daxilində istifadə oluna bilən `if` və `for` ifadələrindən yararlandıq.

Siyahıya yeni bir kitab əlavə etdikdə və interfeys yenidən qiymətləndirildikdə yeni kitab da avtomatik olaraq məzmunda yer alacaqdır.

Bu dil xüsusiyyətləri haqqında daha ətraflı məlumat üçün [Dart Collections](https://dart.dev/language/collections) sənədini araşdıra bilərsən.

### Builder nə vaxt işləyir?

`builder` funksiyası tətbiqin işləmə müddəti ərzində birdən çox dəfə çağırıla bilər.

Məsələn:

- Server ilk HTML sənədini yaradarkən,
- Brauzer müştəri tərəfindəki interfeysi hazırlayarkən,
- `setState()` çağırıldıqda,
- Səhifənin istifadə etdiyi ekran məlumatları dəyişdikdə,
- Tətbiqdaxili bir səhifə keçidi baş verdikdə.

Bu səbəbdən `builder` daxilində hər çağırıldıqda təkrarlanmasını istəmədiyin əməliyyatları yerinə yetirməkdən çəkinməlisən.

Aşağıdakı istifadə buna bir nümunədir.

```dart
builder: (data) {
  Client.send('/api/visit', {});

  return [
    .h1('Ana Səhifə'),
  ];
},
```

Bu yanaşma, interfeys yenidən yaradıldıqca eyni HTTP sorğusunun təkrarlanmasına səbəb ola bilər.

Birdəfəlik müştəri əməliyyatları üçün `pageStarted`, istifadəçi tərəfindən başladılan əməliyyatlar üçün isə müvafiq hadisə funksiyaları seçilə bilər.

## 5. Builder daxilindəki data parametri

`builder` funksiyasına ötürülən `data`, səhifənin yaradılması zamanı ehtiyac duyulan məlumatları daşıyır.

Bu məlumatlar server tərəfindən müəyyən edilə bilər.

Məsələn, serverin aşağıdakı cavabı yaratdığını fərz edək.

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': 'JeaFriday',
    'age': 25,
    'isPremium': true,
  },
);
```

Bu məlumatları səhifə daxilində birbaşa istifadə edə bilərik.

```dart
Page(
  path: '/profile',
  builder: (data) {
    final username = data['username'] as String? ?? 'Qonaq';
    final age = data['age'] as int?;
    final isPremium = data['isPremium'] == true;

    return [
      .h1(username),

      if (age != null)
        .p('Yaş: $age'),

      if (isPremium)
        .strong('Premium üzv'),
    ];
  },
)
```

`Server.getPage()` serverin `handle` funksiyası daxilində istifadə edilməli və verilən ünvan sorğu ünvanı ilə uyğunlaşmalıdır.

Ötürülən məlumatların JSON formatına çevrilə bilən olması lazımdır.

### Məlumatlar brauzerə necə ötürülür?

Tutisella!, serverdən gələn səhifə məlumatlarını JSON formatına çevirir. Daha sonra UTF-8 və Base64 istifadə edərək HTML sənədindəki bir `meta` elementinə yerləşdirir.

```html
<meta name="tutisella-page-data" content="...">
```

Müştəri tərəfindəki JavaScript kodu bu məlumatı oxuyaraq yenidən Dart obyektlərinə çevirir. Beləliklə, server və müştəri eyni başlanğıc məlumatlarından istifadə edə bilir.

**Təhlükəsizlik baxımından vacib:** Base64 bir kodlaşdırma üsuludur və məxfilik təmin etmir. `data` daxilinə əlavə etdiyin bütün məlumatlar brauzer tərəfindən oxuna bilər. İnterfeysdə göstərmədiyin bir dəyər də HTML mənbəyində mövcud ola bilər.

Bu səbəbdən şifrələri, özəl API açarlarını və yalnız serverdə qalmalı olan məlumatları `data` daxilinə əlavə etməməlisən.

Əlaqəli tətbiqlər:

- [Server tərəfində səhifə məlumatlarının hazırlanması](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart)
- [Müştəri tərəfində səhifə məlumatlarının oxunması](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart)

## 6. Səhifənin görünüşünü konfiqurasiya etmək

Tutisella! bir səhifənin görünüşünü idarə edə bilmək üçün `decoration` və `theme` parametrlərini təqdim edir.

### Decoration

Səhifəyə verilən `Decoration`, HTML sənədindəki `body` elementinin stil xüsusiyyətlərini müəyyən edir.

```dart
Page(
  path: '/',
  decoration: Decoration(
    display: .flex,
    flexDirection: .column,
    alignItems: .center,
    justifyContent: .center,
    minHeight: .vh(100),
    backgroundColor: Color(0x171717),
    scrollBar: ScrollBar(visible: false),
  ),
  builder: (_) => [
    .h1('Salam Dünya!'),
    .p('Səhifənin mərkəzindəyəm.'),
  ],
)
```

Bu nümunədə səhifənin birbaşa altındakı komponentlər üfüqi və şaquli olaraq mərkəzləşdirilmişdir.

### Theme

`TutisellaTheme`, səhifə daxilində istifadə olunan komponentlərin ümumi görünüşünü müəyyən edir.

```dart
final theme = TutisellaTheme(
  background: Color(0x0A0A0A),
  primary: Colors.turquoise,
  surface: Color(0x171717),
  textColor: Color(0xFAFAFA),
  secondaryTextColor: Color(0xA1A1A1),
  colorScheme: .dark,
);
```

Yaratdığımız temanı birdən çox səhifədə istifadə edə bilərik.

```dart
Page(
  path: '/',
  theme: theme,
  builder: (_) => [
    .h1('Ana Səhifə'),
  ],
)
```

`isDarkTheme` parametrinin standart dəyəri `true` olaraq müəyyən edilmişdir. Bu parametr brauzerə tünd rəng rejimi ilə bağlı metadata məlumatlarının göndərilməsini idarə edir. Tema rəngləri isə `TutisellaTheme` üzərindən konfiqurasiya olunur.

[Mənbə kodu araşdır | TutisellaTheme](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/theme.dart)

## 7. Xarici resurslar və SEO

### Imports

Bir səhifə daxilində xarici şriftlər, CSS faylları və ya JavaScript kitabxanaları istifadə etmək istəyə bilərsən.

Bu resurslar `imports` parametri ilə təyin edilə bilər.

```dart
Page(
  path: '/',
  imports: [
    Import.googleFont('Ubuntu Mono'),
    Import.css('/assets/styles.css'),
    Import.js('/assets/script.js'),
  ],
  builder: (_) => [
    .h1('Ana Səhifə'),
  ],
)
```

Tutisella!, təyin edilmiş resursları HTML sənədinin `head` bölməsinə əlavə edir.

Dəstəklənən resurs növləri arasında `googleFont`, `localFont`, `css`, `js` və `favicon` yer alır.

[Mənbə kodu araşdır | Import](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/assets/import.dart)

### SEO

Hər səhifə özünə xas axtarış motoru və sosial media məlumatlarına sahib ola bilər.

```dart
Page(
  path: '/about',
  seo: const Seo(
    title: 'Haqqımızda',
    description: 'Komandamız və işlərimiz haqqında məlumatlar.',
    language: 'az',
    keywords: [
      'Tutisella',
      'Dart',
      'Veb inkişaf',
    ],
    includeInSitemap: true,
  ),
  builder: (_) => [
    .h1('Haqqımızda'),
  ],
)
```

Tutisella!, `Tutisella().init()` daxilində təyin olunan ümumi SEO tənzimləmələrini səhifəyə xas tənzimləmələrlə birləşdirir.

Beləliklə, bütün səhifələrdə ortaq olan məlumatları hər dəfə yenidən təyin etməyinə ehtiyac qalmır.

[Mənbə kodu araşdır | Seo](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/seo.dart)

## 8. Səhifə yaşam dövrü

Bir səhifənin göstərilməyə başlaması və istifadəçi başqa bir səhifəyə keçdikdə mövcud səhifənin bağlanması, tətbiqin idarə etməli olduğu iki mühüm mərhələdir.

Tutisella! bu əməliyyatlar üçün `pageStarted` və `pageClosed` funksiyalarını təqdim edir.

```dart
Page(
  path: '/profile',

  pageStarted: () {
    print('Profil səhifəsi başladıldı.');
  },

  pageClosed: () {
    print('Profil səhifəsindən çıxıldı.');
  },

  builder: (_) => [
    .h1('Profil'),
  ],
)
```

### pageStarted

Səhifənin müştəri tərəfindəki interfeysi hazırlandıqdan sonra işə salınır.

Aşağıdakı əməliyyatlar üçün istifadə oluna bilər.

- HTTP sorğuları göndərmək.
- Yerli verilənlər bazasından məlumat oxumaq.
- Animasiya başlatmaq.
- Taymer yaratmaq.
- Müəyyən bir komponentin vəziyyətini yeniləmək.

```dart
Page(
  path: '/profile',

  pageStarted: () async {
    final result = await Client.send('/api/profile', {});

    if (result == null) {
      State('username').setText('Məlumatlar alına bilmədi.');
      return;
    }

    State('username').setText(
      result['username'] as String? ?? 'Qonaq',
    );
  },

  builder: (_) => [
    .h1('Profil'),
    .p('Yüklənir...', id: 'username'),
  ],
)
```

Bu nümunədə səhifə ilk yaradıldıqda istifadəçiyə yükləmə mətni göstərilir. Server cavabı alındıqda müvafiq komponentin məzmunu yenilənir.

### pageClosed

Tutisella!-nın idarə etdiyi tətbiqdaxili səhifə keçidlərində, mövcud səhifədən ayrılarkən işə salınır.

Xüsusilə yaratdığın resursları azad etmək üçün faydalıdır.

```dart
import 'dart:async';
import 'package:tutisella/tutisella.dart';

Timer? timer;

Page clockPage() {
  return Page(
    path: '/clock',

    pageStarted: () {
      timer = Timer.periodic(
        const Duration(seconds: 1),
        (_) {
          State('clock').setText(
            DateTime.now().toString(),
          );
        },
      );
    },

    pageClosed: () {
      timer?.cancel();
      timer = null;
    },

    builder: (_) => [
      .h1('Saat'),
      .p('Hazırlanır...', id: 'clock'),
    ],
  );
}
```

İstifadəçi başqa bir səhifəyə keçdikdə taymer dayandırılır. Beləliklə, artıq göstərilməyən bir səhifə üçün lazımsız əməliyyatların yerinə yetirilməsinə davam edilmir.

Brauzer vərəqinin bağlanması və ya səhifənin tamamilə yenidən yüklənməsi zamanı `pageClosed` funksiyasının işləyəcəyinə zəmanət verilmir. Kritik məlumat qeydlərini yalnız bu funksiyaya bağlamamalısan.

## 9. Səhifə hadisələri

Yaşam dövrü funksiyaları ilə yanaşı brauzerin yaratdığı hadisələri də birbaşa dinləyə bilərsən.

```dart
Page(
  path: '/',

  onResize: (details) {
    print('Ekran genişliyi: ${Page.info.width}');
  },

  onOnline: (details) {
    print('İnternet bağlantısı bərpa olundu.');
  },

  onOffline: (details) {
    print('İnternet bağlantısı kəsildi.');
  },

  builder: (_) => [
    .h1('Ana Səhifə'),
  ],
)
```

Tez-tez istifadə olunan səhifə hadisələri bunlardır.

| Hadisə | Baş vermə şərti |
|---|---|
| `onLoad` | Səhifənin və əlaqəli resursların yüklənməsi tamamlandıqda |
| `onResize` | Brauzer pəncərəsinin ölçüsü dəyişdikdə |
| `onScroll` | Sənəd sürüşdürüldükdə |
| `onFocus` | Brauzer pəncərəsi fokus qazandıqda |
| `onBlur` | Brauzer pəncərəsi fokusunu itirdikdə |
| `onOnline` | Brauzer onlayn vəziyyətə keçdikdə |
| `onOffline` | Brauzer oflayn vəziyyətə keçdikdə |
| `onVisibilityChange` | Sənədin görünürlük vəziyyəti dəyişdikdə |
| `onHashChange` | URL daxilindəki fraqment dəyişdikdə |
| `onPopState` | Brauzer tarixçəsindəki aktiv qeyd dəyişdikdə |
| `onBeforeUnload` | Sənəd bağlanmaq və ya yenidən yüklənmək üzrə olduqda |

Daha xüsusi hadisə tərifləri üçün `windowEvents` və `documentEvents` parametrlərindən yararlana bilərsən.

Brauzer hadisələrinin işləmə prinsipləri haqqında ətraflı məlumata [MDN Web Events](https://developer.mozilla.org/en-US/docs/Web/Events) sənədindən çata bilərsən.

## 10. Page.info ilə səhifə məlumatlarına çatmaq

`Page.info`, mövcud səhifə və iş mühiti haqqında məlumat təmin edən statik bir xüsusiyyətdir.

Bu xüsusiyyətə çatmaq üçün yeni bir `Page` obyekti yaratmağına ehtiyac yoxdur.

```dart
final info = Page.info;
```

Məsələn, səhifənin məzmununu istifadəçinin ekran genişliyinə görə dəyişdirə bilərik.

```dart
Page(
  path: '/',
  builder: (data) {
    final info = Page.info;

    return [
      .h1('Ana Səhifə'),

      if (info.isMobile)
        .p('Mobil görünüş'),

      if (info.isTablet)
        .p('Planşet görünüşü'),

      if (info.isDesktop)
        .p('Masaüstü görünüşü'),
    ];
  },
)
```

Tutisella!, `builder` daxilində oxunan ekran məlumatlarını izləyir. Müvafiq dəyərlərdən biri dəyişdikdə interfeysin yenidən qiymətləndirilməsini təmin edir.

| Xüsusiyyət | İzah |
|---|---|
| `width`, `height` | Brauzerin görünüş sahəsi ölçüləri |
| `screenWidth`, `screenHeight` | Ekran ölçüləri |
| `isMobile` | Genişlik 768 pikseldən kiçikdirsə |
| `isTablet` | Genişlik 768 ilə 1024 piksel arasındadırsa |
| `isDesktop` | Genişlik ən azı 1024 pikseldirsə |
| `isBrowser` | Kod brauzer mühitində işləyirsə |
| `isDebugMode` | İnkişaf rejimi aktivdirsə |
| `isStatic` | Statik olaraq yaradılmış bir səhifədədirsə |
| `path` | Mövcud səhifənin ünvan yolu |
| `queryParameters` | URL sorğu parametrləri |
| `seo` | Mövcud səhifənin SEO məlumatları |

Server tərəfində istifadəçinin həqiqi ekran ölçüləri hələ məlum olmadığı üçün standart olaraq 1024×768 dəyərləri istifadə olunur. Brauzer işləməyə başladıqda həqiqi ölçülər əldə edilir.

`Page.info` platformaya görə fərqli tətbiqlərdən istifadə edir.

- [PageInfo sinfi](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page_info.dart)
- [Server tətbiqi](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page_info_server.dart)
- [Brauzer tətbiqi](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page_info_web.dart)

## 11. Keş və əvvəlcədən yükləmə

Tutisella!, səhifələr arasındakı keçidləri sürətləndirmək məqsədilə istəyə bağlı bir keş sistemi təqdim edir.

```dart
Page(
  path: '/about',
  cacheEnabled: true,
  preloadEnabled: true,
  cacheDuration: const Duration(minutes: 10),
  builder: (_) => [
    .h1('Haqqımızda'),
  ],
)
```

Bu xüsusiyyətlərin standart dəyərləri belədir.

| Parametr | Standart dəyər |
|---|---|
| `cacheEnabled` | `false` |
| `preloadEnabled` | `false` |
| `cacheDuration` | 5 dəqiqə |

### Keş

Keş aktivləşdirildikdə Tutisella!, uyğun səhifə cavablarını müştəri yaddaşında saxlaya bilər.

Server tərəfində yaradılan səhifələr üçün `ETag` və `If-None-Match` mexanizmlərindən yararlanılır. Məzmun dəyişməyibsə, server `304 Not Modified` cavabı qaytara bilər.

Beləliklə, eyni HTML məzmununun təkrar ötürülməsinin qarşısı alına bilər.

### Əvvəlcədən yükləmə

İstifadəçinin ziyarət etməsi ehtimal olunan bir səhifəni əvvəlcədən yükləmək üçün aşağıdakı metoddan istifadə etmək olar.

```dart
Navigator.preloadPage('/about');
```

Əvvəlcədən yükləmənin işləməsi üçün hədəf səhifənin həm `cacheEnabled`, həm də `preloadEnabled` xüsusiyyətlərinin aktiv olması lazımdır.

Sessiya sistemindən istifadə edən səhifələr, istifadəçiyə xas məlumatların qorunması məqsədilə keşə alınmır.

Bu mexanizmin təfərrüatlarını aşağıdakı mənbələrdən araşdıra bilərsən.

- [Tutisella! Navigator](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigator_web.dart)
- [Server keş cavabları](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigation_response.dart)
- [MDN | HTTP Caching](https://developer.mozilla.org/en-US/docs/Web/HTTP/Guides/Caching)

## 12. Statik səhifələr

Məzmunu tez-tez dəyişməyən və hər ziyarətçi üçün eyni şəkildə yaradıla bilən səhifələr statik olaraq ixrac edilə bilər.

```dart
Page(
  path: '/about',
  exportStatic: true,
  builder: (_) => [
    .h1('Haqqımızda'),
    .p('Komandamız haqqında məlumatlar.'),
  ],
)
```

İstehsal yığımı zamanı bu səhifə aşağıdakı yerə ixrac edilir.

```text
build/static/about/index.html
```

Statik olaraq yaradılan səhifələr də JavaScript üzərindən istifadəçi qarşılıqlı əlaqələrini dəstəkləyə bilər. Lakin server tərəfində yerinə yetirilən əməliyyatlar üçün ayrıca işləyən bir serverə ehtiyac duyulur.

`/products/:id` kimi dinamik ünvanlar birbaşa statik olaraq ixrac edilə bilməz. Statik ixrac zamanı səhifənin ünvanının əvvəlcədən müəyyən edilmiş olması lazımdır.

[Mənbə kodu araşdır | StaticExport](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/static_export.dart)

## 13. Səhifə tapılmadıqda nə baş verir?

Tutisella!, ziyarət edilən ünvanla uyğunlaşan bir səhifə tapmadıqda standart bir 404 səhifəsi yaradır.

Öz xəta səhifəni dizayn etmək üçün `/404` ünvanına sahib bir Page təyin edə bilərsən.

```dart
Page notFoundPage() {
  return Page(
    path: '/404',
    seo: const Seo(
      title: 'Səhifə tapılmadı',
      noIndex: true,
    ),
    builder: (_) => [
      .column(
        mainAlignment: .center,
        crossAlignment: .center,
        gap: .px(12),
        decoration: Decoration(
          minHeight: .vh(100),
        ),
        contents: [
          .h1('404'),
          .p('Axtardığınız səhifə tapılmadı.'),
          .link('/', text: 'Ana səhifəyə qayıt'),
        ],
      ),
    ],
  );
}
```

Bu səhifəni digər səhifələrin kimi `pages()` funksiyasına əlavə etməyin kifayətdir.

```dart
List<Page> pages() => [
  homePage(),
  aboutPage(),
  notFoundPage(),
];
```

Tutisella!, uyğunlaşmayan ünvanlar üçün bu səhifədən istifadə edir və HTTP status kodunu `404` olaraq təyin edir.

Dinamik ünvanlarda isə mühüm bir təfərrüat var. `/books/:id` marşrutu təyin edildikdə `/books/999` ünvanı etibarlı bir marşrut uyğunlaşmasıdır. Lakin məlumat mənbəyində 999 nömrəli bir kitabın olub-olmadığını freymvork öz-özünə bilə bilməz.

Bu cür hallarda qeydin mövcudluğunu server tərəfində yoxlamaq və uyğun HTTP cavabını yaratmaq tətbiqin məsuliyyətindədir.