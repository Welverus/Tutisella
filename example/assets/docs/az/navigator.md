# Navigator ilə Naviqasiya!

Bir veb tətbiqində istifadəçilərin müxtəlif səhifələr arasında hərəkət edə bilməsi lazımdır. Bir məhsulun detallarını görüntüləmək, daxil olduqdan sonra istifadəçi panelinə keçmək və ya əvvəllər ziyarət edilmiş bir səhifəyə geri dönmək bu əməliyyatlara nümunə kimi göstərilə bilər.

Tutisella! daxilində səhifələr arasındakı keçidləri `Navigator` sinfi ilə idarə edə bilərik.

`Navigator`, səhifə keçidləri ilə yanaşı brauzer tarixçəsinin idarə olunması, səhifələrin əvvəlcədən yüklənməsi, keşlənməsi və sürüşdürmə mövqelərinin qorunması kimi əməliyyatları da öz üzərinə götürür.

## 1. Navigator nədir?

`Navigator`, Tutisella!-nın müştəri tərəfində işləyən naviqasiya sinfidir.

Bütün metodları statik olaraq təyin edildiyi üçün bir `Navigator` obyekti yaratmağına ehtiyac yoxdur.

```dart
Navigator.goPage('/about');
```

Bu ifadə istifadəçinin `/about` ünvanına getməsini təmin edir.

Məsələn, bir düyməyə klikləndikdə profil səhifəsini aça bilərik.

```dart
Block.button(
  text: 'Profilimi göstər',
  onClick: (details) {
    Navigator.goPage('/profile');
  },
)
```

Tutisella!, uyğun şərtlərdə mövcud HTML sənədini tamamilə yenidən yükləmədən hədəf səhifəni yarada bilər. Beləliklə, müstəqil ünvanlara malik səhifələr arasında SPA (Single Page Application) bənzəri bir naviqasiya təcrübəsi təqdim edir.

> `Navigator` brauzer mühitində işləyir. Server tərəfində həyata keçiriləcək HTTP yönləndirmələri üçün `handle` və `Response` siniflərindən istifadə etməlisən.

[Mənbə koduna bax | Navigator sinfi](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigator_web.dart)

## 2. Navigator metodları və xüsusiyyətləri

`Navigator` sinfinin təqdim etdiyi bütün ümumi metodlar və xüsusiyyətlər aşağıdakı cədvəldə yer alır.

| Metod və ya xüsusiyyət | Qaytarma növü | Vəzifəsi |
|---|---|---|
| `goPage(path)` | `Future<bool>` | Göstərilən ünvana gedir. |
| `replacePage(path)` | `Future<bool>` | Mövcud tarixçə qeydini dəyişdirərək başqa bir səhifəyə keçir. |
| `backPage()` | `void` | Brauzer tarixçəsində geri gedir. |
| `forwardPage()` | `void` | Brauzer tarixçəsində irəli gedir. |
| `reloadPage()` | `Future<bool>` | Mövcud səhifəni aktual məzmunu ilə yenidən yükləyir. |
| `preloadPage(path)` | `Future<bool>` | Hədəf səhifəni əvvəlcədən yükləməyə çalışır. |
| `clearPageCache()` | `void` | Səhifə keşini təmizləyir. |
| `isNavigating` | `bool` | Davam edən tətbiqdaxili naviqasiya sorğusunun olub-olmadığını bildirir. |
| `cacheCount` | `int` | Keşdə olan etibarlı səhifələrin sayını verir. |

## 3. GoPage ilə səhifə dəyişdirmək

`goPage()` metodu göstərilən ünvana keçid etmək üçün istifadə olunur.

