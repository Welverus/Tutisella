# Sayfa Yapısı

Bir web uygulamasında kullanıcılar farklı adresleri ziyaret ederek farklı içeriklere ulaşırlar. Bir alışveriş sitesinin ana sayfası, ürün detayları, kullanıcı profili ve alışveriş sepeti bu duruma örnek olarak gösterilebilir.

Tutisella!'da bu sayfaların her biri `Page` sınıfıyla tanımlanır. Sayfanın adresi, içeriği, görünümü, yaşam döngüsü ve tarayıcıyla olan etkileşimleri bu sınıf üzerinden yönetilir.

Bu bölümde `Page` sınıfının yapısını, alabileceği parametreleri ve sayfaların nasıl oluşturulduğunu inceleyeceğiz.

## 1. Bir sayfa tanımlamak

En temel hâliyle bir sayfa aşağıdaki şekilde oluşturulabilir.

```dart
Page(
  path: '/',
  builder: (data) {
    return [
      Block.h1('Ana Sayfa'),
      Block.p('Web siteme hoş geldiniz.'),
    ];
  },
)
```

`Page` sınıfının zorunlu olan tek parametresi `path` değeridir. Ancak bir içerik görüntüleyebilmek için `builder` fonksiyonunu da tanımlamamız gerekir.

Bir sayfayı ayrı bir Dart fonksiyonu içerisinde tanımlamak da mümkündür.

```dart
Page homePage() {
  return Page(
    path: '/',
    builder: (data) {
      return [
        .h1('Ana Sayfa'),
        .p('Web siteme hoş geldiniz.'),
      ];
    },
  );
}
```

Ardından oluşturduğumuz sayfayı `app.dart` içerisinde kayıt altına alabiliriz.

```dart
List<Page> pages() => [
  homePage(),
];
```

Projen büyüdükçe her sayfayı ayrı bir dosyada tanımlamak, kaynak kodun okunabilirliğini ve sürdürülebilirliğini artıracaktır.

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

Bu dizin yapısı bir öneridir. Tutisella!, sayfalarını hangi alt dizinlerde saklayacağın konusunda bir zorunluluk getirmez.

## 2. Page parametreleri

`Page` sınıfı, bir sayfanın farklı özelliklerini yönetebilmek için çeşitli parametreler sunar.

| Parametre | Tür | Açıklama |
|---|---|---|
| `path` | `String` | Sayfanın adresini belirler. |
| `builder` | `Function` | Sayfanın arayüzünü oluşturur. |
| `decoration` | `Decoration?` | Sayfa gövdesinin CSS özelliklerini belirler. |
| `theme` | `TutisellaTheme?` | Sayfanın genel temasını belirler. |
| `isDarkTheme` | `bool?` | Koyu tema ile ilgili tarayıcı bildirimlerini yönetir. |
| `seo` | `Seo?` | Sayfaya özgü SEO bilgilerini tanımlar. |
| `imports` | `List<Import>?` | Sayfaya harici kaynaklar ekler. |
| `pageStarted` | `Function?` | Sayfa istemci tarafında başlatıldığında çalışır. |
| `pageClosed` | `Function?` | Uygulama içi sayfa geçişinde mevcut sayfa kapatıldığında çalışır. |
| `exportStatic` | `bool?` | Sayfanın statik olarak dışa aktarılmasını sağlar. |
| `cacheEnabled` | `bool` | Sayfa önbelleğini etkinleştirir. |
| `cacheDuration` | `Duration` | Sayfanın önbellekte tutulabileceği süreyi belirler. |
| `preloadEnabled` | `bool` | Sayfanın önceden yüklenebilmesini sağlar. |
| `windowEvents` | `Map<String, EventCallback>` | Tarayıcı penceresine ait olayları tanımlar. |
| `documentEvents` | `Map<String, EventCallback>` | HTML belgesine ait olayları tanımlar. |

Bu parametrelere ek olarak çok sayıda tarayıcı olayı doğrudan `Page` sınıfı üzerinden tanımlanabilir.

Sınıfın bütün parametrelerini ve varsayılan değerlerini [Page kaynak kodundan](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page.dart) inceleyebilirsin.

## 3. Path ve sayfa adresleri

`path`, bir sayfanın hangi URL yolu üzerinden erişilebilir olduğunu belirler.

```dart
Page(
  path: '/about',
  builder: (data) => [
    .h1('Hakkımızda'),
  ],
)
```

