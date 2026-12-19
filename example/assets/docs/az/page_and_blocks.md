# Tutisella!-da Hər Şey

Bir veb tətbiqini təşkil edən əsas ünsürləri düşünək. İstifadəçinin ziyarət edə biləcəyi səhifələr, bu səhifələrdə yerləşən başlıqlar, mətnlər, şəkillər, düymələr və onların necə yerləşdiriləcəyini müəyyən edən düzənlər.

Tutisella! bütün bu strukturları iki əsas sinif ətrafında formalaşdırır.

- **Page**, bir veb səhifəsini təmsil edir.
- **Block**, səhifənin interfeysini təşkil edən bir komponenti təmsil edir.

Tutisella! ilə tətbiq hazırlayarkən qarşılaşacağın bir çox struktur birbaşa və ya dolayısı ilə bu iki siniflə əlaqəlidir. Buna görə də əvvəlcə bu siniflərin vəzifələrini və bir-biri ilə olan əlaqələrini başa düşmək lazımdır.

## 1. Page nədir?

Bir veb səhifəsi ekranda gördüyümüz məzmunlarla yanaşı bir ünvana, başlığa, təsvirə, temaya və müxtəlif davranışlara malikdir.

Tutisella!-da bütün bu xüsusiyyətlər `Page` sinfi daxilində təyin olunur.

```dart
Page(
  path: '/',
  seo: const Seo(
    title: 'Ana Sayfa',
    description: 'Web sitemin ana sayfası.',
  ),
  builder: (data) {
    return [
      Block.h1('Merhaba Dünya!'),
      Block.p('Web siteme hoş geldiniz.'),
    ];
  },
)
```

Bu nümunədə bir-birindən fərqli üç məsuliyyət var.

| Xüsusiyyət | Məsuliyyət |
|---|---|
| `path` | Səhifənin hansı ünvanda göstəriləcəyini müəyyən edir. |
| `seo` | Səhifənin başlığını, təsvirini və digər üst məlumatlarını təyin edir. |
| `builder` | Səhifənin interfeysini yaradır. |

Məsələn, `Seo` daxilində təyin etdiyimiz `title`, brauzer vərəqində göstərilən səhifə başlığını müəyyən edir. `Block.h1()` isə səhifənin gövdəsində istifadəçiyə göstərilən bir başlıq yaradır.

Hər ikisi başlıq olmasına baxmayaraq, HTML sənədi daxilində fərqli vəzifələr yerinə yetirir.

```html
<html>
  <head>
    <title>Ana Sayfa</title>
  </head>
  <body>
    <h1>Merhaba Dünya!</h1>
    <p>Web siteme hoş geldiniz.</p>
  </body>
</html>
```

Yuxarıdakı HTML, nümunənin sadələşdirilmiş qarşılığıdır.

`Page` sinfinin malik olduğu bütün xüsusiyyətləri [Tutisella! mənbə kodundakı page.dart faylından](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page.dart) nəzərdən keçirə bilərsən.

## 2. Block nədir?

`Block`, Tutisella!-nın əsas interfeys vahididir. Bir HTML elementinin növünü, məzmununu, görünüşünü, atributlarını və malik olduğu qarşılıqlı əlaqələri təyin edə bilər.

Məsələn, bir abzas yaratmaq istədiyimizi düşünək.

```dart
Block(
  tag: 'p',
  text: 'Merhaba Dünya!',
)
```

Bu təyinat nəticəsində yaradılan HTML elementinin əsas qarşılığı belədir.

```html
<p>Merhaba Dünya!</p>
```

Eyni əməliyyatı Tutisella!-nın təqdim etdiyi hazır metodlarla da həyata keçirə bilərik.

```dart
Block.p('Merhaba Dünya!')
```

Hər iki istifadə də bir `Block` obyekti yaradır.

`Block` sinfinin əsas xüsusiyyətlərindən bəziləri bunlardır.