İki fərqli səhifədən ibarət sadə bir tətbiq hazırlayaq.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      Block.h1('Ana Səhifə'),

      Block.button(
        text: 'Haqqımızda',
        onClick: (details) {
          Navigator.goPage('/about');
        },
      ),
    ],
  ),

  Page(
    path: '/about',
    builder: (data) => [
      Block.h1('Haqqımızda'),

      Block.button(
        text: 'Ana səhifəyə qayıt',
        onClick: (details) {
          Navigator.goPage('/');
        },
      ),
    ],
  ),
];
```

İstifadəçi Haqqımızda düyməsinə kliklədikdə brauzerin ünvanı `/about` olaraq dəyişir və müvafiq səhifənin məzmunu göstərilir.

### Asinxron istifadəsi

`goPage()` metodu geriyə bir `Future<bool>` qaytarır.

```dart
Block.button(
  text: 'Profilimə get',
  onClick: (details) async {
    final result = await Navigator.goPage('/profile');

    if (!result) {
      print('Səhifə keçidi yerinə yetirilə bilmədi.');
    }
  },
)
```

Keçid sorğusu ləğv edildikdə və ya emal olunmadıqda `false` dəyəri qayıda bilər.

`true` dəyəri naviqasiya əməliyyatının yerinə yetirildiyini və ya brauzerin standart naviqasiya mexanizminə ötürüldüyünü bildirir. Hədəf serverin mütləq uğurlu bir HTTP cavabı verdiyinə zəmanət vermir.

### Xarici ünvanlara getmək

`goPage()` fərqli bir internet saytına getmək üçün də istifadə edilə bilər.

```dart
Navigator.goPage(
  'https://github.com/Welverus/Tutisella',
);
```

Xarici HTTP və HTTPS ünvanlarında brauzerin standart naviqasiya mexanizmi istifadə olunur.

## 4. ReplacePage və brauzer tarixçəsi

`goPage()` və `replacePage()` metodları arasındakı əsas fərq brauzer tarixçəsini necə idarə etmələridir.

Bir istifadəçinin ardıcıl olaraq aşağıdakı səhifələri ziyarət etdiyini düşünək.

```text
Ana Səhifə → Daxil Ol → İstifadəçi Paneli
```

İstifadəçi uğurlu şəkildə daxil olduqdan sonra aşağıdakı əməliyyatı yerinə yetirsək:

```dart
Navigator.goPage('/dashboard');
```

Brauzer tarixçəsi bu şəkildə olacaq.

```text
/
└── /login
    └── /dashboard