Bu sayfaya geliştirme ortamında `http://localhost:8884/about` adresinden erişilebilir.

Birden fazla sayfa tanımlayalım.

```dart
List<Page> pages() => [
  Page(
    path: '/',
    builder: (_) => [
      .h1('Ana Sayfa'),
    ],
  ),
  Page(
    path: '/about',
    builder: (_) => [
      .h1('Hakkımızda'),
    ],
  ),
  Page(
    path: '/contact',
    builder: (_) => [
      .h1('İletişim'),
    ],
  ),
];
```

Tutisella!, gelen isteğin adresini kayıtlı sayfalarla karşılaştırarak hangi sayfanın oluşturulacağını belirler.

| İstek adresi | Görüntülenecek sayfa |
|---|---|
| `/` | Ana Sayfa |
| `/about` | Hakkımızda |
| `/contact` | İletişim |
| `/example` | 404 | Sayfa bulunamadı |

Sayfa adreslerini tanımlarken büyük ve küçük harf kullanımına, ayrıca adresin sonunda bulunan `/` karakterine dikkat et. Mevcut yönlendirme sisteminde `/about` ve `/about/` farklı adresler olarak değerlendirilir.

### Dinamik sayfa adresleri

Bir kitap satış uygulamasında binlerce farklı kitap bulunduğunu düşünelim. Her kitap için ayrı bir `Page` tanımlamak yerine değişken bir adres kullanabiliriz.

```dart
Page(
  path: '/books/:id',
  builder: (data) {
    final id = data['routeParams']['id'] as String;

    return [
      .h1('Kitap Detayları'),
      .p('Kitap numarası: $id'),
    ];
  },
)
```

Adres içerisindeki `:id` ifadesi dinamik bir parametre tanımlar.

| Ziyaret edilen adres | `id` değeri |
|---|---|
| `/books/1` | `1` |
| `/books/42` | `42` |
| `/books/abc` | `abc` |

Dinamik adres parametreleri `String` türünde aktarılır. Sayısal bir değer bekliyorsan dönüşüm ve doğrulama işlemlerini kendin gerçekleştirmelisin.

```dart
final id = int.tryParse(data['routeParams']['id']);
```

Birden fazla dinamik parametre de tanımlayabilirsin.

```dart
Page(
  path: '/categories/:category/books/:id',
  builder: (data) {
    final params = data['routeParams'];

    return [
      .h1('Kategori: ${params['category']}'),
      .p('Kitap: ${params['id']}'),
    ];
  },
)
```

`/categories/history/books/25` adresi ziyaret edildiğinde `routeParams` aşağıdaki veriyi içerir.

```json
{
  "category": "history",
  "id": "25"
}
```

Tutisella! önce sabit adresleri, ardından dinamik adresleri değerlendirir. Dolayısıyla `/books/new` ve `/books/:id` birlikte tanımlandığında `/books/new` adresine yapılan bir istek sabit sayfayla eşleşir.

Bu işlemler `Page` sınıfındaki `isDynamic`, `matchPath()` ve `find()` metotları tarafından gerçekleştirilir.