| Xüsusiyyət | Təsvir |
|---|---|
| `tag` | Yaradılacaq HTML elementinin növü. |
| `id` | Komponentin unikal identifikatoru. |
| `text` | Komponentin mətn məzmunu. |
| `contents` | Komponentin daxilində yerləşən digər komponentlər. |
| `decoration` | Komponentin vizual xüsusiyyətləri. |
| `attributes` | HTML atributları və hadisə təyinatları. |
| `className` | Komponentin CSS sinfi. |
| `onClick` | Klikləmə baş verdikdə işə salınacaq funksiya. |

Burada vacib bir detal var. Tutisella!-dakı `Block` anlayışı CSS-dəki `display: block` xüsusiyyətindən asılı deyil. Bir `span`, `button`, `img` və ya `input` elementi də Tutisella! daxilində bir Block kimi təmsil olunur.

Müvafiq mənbə kodunu [block.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/block.dart) faylında tapa bilərsən.

## 3. Niyə hər şey Block-dur?

Bir başlıq, bir düymə və bir şəkil bir-birindən olduqca fərqli xüsusiyyətlərə malikdir. Buna baxmayaraq, interfeys daxilində birlikdə yerləşə bilmələri və eyni üsullarla idarə oluna bilmələri lazımdır.

Aşağıdakı nümunəni nəzərdən keçirək.

```dart
List<Block> contents = [
  Block.h1('Profilim'),
  Block.image('/assets/profile.png'),
  Block.p('JeaFriday'),
  Block.button(
    text: 'Profili düzenle',
    onClick: (details) {
      print('Düzenleme başlatıldı.');
    },
  ),
];
```

Bu siyahıda dörd fərqli HTML elementi var. Lakin Dart baxımından hər birinin dönüş növü `Block` olduğu üçün hamısını eyni siyahı daxilində saxlaya bilirik.

Bu ortaq struktur sayəsində:

- Fərqli komponentlər eyni verilənlər strukturu daxilində saxlanıla bilər.
- Komponentlər bir-birinin daxilinə yerləşdirilə bilər.
- İnterfeyslər Dart funksiyaları ilə təkrar istifadə edilə bilən hala gətirilə bilər.
- Bütün komponentlər ortaq bir HTML yaratma prosesindən keçirilə bilər.
- Vəziyyət idarəetməsi fərqli komponent növlərinə tətbiq oluna bilər.

Bu yanaşma, framework-ün hər komponent növü üçün tamamilə müstəqil bir interfeys idarəetmə sistemi hazırlamasına olan ehtiyacı azaldır.

### Hazır komponentlər necə işləyir?

Tutisella!-da `Block.h1()`, `Block.image()` və ya `Block.button()` kimi ifadələr istifadə etdikdə arxa planda müvafiq komponenti yaradan köməkçi metodlar işə salınır.

Məsələn, `Block` sinfi daxilində aşağıdakı təyinatlar mövcuddur.

```dart
static const h1 = Text.h1;
static const p = Text.p;
static const row = Layout.row;
static const column = Layout.column;
static const button = Button.create;
static const image = Media.image;
```

Buna görə aşağıdakı iki istifadə eyni komponenti yaradır.

```dart
Block.h1('Merhaba Dünya!')
```

```dart
Text.h1('Merhaba Dünya!')
```

Tutisella!, fərqli kateqoriyalara ayrılmış komponentlərə `Block` üzərindən ortaq bir giriş nöqtəsi təqdim edir.

Bu strukturların necə yaradıldığını müvafiq mənbə fayllarından nəzərdən keçirə bilərsən.

- [Text | Mətn komponentləri](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/text.dart)
- [Layout | Düzən komponentləri](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/layout.dart)
- [Button | Düymə komponentləri](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/button.dart)
- [Media | Media komponentləri](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/media.dart)
- [Input | Daxiletmə komponentləri](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/input.dart)

## 4. Block ağacı

Bir veb səhifəsindəki elementlər əksər hallarda iyerarxik bir əlaqəyə malikdir. Bir kartın daxilində şəkil, başlıq və təsvir ola bilər. Kartın özü də başqa bir düzən elementinin daxilində yerləşə bilər.