```

İstifadəçi brauzerin geri düyməsinə basdıqda `/login` ünvanına qayıdacaq.

Lakin daxil olma əməliyyatından sonra aşağıdakı metoddan istifadə edə bilərik.

```dart
Navigator.replacePage('/dashboard');
```

Bu halda mövcud `/login` qeydi `/dashboard` ilə əvəz olunur.

```text
/
└── /dashboard
```

İstifadəçi geri düyməsinə basdıqda ana səhifəyə qayıdır.

| İstifadə | Brauzer tarixçəsindəki davranış |
|---|---|
| `goPage('/profile')` | Fərqli bir ünvana keçərkən yeni bir qeyd yaradır. |
| `replacePage('/profile')` | Mövcud qeydi dəyişdirir. |

`replacePage()` xüsusilə aşağıdakı hallarda faydalıdır.

- Uğurlu bir daxil olma əməliyyatından sonra istifadəçi panelinə keçmək.
- Qeydiyyat əməliyyatı tamamlandıqdan sonra profil səhifəsini açmaq.
- Müvəqqəti bir yükləmə ekranından ayrılmaq.
- Axtarış filtrləri dəyişdikdə lazımsız tarixçə qeydlərinin yaranmasının qarşısını almaq.

Bu əməliyyatlar brauzerin History API mexanizmi vasitəsilə həyata keçirilir.

- [MDN | History.pushState](https://developer.mozilla.org/en-US/docs/Web/API/History/pushState)
- [MDN | History.replaceState](https://developer.mozilla.org/en-US/docs/Web/API/History/replaceState)

## 5. Brauzer tarixçəsində hərəkət etmək

### BackPage

Brauzer tarixçəsindəki əvvəlki qeydə qayıtmaq üçün istifadə olunur.

```dart
Block.button(
  text: 'Geri qayıt',
  onClick: (details) {
    Navigator.backPage();
  },
)
```

### ForwardPage

Brauzer tarixçəsindəki irəli qeydə getmək üçün istifadə olunur.

```dart
Block.button(
  text: 'İrəli get',
  onClick: (details) {
    Navigator.forwardPage();
  },
)
```

Aşağıdakı naviqasiya tarixçəsinə sahib olduğumuzu düşünək.

```text
Ana Səhifə → Kitablar → Kitab Detalları
```

Kitab detalları səhifəsində olarkən `backPage()` çağırsaq, kitablar səhifəsinə qayıdarıq.

```text
Ana Səhifə → [Kitablar] → Kitab Detalları
```

Ardınca `forwardPage()` çağırsaq, yenidən kitab detallarına çatarıq.

```text
Ana Səhifə → Kitablar → [Kitab Detalları]
```

Bu metodlar brauzerin öz tarixçəsindən istifadə edir. Dolayısı ilə istifadəçinin tarixçəsində tətbiqdən kənar internet saytları da ola bilər.

İstifadəçinin qəti olaraq müəyyən bir səhifəyə çatmasını istəyirsənsə, müvafiq ünvanı `goPage()` və ya `replacePage()` vasitəsilə açıq şəkildə göstərməlisən.

## 6. ReloadPage ilə səhifəni yeniləmək

Mövcud səhifənin aktual məzmununu almaq üçün `reloadPage()` metodundan istifadə edə bilərsən.

```dart
Block.button(
  text: 'Yenilə',
  onClick: (details) async {
    await Navigator.reloadPage();
  },
)
```

Bu metod mövcud ünvanı yenidən yükləyərkən Tutisella!-nın səhifə keşindəki mövcud nüsxəsindən istifadə etmir və brauzer tarixçəsinə yeni bir qeyd əlavə etmir.

Xüsusilə server tərəfində dəyişdirilmiş məlumatların yenidən alınması lazım olduqda faydalıdır.

### ReloadPage və setState arasındakı fərq

Hər iki üsul göstərilən məzmunun dəyişməsinə səbəb ola bilər. Lakin iş prinsipləri fərqlidir.

| Xüsusiyyət | `setState()` | `Navigator.reloadPage()` |
|---|---|---|
| Mövcud interfeysi yenidən qiymətləndirir | Bəli | Bəli |
| Serverdən aktual səhifə məzmununu istəyir | Xeyr | Bəli |
| Mövcud ünvanı qoruyur | Bəli | Bəli |
| Yeni tarixçə qeydi yaradır | Xeyr | Xeyr |
| Səhifə keçidi həyat dövrünü işə salır | Xeyr | Tətbiqdaxili yeniləmədə bəli |

Məsələn, bir sayğac dəyərini dəyişdirdikdə `setState()`, serverdə yenilənən bir məhsul siyahısını yenidən almaq istədikdə `reloadPage()` istifadə edə bilərsən.

## 7. Dinamik səhifələr arasında naviqasiya

Tutisella!-nın dinamik səhifə ünvanları `Navigator` tərəfindən dəstəklənir.

Bir kitab detalları səhifəsi təyin edək.

```dart
Page(
  path: '/books/:id',
  builder: (data) {
    final id = data['routeParams']['id'] as String;

    return [
      Block.h1('Kitab Detalları'),
      Block.p('Kitab nömrəsi: $id'),
    ];
  },
)
```

Ardınca istədiyimiz kitabın səhifəsinə keçə bilərik.

```dart
Navigator.goPage('/books/42');
```

Bu halda `routeParams` aşağıdakı məlumatı ehtiva edir.

```json
{
  "id": "42"
}
```

Real bir tətbiqdə ünvanı dəyişənlərdən əldə edə bilərik.

```dart
Block bookButton(String id, String title) {
  return Block.button(
    text: title,
    onClick: (details) {
      Navigator.goPage('/books/${Uri.encodeComponent(id)}');
    },
  );
}
```

Yaratdığımız funksiyanı müxtəlif kitablar üçün istifadə edə bilərik.

```dart
Page(
  path: '/books',
  builder: (data) => [
    bookButton('42', 'Çalıquşu'),
    bookButton('43', 'İncə Məməd'),
    bookButton('44', 'Kürk Mantolu Madonna'),
  ],
)
```

Beləliklə, tək bir dinamik `Page` tərifi ilə müxtəlif kitablara aid səhifələr arasında keçid həyata keçirə bilərik.

### Query parametrləri

Naviqasiya zamanı URL vasitəsilə əlavə parametrlər göndərmək də mümkündür.

```dart
Navigator.goPage('/search?q=dart&page=2');
```

İstifadəçidən alınan dəyərlərlə bir ünvan yaradarkən Dart-ın `Uri` sinfindən istifadə edə bilərsən.

```dart
final url = Uri(
  path: '/search',
  queryParameters: {
    'q': 'Dart Proqramlaşdırma',
    'page': '2',
  },
);