[Kaynak kodu incele | Sayfa eşleştirme algoritması](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/page.dart#L144-L186)

## 4. Builder fonksiyonu

`builder`, sayfanın kullanıcıya gösterilecek içeriğini oluşturan fonksiyondur.

Kaynak kodundaki tanımı şöyledir.

```dart
final List<Block> Function(Map<String, dynamic> data)? builder;
```

Bu tanımdan üç önemli sonuç çıkarabiliriz.

- `builder`, parametre olarak bir `Map<String, dynamic>` alır.
- Geriye bir `List<Block>` döndürür.
- Senkron çalışan bir fonksiyondur.

Builder içerisinde Dart'ın koşul ifadelerini, döngülerini, değişkenlerini ve fonksiyonlarını kullanabilirsin.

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
      .h1('Kitaplığım'),

      if (books.isEmpty)
        .p('Henüz bir kitap bulunmuyor.'),

      for (final book in books)
        .p(book),
    ];
  },
)
```

Bu örnekte Dart'ın koleksiyonlar içerisinde kullanılabilen `if` ve `for` ifadelerinden yararlandık.

Listeye yeni bir kitap eklediğimizde ve arayüz yeniden değerlendirildiğinde yeni kitap da otomatik olarak içerikte yer alacaktır.

Bu dil özellikleri hakkında daha fazla bilgi için [Dart Collections](https://dart.dev/language/collections) dokümanını inceleyebilirsin.

### Builder ne zaman çalışır?

`builder` fonksiyonu uygulamanın çalışma süresi boyunca birden fazla kez çağrılabilir.

Örneğin:

- Sunucu ilk HTML belgesini oluştururken,
- Tarayıcı istemci tarafındaki arayüzü hazırlarken,
- `setState()` çağrıldığında,
- Sayfanın kullandığı ekran bilgileri değiştiğinde,
- Uygulama içi bir sayfa geçişi gerçekleştiğinde.

Bu nedenle `builder` içerisinde her çağrıldığında tekrarlanmasını istemediğin işlemleri gerçekleştirmekten kaçınmalısın.

Aşağıdaki kullanım buna bir örnektir.

```dart
builder: (data) {
  Client.send('/api/visit', {});

  return [
    .h1('Ana Sayfa'),
  ];
},
```

Bu yaklaşım, arayüz yeniden oluşturuldukça aynı HTTP isteğinin tekrarlanmasına neden olabilir.

Tek seferlik istemci işlemleri için `pageStarted`, kullanıcı tarafından başlatılan işlemler için ise ilgili olay fonksiyonları tercih edilebilir.

## 5. Builder içerisindeki data parametresi

`builder` fonksiyonuna aktarılan `data`, sayfanın oluşturulması sırasında ihtiyaç duyulan verileri taşır.

Bu veriler sunucu tarafından belirlenebilir.

Örneğin sunucunun aşağıdaki yanıtı oluşturduğunu varsayalım.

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

Bu verileri sayfa içerisinde doğrudan kullanabiliriz.

```dart
Page(
  path: '/profile',
  builder: (data) {
    final username = data['username'] as String? ?? 'Misafir';
    final age = data['age'] as int?;
    final isPremium = data['isPremium'] == true;

    return [
      .h1(username),

      if (age != null)
        .p('Yaş: $age'),

      if (isPremium)
        .strong('Premium üye'),
    ];
  },
)
```

`Server.getPage()` sunucunun `handle` fonksiyonu içerisinde kullanılmalı ve verilen adres istek adresiyle eşleşmelidir.

Aktarılan verilerin JSON biçimine dönüştürülebilir olması gerekir.

### Veriler tarayıcıya nasıl aktarılır?

Tutisella!, sunucudan gelen sayfa verilerini JSON biçimine dönüştürür. Ardından UTF-8 ve Base64 kullanarak HTML belgesindeki bir `meta` elemanına yerleştirir.

```html
<meta name="tutisella-page-data" content="...">
```

İstemci tarafındaki JavaScript kodu bu veriyi okuyarak tekrar Dart nesnelerine dönüştürür. Böylece sunucu ve istemci aynı başlangıç verilerini kullanabilir.

**Güvenlik açısından önemli:** Base64 bir kodlama yöntemidir ve gizlilik sağlamaz. `data` içerisine eklediğin bütün bilgiler tarayıcı tarafından okunabilir. Arayüzde göstermediğin bir değer de HTML kaynağında bulunabilir.

Bu nedenle şifreleri, özel API anahtarlarını ve yalnızca sunucuda kalması gereken bilgileri `data` içerisine eklememelisin.

İlgili implementasyonlar:

- [Sunucu tarafında sayfa verilerinin hazırlanması](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart)
- [İstemci tarafında sayfa verilerinin okunması](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart)

## 6. Sayfanın görünümünü yapılandırmak

Tutisella! bir sayfanın görünümünü yönetebilmek için `decoration` ve `theme` parametrelerini sunar.

### Decoration

Sayfaya verilen `Decoration`, HTML belgesindeki `body` elemanının stil özelliklerini belirler.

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
    .h1('Merhaba Dünya!'),
    .p('Sayfanın merkezindeyim.'),
  ],
)
```

Bu örnekte sayfanın doğrudan altındaki bileşenler yatay ve dikey olarak ortalanmıştır.

### Theme

`TutisellaTheme`, sayfa içerisinde kullanılan bileşenlerin genel görünümünü belirler.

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

Oluşturduğumuz temayı birden fazla sayfada kullanabiliriz.

```dart
Page(
  path: '/',
  theme: theme,
  builder: (_) => [
    .h1('Ana Sayfa'),
  ],
)
```