Tutisella!-da bu əlaqə `contents` xüsusiyyəti ilə qurulur.

```dart
Block.column(
  contents: [
    Block.h1('Kitaplığım'),
    Block.row(
      contents: [
        Block.image(
          '/assets/book.png',
          width: 100,
        ),
        Block.column(
          contents: [
            Block.h2('Kürk Mantolu Madonna'),
            Block.p('Sabahattin Ali'),
          ],
        ),
      ],
    ),
  ],
)
```

Bu kodun yaratdığı interfeys strukturunu bir ağac formasında göstərə bilərik.

```text
Column
├── H1
└── Row
    ├── Image
    └── Column
        ├── H2
        └── P
```

Bu strukturda digər komponentləri daxilində saxlayan komponentlərə üst komponent, onların daxilində yerləşən komponentlərə isə alt komponent deyə bilərik.

Bir Block-un `contents` xüsusiyyəti yenə `List<Block>` növündədir. Bu sayədə interfeys tələb olunan dərinlikdə yaradıla bilər.

Lakin HTML qaydaları qüvvədə qalır. Məsələn, `img`, `input` və `br` kimi HTML elementləri alt element saxlaya bilməz.

Bu iyerarxik yanaşma, brauzerlərin HTML sənədlərini təmsil etmək üçün istifadə etdiyi [Document Object Model (DOM)](https://developer.mozilla.org/en-US/docs/Web/API/Document_Object_Model/Introduction) strukturu ilə birbaşa əlaqəlidir.

## 5. Öz komponentlərini yaratmaq

Bir tətbiqin fərqli bölmələrində eyni interfeysi istifadə etmək istəyə bilərsən. Məsələn, bir kitab satış saytında hər kitab üçün oxşar bir kart dizaynı olacaq.

Tutisella!-da öz komponentini yaratmaq üçün `Block` qaytaran bir Dart funksiyası yazmağın kifayətdir.

```dart
Block bookCard({
  required String title,
  required String author,
}) {
  return Block.column(
    gap: .px(8),
    decoration: Decoration(
      padding: .px(16),
      backgroundColor: Color(0x171717),
      borderRadius: .px(12),
    ),
    contents: [
      .h2(title),
      .p(author),
    ],
  );
}
```

Artıq bu komponenti fərqli verilənlərlə istədiyimiz qədər istifadə edə bilərik.

```dart
Page(
  path: '/books',
  builder: (data) {
    return [
      .h1('Kitaplığım'),
      .column(
        gap: .px(12),
        contents: [
          bookCard(
            title: 'Kürk Mantolu Madonna',
            author: 'Sabahattin Ali',
          ),
          bookCard(
            title: 'Çalıkuşu',
            author: 'Reşat Nuri Güntekin',
          ),
          bookCard(
            title: 'Saatleri Ayarlama Enstitüsü',
            author: 'Ahmet Hamdi Tanpınar',
          ),
        ],
      ),
    ];
  },
)
```

Kartların görünüşünü dəyişdirmək istədikdə yalnız `bookCard()` funksiyasını redaktə etməyimiz kifayətdir.

### Birdən çox Block qaytarmaq

Bəzi hallarda komponentləri yeni bir əhatələyici elementin daxilinə yerləşdirmədən birlikdə istifadə etmək istəyə bilərsən.

Bunun üçün `List<Block>` qaytaran bir funksiya yarada bilərsən.

```dart
List<Block> pageHeader() {
  return [
    .h1('Kitaplığım'),
    .p('Okumak istediğiniz kitabı seçin.'),
    .sizedBox(height: 20),
  ];
}
```

Bu funksiyanın qaytardığı siyahını Dart-ın spread operatoru ilə mövcud siyahıya əlavə edə bilərsən.

```dart
Page(
  path: '/books',
  builder: (data) {
    return [
      ...pageHeader(),
      bookCard(
        title: 'Çalıkuşu',
        author: 'Reşat Nuri Güntekin',
      ),
    ];
  },
)
```

`...` operatoru, qaytarılan siyahının elementlərini olduqları mövqeyə ayrı-ayrılıqda əlavə edir. Beləliklə, əlavə bir HTML əhatələyicisi yaradılmır.

Bu mövzuda daha ətraflı məlumat üçün [Dart kolleksiyaları və spread operatorları](https://dart.dev/language/collections#spread-operators) sənədini nəzərdən keçirə bilərsən.

## 6. Page və Block necə HTML-ə çevrilir?

Tutisella! bir səhifəni yaradarkən əvvəlcə müvafiq `Page` obyektini müəyyən edir. Ardınca səhifənin `builder` funksiyasını işə salaraq bir `List<Block>` əldə edir.

Hər Block, öz HTML qarşılığını yarada bilən `toHTML()` metoduna malikdir.

```dart
final block = Block.h1('Merhaba Dünya!');

print(block.toHTML());
```

Bir Block daxilində başqa Block obyektləri varsa, onların da `toHTML()` metodları çağırılır. Bu əməliyyat ağacın ən altındakı komponentlərə çatana qədər davam edir.

Kompüter elmlərində bu üsul [rekursiya (recursion)](https://developer.mozilla.org/en-US/docs/Glossary/Recursion) adlanır.

Yaratma prosesini sadələşdirərək ifadə edə bilərik.

```text
Page
  │
  └── builder(data)
        │
        └── List<Block>
              │
              ├── Block.toHTML()
              ├── Block.toHTML()
              │     ├── Block.toHTML()
              │     └── Block.toHTML()
              └── Block.toHTML()
                        │
                        ▼
                  HTML Belgesi
```

Server, əldə edilən HTML məzmununu səhifənin SEO məlumatları, teması, xarici resursları və lazım olan JavaScript faylları ilə birləşdirərək brauzerə göndərir.

Müştəri tərəfində isə eyni interfeys təyinatları hadisə dinləyicilərinin bağlanması və vəziyyət dəyişikliklərinin DOM üzərinə tətbiq edilməsi üçün istifadə olunur.

Bu prosesin mənbə kodlarını aşağıdakı fayllardan nəzərdən keçirə bilərsən.

| Mənbə | Vəzifəsi |
|---|---|
| [page.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page.dart) | Səhifə təyinatı və məzmun yaratma |
| [block.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/block.dart) | Komponent təyinatı və HTML çevrilməsi |
| [page_renderer.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart) | HTML sənədinin yaradılması |
| [reactive_web.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart) | Müştəri qarşılıqlı əlaqələri və DOM yeniləmələri |

## 7. Nə vaxt Page, nə vaxt Block istifadə etməliyəm?

Bir interfeys hazırlayarkən yaradacağın strukturun müstəqil bir səhifə, yoxsa mövcud bir səhifənin hissəsi olduğunu müəyyən etməlisən.

| Yaradılacaq struktur | İstifadə olunacaq növ |
|---|---|
| Ana səhifə | `Page` |
| İstifadəçi profili səhifəsi | `Page` |
| Məhsul təfərrüatı səhifəsi | `Page` |
| Naviqasiya paneli | `Block` |
| İstifadəçi profil kartı | `Block` |
| Məhsul kartı | `Block` |
| Giriş formu | `Block` |
| Birdən çox müstəqil interfeys elementi | `List<Block>` |

Məsələn, bir alış-veriş tətbiqində `/products` ünvanı bir Page ilə təmsil olunur. Bu səhifədə göstərilən hər məhsul kartı isə bir Block kimi yaradıla bilər. İstifadəçi bir məhsulu seçdikdə ziyarət edəcəyi `/products/:id` ünvanı da ayrıca bir Page ilə təyin oluna bilər.

Bu ayrım, tətbiqin yönləndirmə strukturu ilə interfeys komponentlərini bir-birindən müstəqil şəkildə inkişaf etdirməyinə imkan verir. Səhifələr tətbiqin ünvanlana bilən bölmələrini, Block obyektləri isə bu bölmələrin məzmunlarını təşkil edir.