Navigator.goPage(url.toString());
```

`Uri` sinfi boşluqlar və xüsusi simvollar üçün lazımi URL kodlama əməliyyatlarını yerinə yetirir.

Server tərəfində bu parametrlərə `handle` daxilində `request.url.queryParameters` vasitəsilə çata bilərsən.

## 8. Səhifə daxilindəki müəyyən bir bölməyə getmək

Bir URL daxilində `#` simvolundan sonra yerləşən hissəyə **fragment** deyilir.

Fragment istifadə edərək bir səhifənin daxilindəki müəyyən bir HTML elementinə çata bilərik.

```dart
Page(
  path: '/article',
  builder: (data) => [
    Block.h1('Dart Proqramlaşdırma'),

    Block.button(
      text: 'Şərhlərə get',
      onClick: (details) {
        Navigator.goPage('/article#comments');
      },
    ),

    Block.p('Məqalə məzmunu...'),

    Block.h2(
      'Şərhlər',
      id: 'comments',
    ),
  ],
)
```

İstifadəçi düyməyə kliklədikdə Tutisella! `comments` identifikatoruna sahib elementi tapır və görünən sahəyə sürüşdürür.

Mövcud ünvan ilə hədəf ünvan arasındakı tək fərq fragment olduqda Tutisella! səhifənin HTML məzmununu yenidən istəmədən bu əməliyyatı yerinə yetirə bilər.

```dart
Navigator.goPage('#comments');
```

Bu xüsusiyyət xüsusilə uzun sənədləşmə səhifələrində, məqalələrdə və mündəricat bölmələrində faydalıdır.

## 9. Block.link və Navigator əlaqəsi

Bir səhifəyə keçid etmək üçün hər zaman bir düymə və `onClick` funksiyası təyin etməyin lazım deyil.

Tutisella! bunun üçün hazır bir keçid komponenti təqdim edir.

```dart
Block.link(
  '/about',
  text: 'Haqqımızda',
)
```

Bu komponent HTML tərəfində bir `a` elementi yaradır.

```html
<a href="/about" data-tutisella-navigate="1">
  Haqqımızda
</a>
```

`data-tutisella-navigate` atributu keçidin uyğun şərtlərdə Tutisella!-nın naviqasiya sistemi tərəfindən idarə oluna biləcəyini göstərir.

İstifadəçi keçidə kliklədikdə Tutisella! hədəf ünvanı qiymətləndirir və uyğun bir tətbiqdaxili səhifə varsa `Navigator.goPage()` vasitəsilə keçid həyata keçirir.

### Standart brauzer davranışını istifadə etmək

Bir keçidin birbaşa brauzer tərəfindən idarə olunmasını istəyirsənsə, `native` parametrindən istifadə edə bilərsən.

```dart
Block.link(
  '/about',
  text: 'Haqqımızda',
  native: true,
)
```

### Yeni vərəqdə açmaq

```dart
Block.link(
  'https://github.com/Welverus/Tutisella',
  text: 'GitHub üzərindən bax',
  target: '_blank',
)
```

`target: '_blank'` istifadə edildikdə Tutisella! susmaya görə `rel="noopener noreferrer"` atributunu da əlavə edir.