`isDarkTheme` parametresinin varsayılan değeri `true` olarak belirlenmiştir. Bu parametre tarayıcıya koyu renk düzeniyle ilgili üst verilerin gönderilmesini kontrol eder. Tema renkleri ise `TutisellaTheme` üzerinden yapılandırılır.

[Kaynak kodu incele | TutisellaTheme](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/theme.dart)

## 7. Harici kaynaklar ve SEO

### Imports

Bir sayfa içerisinde harici yazı tipleri, CSS dosyaları veya JavaScript kütüphaneleri kullanmak isteyebilirsin.

Bu kaynaklar `imports` parametresiyle tanımlanabilir.

```dart
Page(
  path: '/',
  imports: [
    Import.googleFont('Ubuntu Mono'),
    Import.css('/assets/styles.css'),
    Import.js('/assets/script.js'),
  ],
  builder: (_) => [
    .h1('Ana Sayfa'),
  ],
)
```

Tutisella!, tanımlanan kaynakları HTML belgesinin `head` bölümüne ekler.

Desteklenen kaynak türleri arasında `googleFont`, `localFont`, `css`, `js` ve `favicon` bulunur.

[Kaynak kodu incele | Import](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/assets/import.dart)

### SEO

Her sayfa kendisine özgü arama motoru ve sosyal medya bilgilerine sahip olabilir.

```dart
Page(
  path: '/about',
  seo: const Seo(
    title: 'Hakkımızda',
    description: 'Ekibimiz ve çalışmalarımız hakkında bilgiler.',
    language: 'tr',
    keywords: [
      'Tutisella',
      'Dart',
      'Web geliştirme',
    ],
    includeInSitemap: true,
  ),
  builder: (_) => [
    .h1('Hakkımızda'),
  ],
)
```

Tutisella!, `Tutisella().init()` içerisinde tanımlanan genel SEO ayarlarını sayfaya özgü ayarlarla birleştirir.

Böylece bütün sayfalarda ortak olan bilgileri her defasında yeniden tanımlaman gerekmez.

[Kaynak kodu incele | Seo](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/seo.dart)

## 8. Sayfa yaşam döngüsü

Bir sayfanın görüntülenmeye başlaması ve kullanıcı başka bir sayfaya geçtiğinde mevcut sayfanın kapatılması, uygulamanın yönetmesi gereken iki önemli aşamadır.

Tutisella! bu işlemler için `pageStarted` ve `pageClosed` fonksiyonlarını sunar.

```dart
Page(
  path: '/profile',

  pageStarted: () {
    print('Profil sayfası başlatıldı.');
  },

  pageClosed: () {
    print('Profil sayfasından ayrılındı.');
  },

  builder: (_) => [
    .h1('Profil'),
  ],
)
```

### pageStarted

Sayfanın istemci tarafındaki arayüzü hazırlandıktan sonra çalıştırılır.

Aşağıdaki işlemler için kullanılabilir.

- HTTP istekleri gerçekleştirmek.
- Yerel veritabanından bilgi okumak.
- Animasyon başlatmak.
- Zamanlayıcı oluşturmak.
- Belirli bir bileşenin durumunu güncellemek.

```dart
Page(
  path: '/profile',

  pageStarted: () async {
    final result = await Client.send('/api/profile', {});

    if (result == null) {
      State('username').setText('Bilgiler alınamadı.');
      return;
    }

    State('username').setText(
      result['username'] as String? ?? 'Misafir',
    );
  },

  builder: (_) => [
    .h1('Profil'),
    .p('Yükleniyor...', id: 'username'),
  ],
)
```

Bu örnekte sayfa ilk oluşturulduğunda kullanıcıya bir yükleme metni gösterilir. Sunucu yanıtı alındığında ilgili bileşenin içeriği güncellenir.

### pageClosed

Tutisella!'nın yönettiği uygulama içi sayfa geçişlerinde, mevcut sayfadan ayrılırken çalıştırılır.