### Naviqasiya menyusu yaratmaq

Birdən çox keçidi `Block.nav()` daxilində qruplaşdıra bilərik.

```dart
Block.nav(
  label: 'Ana Menyu',
  contents: [
    Block.link('/', text: 'Ana Səhifə'),
    Block.link('/books', text: 'Kitablar'),
    Block.link('/about', text: 'Haqqımızda'),
    Block.link('/contact', text: 'Əlaqə'),
  ],
)
```

Normal səhifə keçidlərində `Block.link()` istifadə etmək brauzerin keçid kopyalama və yeni vərəqdə açma kimi daxili xüsusiyyətlərini qoruyur.

Bir əməliyyat nəticəsində proqramatik olaraq səhifə dəyişdirmək istədikdə isə `Navigator` metodlarından istifadə edə bilərsən.

[Mənbə koduna bax | Navigation və Block.link](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/navigation.dart)

## 10. Səhifə keşi

Bir istifadəçinin eyni səhifələri təkrar-təkrar ziyarət etdiyi bir tətbiq düşünək.

Hər keçiddə eyni HTML məzmununun yenidən ötürülməsi şəbəkə trafikini artıra bilər. Tutisella!, uyğun səhifə məzmunlarını müştəri yaddaşında saxlayaraq bu xərci azalda bilən bir keş mexanizmi təqdim edir.

Keş davranışı hər səhifə üçün ayrı-ayrılıqda konfiqurasiya edilə bilər.

```dart
Page(
  path: '/about',
  cacheEnabled: true,
  cacheDuration: const Duration(minutes: 10),
  builder: (data) => [
    Block.h1('Haqqımızda'),
    Block.p('Korporativ məlumatlarımız.'),
  ],
)
```

| Parametr | Susmaya görə dəyər | Vəzifəsi |
|---|---|---|
| `cacheEnabled` | `false` | Səhifənin keşlənməsinə icazə verir. |
| `cacheDuration` | 5 dəqiqə | Səhifənin keşdə saxlanıla biləcəyi müddəti təyin edir. |
| `preloadEnabled` | `false` | Səhifənin əvvəlcədən yüklənməsinə icazə verir. |

### Keş necə işləyir?

Server tərəfindən yaradılan və keşlənməsinə icazə verilən səhifələrdə Tutisella! HTTP-nin `ETag` mexanizmindən istifadə edir.

Server, yaratdığı HTML məzmununun SHA-256 xülasəsindən bir `ETag` dəyəri hasil edir.

İstifadəçi eyni səhifəni yenidən ziyarət etdikdə müştəri keşdəki məzmunun doğrulama məlumatını serverə göndərir.

```http
If-None-Match: "abc123"
```

Məzmun dəyişməyibsə, server aşağıdakı status kodu ilə cavab verə bilər.

```http
304 Not Modified
```

Bu halda müştəri əvvəllər saxladığı HTML məzmunundan istifadə edir.

Məzmun dəyişibsə, server aktual HTML sənədini göndərir və keş yenilənir.

```text
Səhifə sorğusu
     │
     ▼
Keşdə qeyd varmı?
     │
     ├── Xeyr → HTML məzmununu al
     │
     └── Bəli → Serverdə doğrula
                    │
                    ├── 304 → Keşdəki məzmundan istifadə et
                    │
                    └── 200 → Yeni məzmundan istifadə et
```

Dolayısı ilə keşin aktiv olması hər zaman HTTP sorğusunun aradan qalxacağı anlamına gəlmir. Məzmunun aktuallığı doğrulanarkən eyni HTML sənədinin yenidən ötürülməsinin qarşısı alına bilər.

### Keşdəki səhifələrin sayını öyrənmək

```dart
final count = Navigator.cacheCount;

print('Keşdə $count səhifə var.');
```

### Keşi təmizləmək

```dart
Navigator.clearPageCache();
```

Bu əməliyyat Tutisella!-nın naviqasiya keşini təmizləyir və davam edən ön yükləmə əməliyyatlarını ləğv edir.