Özellikle oluşturduğun kaynakları serbest bırakmak için kullanışlıdır.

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
      .p('Hazırlanıyor...', id: 'clock'),
    ],
  );
}
```

Kullanıcı başka bir sayfaya geçtiğinde zamanlayıcı durdurulur. Böylece artık görüntülenmeyen bir sayfa için gereksiz işlemler gerçekleştirilmeye devam edilmez.

Tarayıcı sekmesinin kapatılması veya sayfanın tamamen yeniden yüklenmesi sırasında `pageClosed` fonksiyonunun çalışacağı garanti edilmez. Kritik veri kayıtlarını yalnızca bu fonksiyona bağlamamalısın.

## 9. Sayfa olayları

Yaşam döngüsü fonksiyonlarının yanı sıra tarayıcının oluşturduğu olayları da doğrudan dinleyebilirsin.

```dart
Page(
  path: '/',

  onResize: (details) {
    print('Ekran genişliği: ${Page.info.width}');
  },

  onOnline: (details) {
    print('İnternet bağlantısı sağlandı.');
  },

  onOffline: (details) {
    print('İnternet bağlantısı kesildi.');
  },

  builder: (_) => [
    .h1('Ana Sayfa'),
  ],
)
```

Sık kullanılan sayfa olayları şunlardır.

| Olay | Gerçekleşme koşulu |
|---|---|
| `onLoad` | Sayfanın ve ilgili kaynakların yüklenmesi tamamlandığında |
| `onResize` | Tarayıcı penceresinin boyutu değiştiğinde |
| `onScroll` | Belge kaydırıldığında |
| `onFocus` | Tarayıcı penceresi odak kazandığında |
| `onBlur` | Tarayıcı penceresi odağını kaybettiğinde |
| `onOnline` | Tarayıcı çevrimiçi duruma geçtiğinde |
| `onOffline` | Tarayıcı çevrimdışı duruma geçtiğinde |
| `onVisibilityChange` | Belgenin görünürlük durumu değiştiğinde |
| `onHashChange` | URL içerisindeki fragment değiştiğinde |
| `onPopState` | Tarayıcı geçmişindeki etkin kayıt değiştiğinde |
| `onBeforeUnload` | Belge kapatılmak veya yeniden yüklenmek üzereyken |

Daha özel olay tanımları için `windowEvents` ve `documentEvents` parametrelerinden yararlanabilirsin.

Tarayıcı olaylarının çalışma prensipleri hakkında ayrıntılı bilgiye [MDN Web Events](https://developer.mozilla.org/en-US/docs/Web/Events) dokümanından ulaşabilirsin.

## 10. Page.info ile sayfa bilgilerine erişmek

`Page.info`, mevcut sayfa ve çalışma ortamı hakkında bilgi sağlayan statik bir özelliktir.

Bu özelliğe erişmek için yeni bir `Page` nesnesi oluşturmana gerek yoktur.

```dart
final info = Page.info;
```

Örneğin sayfanın içeriğini kullanıcının ekran genişliğine göre değiştirebiliriz.

```dart
Page(
  path: '/',
  builder: (data) {
    final info = Page.info;

    return [
      .h1('Ana Sayfa'),

      if (info.isMobile)
        .p('Mobil görünüm'),

      if (info.isTablet)
        .p('Tablet görünümü'),

      if (info.isDesktop)
        .p('Masaüstü görünümü'),
    ];
  },
)
```

Tutisella!, `builder` içerisinde okunan ekran bilgilerini takip eder. İlgili değerlerden biri değiştiğinde arayüzün yeniden değerlendirilmesini sağlar.

| Özellik | Açıklama |
|---|---|
| `width`, `height` | Tarayıcının görünüm alanı ölçüleri |
| `screenWidth`, `screenHeight` | Ekran ölçüleri |
| `isMobile` | Genişlik 768 pikselden küçükse |
| `isTablet` | Genişlik 768 ile 1024 piksel arasındaysa |
| `isDesktop` | Genişlik en az 1024 pikselse |
| `isBrowser` | Kod tarayıcı ortamında çalışıyorsa |
| `isDebugMode` | Geliştirme modu etkinse |
| `isStatic` | Statik olarak oluşturulmuş bir sayfadaysa |
| `path` | Mevcut sayfanın adres yolu |
| `queryParameters` | URL sorgu parametreleri |
| `seo` | Mevcut sayfanın SEO bilgileri |

Sunucu tarafında kullanıcının gerçek ekran ölçüleri henüz bilinmediğinden varsayılan olarak 1024×768 değerleri kullanılır. Tarayıcı çalışmaya başladığında gerçek ölçüler elde edilir.

`Page.info` platforma göre farklı implementasyonlar kullanır.

- [PageInfo sınıfı](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page_info.dart)
- [Sunucu implementasyonu](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page_info_server.dart)
- [Tarayıcı implementasyonu](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page_info_web.dart)

## 11. Önbellek ve ön yükleme

Tutisella!, sayfalar arasındaki geçişleri hızlandırmak amacıyla isteğe bağlı bir önbellek sistemi sunar.

```dart
Page(
  path: '/about',
  cacheEnabled: true,
  preloadEnabled: true,
  cacheDuration: const Duration(minutes: 10),
  builder: (_) => [
    .h1('Hakkımızda'),
  ],
)
```

Bu özelliklerin varsayılan değerleri şöyledir.

| Parametre | Varsayılan değer |
|---|---|
| `cacheEnabled` | `false` |
| `preloadEnabled` | `false` |
| `cacheDuration` | 5 dakika |

### Önbellek

Önbellek etkinleştirildiğinde Tutisella!, uygun sayfa yanıtlarını istemci belleğinde saklayabilir.

Sunucu tarafında oluşturulan sayfalar için `ETag` ve `If-None-Match` mekanizmalarından yararlanılır. İçerik değişmemişse sunucu `304 Not Modified` yanıtı döndürebilir.

Böylece aynı HTML içeriğinin tekrar aktarılması önlenebilir.

### Ön yükleme

Kullanıcının ziyaret etmesi muhtemel bir sayfayı önceden yüklemek için aşağıdaki metot kullanılabilir.

```dart
Navigator.preloadPage('/about');
```

Ön yüklemenin çalışabilmesi için hedef sayfanın hem `cacheEnabled` hem de `preloadEnabled` özelliklerinin etkin olması gerekir.

Oturum sistemini kullanan sayfalar, kullanıcıya özel verilerin korunması amacıyla önbelleğe alınmaz.

Bu mekanizmanın ayrıntılarını aşağıdaki kaynaklardan inceleyebilirsin.

- [Tutisella! Navigator](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigator_web.dart)
- [Sunucu önbellek yanıtları](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigation_response.dart)
- [MDN | HTTP Caching](https://developer.mozilla.org/en-US/docs/Web/HTTP/Guides/Caching)

## 12. Statik sayfalar

İçeriği sık değişmeyen ve her ziyaretçi için aynı şekilde oluşturulabilen sayfalar statik olarak dışa aktarılabilir.

```dart
Page(
  path: '/about',
  exportStatic: true,
  builder: (_) => [
    .h1('Hakkımızda'),
    .p('Ekibimiz hakkında bilgiler.'),
  ],
)
```

Üretim derlemesi sırasında bu sayfa aşağıdaki konuma aktarılır.

```text
build/static/about/index.html
```

Statik olarak oluşturulan sayfalar da JavaScript üzerinden kullanıcı etkileşimlerini destekleyebilir. Ancak sunucu tarafında gerçekleştirilen işlemler için ayrıca çalışan bir sunucuya ihtiyaç duyulur.

`/products/:id` gibi dinamik adresler doğrudan statik olarak dışa aktarılamaz. Statik dışa aktarım sırasında sayfanın adresinin önceden belirlenmiş olması gerekir.

[Kaynak kodu incele | StaticExport](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/static_export.dart)

## 13. Sayfa bulunamadığında ne olur?

Tutisella!, ziyaret edilen adresle eşleşen bir sayfa bulamadığında varsayılan bir 404 sayfası oluşturur.

Kendi hata sayfanı tasarlamak için `/404` adresine sahip bir Page tanımlayabilirsin.

```dart
Page notFoundPage() {
  return Page(
    path: '/404',
    seo: const Seo(
      title: 'Sayfa bulunamadı',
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
          .p('Aradığınız sayfa bulunamadı.'),
          .link('/', text: 'Ana sayfaya dön'),
        ],
      ),
    ],
  );
}
```

Bu sayfayı diğer sayfaların gibi `pages()` fonksiyonuna eklemen yeterlidir.

```dart
List<Page> pages() => [
  homePage(),
  aboutPage(),
  notFoundPage(),
];
```

Tutisella!, eşleşmeyen adresler için bu sayfayı kullanır ve HTTP durum kodunu `404` olarak belirler.

Dinamik adreslerde ise önemli bir ayrıntı bulunur. `/books/:id` rotası tanımlandığında `/books/999` adresi geçerli bir rota eşleşmesidir. Ancak veri kaynağında 999 numaralı bir kitabın bulunup bulunmadığını framework kendiliğinden bilemez.

Bu tür durumlarda kaydın varlığını sunucu tarafında kontrol etmek ve uygun HTTP yanıtını oluşturmak uygulamanın sorumluluğundadır.