Brauzer tarixçəsi, IndexedDB məlumatları və digər yaddaş sahələri bu əməliyyatdan təsirlənmir.

### Keş məhdudiyyətləri

Mövcud Navigator tətbiqində yaddaş istehlakını məhdudlaşdırmaq məqsədilə bəzi yuxarı hədlər mövcuddur.

| Xüsusiyyət | Yuxarı hədd |
|---|---|
| Keşdəki səhifə sayı | 12 |
| Ümumi HTML uzunluğu | 2.097.152 simvol |
| Tək səhifənin HTML uzunluğu | 524.288 simvol |
| Keş müddəti | 30 dəqiqə |
| Eyni vaxtda ön yükləmə | 2 |

Sessiya məlumatlarından istifadə edən server cavabları və `Cache-Control: no-store` başlığına malik cavablar naviqasiya keşinə alınmır.

- [Mənbə koduna bax | Navigator keş mexanizmi](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigator_web.dart)
- [Mənbə koduna bax | NavigationResponse](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigation_response.dart)
- [MDN | ETag](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/ETag)

## 11. PreloadPage ilə səhifələri əvvəlcədən yükləmək

Ön yükləmə və ya ingiliscə qarşılığı ilə **preloading**, istifadəçinin ziyarət etməsi ehtimal olunan bir səhifənin məzmununu hələ o səhifəyə keçmədən hazırlamaq əməliyyatıdır.

Bir kitab siyahısına baxan istifadəçinin kitab detallarına getmə ehtimalının yüksək olduğunu düşünək.

Əvvəlcə hədəf səhifədə lazımi xüsusiyyətləri aktivləşdirək.

```dart
Page(
  path: '/books/:id',
  cacheEnabled: true,
  preloadEnabled: true,
  cacheDuration: const Duration(minutes: 5),
  builder: (data) {
    final id = data['routeParams']['id'];

    return [
      Block.h1('Kitab Detalları'),
      Block.p('Kitab nömrəsi: $id'),
    ];
  },
)
```

Artıq müvafiq səhifəni əvvəlcədən yükləməyə çalışa bilərik.

```dart
final result = await Navigator.preloadPage('/books/42');

if (result) {
  print('Kitab səhifəsi keşdə hazırdır.');
}
```

Bu əməliyyat istifadəçinin olduğu səhifəni və ya brauzer tarixçəsini dəyişdirmir.

### Siçan hərəkətləri ilə avtomatik ön yükləmə

Tutisella! uyğun `Block.link()` keçidlərində avtomatik ön yükləmə dəstəyi təqdim edir.

```dart
Block.link(
  '/books/42',
  text: 'Çalıquşu',
)
```

İstifadəçi siçan kursorunu keçidin üzərinə gətirdikdə Tutisella! hədəf səhifənin ön yükləmə parametrlərini yoxlayır.

Siçan keçidin üzərində təxminən 100 millisaniyə qaldıqda ön yükləmə əməliyyatı başladıla bilər.

Bu davranış sayəsində istifadəçi keçidə klikləməzdən əvvəl hədəf səhifənin məzmunu hazırlanmağa başlanır.

Ön yükləmənin işləməsi üçün hədəf səhifədə aşağıdakı şərtlər ödənməlidir.

```dart
cacheEnabled: true,
preloadEnabled: true,
```

Həmçinin keş müddətinin sıfırdan böyük olması və server cavabının keşlənməyə uyğun olması lazımdır.

Hər keçidin əvvəlcədən yüklənməsi lazımsız şəbəkə trafikinə səbəb ola bilər. Bu xüsusiyyəti ziyarət edilmə ehtimalı yüksək olan səhifələrdə istifadə etmək daha səmərəlidir.

[Mənbə koduna bax | Ön yükləmə alqoritmi](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/navigator/navigator_web.dart#L423-L470)

## 12. IsNavigating ilə keçid vəziyyətini yoxlamaq

Bir səhifə keçidi davam edərkən istifadəçinin yeni bir keçid başlatmasının qarşısını almaq istəyə bilərsən.

`isNavigating` xüsusiyyəti bu məqsədlə istifadə oluna bilər.

```dart
Block.button(
  text: 'Kitabları göstər',
  onClick: (details) async {
    if (Navigator.isNavigating) return;

    await Navigator.goPage('/books');
  },
)
```

Bu nümunədə davam edən bir naviqasiya sorğusu varsa yeni bir əməliyyatın başladılmasının qarşısını aldıq.

Tutisella! öz daxilində də eyni vaxtda göndərilən naviqasiya sorğularını idarə edir. Yeni bir naviqasiya əməliyyatı başladıldıqda davam edən əvvəlki tətbiqdaxili keçid sorğusu ləğv edilə bilər.

Bu mexanizm, daha əvvəl başladılmış lakin gec tamamlanmış bir sorğunun istifadəçinin son seçdiyi səhifənin üzərinə yazmasının qarşısını almağa kömək edir.

## 13. Səhifə həyat dövrü və naviqasiya

Tutisella! daxilində səhifə keçidləri zamanı `Page` sinfinə aid iki vacib həyat dövrü funksiyasından istifadə edə bilərik.

- `pageStarted`
- `pageClosed`

```dart
Page(
  path: '/profile',

  pageStarted: () {
    print('Profil səhifəsi başladıldı.');
  },

  pageClosed: () {
    print('Profil səhifəsindən ayrılındı.');
  },

  builder: (data) => [
    Block.h1('Profil'),
  ],
)
```

`pageStarted`, səhifənin müştəri tərəfində hazırlanmasından sonra işə salınır.

`pageClosed` isə Tutisella! tərəfindən idarə olunan tətbiqdaxili bir səhifə dəyişikliyində mövcud səhifədən ayrılarkən işə salınır.

Məsələn, müəyyən aralıqlarla məlumat alan bir taymer yarada bilərik.

```dart
import 'dart:async';

import 'package:tutisella/tutisella.dart';

Timer? timer;

Page dashboardPage() {
  return Page(
    path: '/dashboard',

    pageStarted: () {
      timer?.cancel();

      timer = Timer.periodic(
        const Duration(seconds: 10),
        (_) {
          print('Məlumatlar yoxlanılır.');
        },
      );
    },

    pageClosed: () {
      timer?.cancel();
      timer = null;
    },

    builder: (data) => [
      Block.h1('İdarəetmə Paneli'),
    ],
  );
}
```

İstifadəçi idarəetmə panelinə daxil olduqda taymer başladılır. Tətbiqdaxili bir keçidlə başqa bir səhifəyə gedildikdə taymer dayandırılır.

Brauzer vərəqinin bağlanması və ya xarici bir internet saytına keçilməsi kimi hallarda `pageClosed` funksiyasının işləyəcəyinə zəmanət verilmir.

## 14. Navigator arxa planda necə işləyir?

Tutisella! daxilində bir səhifədən digərinə keçid həyata keçirildikdə müştəri tərəfində müxtəlif əməliyyatlar icra olunur.

Məsələn, aşağıdakı metodu çağırdığımızı düşünək.

```dart
await Navigator.goPage('/books/42');
```

Tutisella! əvvəlcə hədəf ünvanı və tətbiqdə qeydiyyatda olan səhifələri qiymətləndirir.

Tətbiqdaxili keçidə uyğun bir səhifə tapıldıqda ümumiyyətlə aşağıdakı əməliyyatlar yerinə yetirilir.

```text
Navigator.goPage('/books/42')
           │
           ▼
   Hədəf ünvanı doğrula
           │
           ▼
   Qeydiyyatlı səhifəni tap
           │
           ▼
   Keşi qiymətləndir
           │
           ▼
   Səhifə məzmununu al
           │
           ▼
   HTML sənədini doğrula
           │
           ▼
   Brauzer tarixçəsini yenilə
           │
           ▼
   Əvvəlki səhifənin vəziyyətini təmizlə
           │
           ▼
       pageClosed()
           │
           ▼
   Yeni HTML məzmununu yerləşdir
           │
           ▼
   Block və hadisə əlaqələrini yarat
           │
           ▼
   Sürüşdürmə mövqeyini tənzimlə
           │
           ▼
       pageStarted()
```

Keçid zamanı əvvəlki səhifəyə aid hadisə dinləyiciləri, müvəqqəti State dəyişiklikləri, açıq modal pəncərələr, bildirişlər və işləyən animasiyalar təmizlənir.

Yeni səhifənin HTML məzmunu yaradılarkən sənəd başlığı, meta teqləri və səhifə məlumatları da yenilənir.

### Hər keçid tətbiq daxilində baş verir?

Tutisella! bəzi hallarda brauzerin standart səhifə yükləmə mexanizminə müraciət edir.

Məsələn:

- Hədəf ünvan qeydiyyatda olan bir səhifə ilə uyğun gəlmirsə,
- Hədəf səhifə fərqli bir tətbiq yığımına aiddirsə,
- Səhifələr arasında uyğunsuz JavaScript və ya stil faylları varsa,
- Serverdən gözlənilən HTML sənəd strukturu alına bilmirsə,
- Hədəf ünvan xarici bir internet saytına aiddirsə.

Bu yoxlamalar, mövcud tətbiq ilə uyğunsuz bir HTML sənədinin işləyən interfeysə yerləşdirilməsinin qarşısını almağa kömək edir.

### Sürüşdürmə mövqeyinin qorunması

Uzun bir kitab siyahısının ortalarına qədər irəlilədiyini və bir kitabın detallarına daxil olduğunu düşünək.

Geri qayıtdıqda siyahının ən başından davam etmək istifadəçi təcrübəsinə mənfi təsir göstərə bilər.

Tutisella!, brauzer tarixçəsindəki qeydlərə aid üfüqi və şaquli sürüşdürmə mövqelərini saxlayır. Tarixçə vasitəsilə geri və ya irəli gedildikdə saxlanılmış mövqeyi bərpa etməyə çalışır.

Mövcud tətbiqdə ən çox 50 tarixçə qeydinə aid sürüşdürmə mövqeyi saxlanılır.

- [Mənbə koduna bax | Səhifə keçidi alqoritmi](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/navigator/navigator_web.dart#L559-L706)
- [Mənbə koduna bax | Brauzer hadisələri və tarixçə idarəetməsi](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/navigator/navigator_web.dart#L728-L844)
- [MDN | History API ilə işləmək](https://developer.mozilla.org/en-US/docs/Web/API/History_API/Working_with_the_History_API)

## Xülasə

Tutisella! daxilində naviqasiya əməliyyatlarını yerinə yetirərkən ehtiyacına uyğun metodu seçə bilərsən.

| Yerinə yetirmək istədiyin əməliyyat | İstifadə |
|---|---|
| Başqa bir səhifəyə getmək | `Navigator.goPage('/about')` |
| Mövcud tarixçə qeydini dəyişdirmək | `Navigator.replacePage('/about')` |
| Tarixçədə geri getmək | `Navigator.backPage()` |
| Tarixçədə irəli getmək | `Navigator.forwardPage()` |
| Mövcud səhifəni yeniləmək | `Navigator.reloadPage()` |
| Bir səhifəni əvvəlcədən yükləmək | `Navigator.preloadPage('/about')` |
| Səhifə keşini təmizləmək | `Navigator.clearPageCache()` |
| Naviqasiya vəziyyətini öyrənmək | `Navigator.isNavigating` |
| Keşdəki səhifələrin sayını öyrənmək | `Navigator.cacheCount` |
| Müəyyən bir HTML elementinə getmək | `Navigator.goPage('#comments')` |
| Standart bir keçid yaratmaq | `Block.link('/about')` |
| Brauzerin təbii naviqasiyasından istifadə etmək | `Block.link('/about', native: true)` |

`Navigator` sinfi, Tutisella!-nın server tərəfində yaradılan səhifə strukturunu brauzerin tarixçə, keş və DOM mexanizmləri ilə bir araya gətirərək tətbiqdaxili naviqasiyanı idarə edir.
