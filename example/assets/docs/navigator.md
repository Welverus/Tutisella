# Navigator ile Gezinme!

Bir web uygulamasında kullanıcıların farklı sayfalar arasında hareket edebilmesi gerekir. Bir ürünün detaylarını görüntülemek, giriş yaptıktan sonra kullanıcı paneline geçmek veya daha önce ziyaret edilen bir sayfaya geri dönmek bu işlemlere örnek olarak gösterilebilir.

Tutisella! içerisinde sayfalar arasındaki geçişleri `Navigator` sınıfıyla yönetebiliriz.

`Navigator`, sayfa geçişlerinin yanı sıra tarayıcı geçmişinin yönetilmesi, sayfaların önceden yüklenmesi, önbelleğe alınması ve kaydırma konumlarının korunması gibi işlemleri de üstlenir.

## 1. Navigator nedir?

`Navigator`, Tutisella!'nın istemci tarafında çalışan gezinme sınıfıdır.

Bütün metotları statik olarak tanımlandığı için bir `Navigator` nesnesi oluşturmana gerek yoktur.

```dart
Navigator.goPage('/about');
```

Bu ifade, kullanıcının `/about` adresine gitmesini sağlar.

Örneğin bir butona tıklandığında profil sayfasını açabiliriz.

```dart
Block.button(
  text: 'Profilimi görüntüle',
  onClick: (details) {
    Navigator.goPage('/profile');
  },
)
```

Tutisella!, uygun koşullarda mevcut HTML belgesini tamamen yeniden yüklemeden hedef sayfayı oluşturabilir. Böylece bağımsız adreslere sahip sayfalar arasında SPA (Single Page Application) benzeri bir gezinme deneyimi sunar.

> `Navigator` tarayıcı ortamında çalışır. Sunucu tarafında gerçekleştirilecek HTTP yönlendirmeleri için `handle` ve `Response` sınıflarından yararlanmalısın.

[Kaynak kodu incele | Navigator sınıfı](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigator_web.dart)

## 2. Navigator metotları ve özellikleri

`Navigator` sınıfının sunduğu bütün genel metotlar ve özellikler aşağıdaki tabloda yer almaktadır.

| Metot veya özellik | Dönüş türü | Görevi |
|---|---|---|
| `goPage(path)` | `Future<bool>` | Belirtilen adrese gider. |
| `replacePage(path)` | `Future<bool>` | Mevcut geçmiş kaydını değiştirerek başka bir sayfaya geçer. |
| `backPage()` | `void` | Tarayıcı geçmişinde geri gider. |
| `forwardPage()` | `void` | Tarayıcı geçmişinde ileri gider. |
| `reloadPage()` | `Future<bool>` | Mevcut sayfayı güncel içeriğiyle yeniden yükler. |
| `preloadPage(path)` | `Future<bool>` | Hedef sayfayı önceden yüklemeyi dener. |
| `clearPageCache()` | `void` | Sayfa önbelleğini temizler. |
| `isNavigating` | `bool` | Devam eden bir uygulama içi gezinme isteği olup olmadığını bildirir. |
| `cacheCount` | `int` | Önbellekte bulunan geçerli sayfa sayısını verir. |

## 3. GoPage ile sayfa değiştirmek

`goPage()` metodu, belirtilen adrese geçiş yapmak için kullanılır.

İki farklı sayfadan oluşan basit bir uygulama hazırlayalım.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      Block.h1('Ana Sayfa'),

      Block.button(
        text: 'Hakkımızda',
        onClick: (details) {
          Navigator.goPage('/about');
        },
      ),
    ],
  ),

  Page(
    path: '/about',
    builder: (data) => [
      Block.h1('Hakkımızda'),

      Block.button(
        text: 'Ana sayfaya dön',
        onClick: (details) {
          Navigator.goPage('/');
        },
      ),
    ],
  ),
];
```

Kullanıcı Hakkımızda butonuna tıkladığında tarayıcının adresi `/about` olarak değişir ve ilgili sayfanın içeriği görüntülenir.

### Asenkron kullanımı

`goPage()` metodu geriye bir `Future<bool>` döndürür.

```dart
Block.button(
  text: 'Profilime git',
  onClick: (details) async {
    final result = await Navigator.goPage('/profile');

    if (!result) {
      print('Sayfa geçişi gerçekleştirilemedi.');
    }
  },
)
```

Geçiş isteği iptal edildiğinde veya işlenemediğinde `false` değeri dönebilir.

`true` değeri, gezinme işleminin gerçekleştirildiğini veya tarayıcının standart gezinme mekanizmasına devredildiğini belirtir. Hedef sunucunun mutlaka başarılı bir HTTP yanıtı verdiğini garanti etmez.

### Harici adreslere gitmek

`goPage()` farklı bir internet sitesine gitmek için de kullanılabilir.

```dart
Navigator.goPage(
  'https://github.com/Welverus/Tutisella',
);
```

Harici HTTP ve HTTPS adreslerinde tarayıcının standart gezinme mekanizması kullanılır.

## 4. ReplacePage ve tarayıcı geçmişi

`goPage()` ve `replacePage()` metotlarının arasındaki temel fark, tarayıcı geçmişini nasıl yönettikleridir.

Bir kullanıcının sırasıyla aşağıdaki sayfaları ziyaret ettiğini düşünelim.

```text
Ana Sayfa → Giriş Yap → Kullanıcı Paneli
```

Kullanıcı başarılı bir şekilde giriş yaptıktan sonra aşağıdaki işlemi gerçekleştirirsek:

```dart
Navigator.goPage('/dashboard');
```

Tarayıcı geçmişi şu şekilde olacaktır.

```text
/
└── /login
    └── /dashboard
```

Kullanıcı tarayıcının geri düğmesine bastığında `/login` adresine dönecektir.

Ancak giriş işleminin ardından aşağıdaki metodu kullanabiliriz.

```dart
Navigator.replacePage('/dashboard');
```

Bu durumda mevcut `/login` kaydı `/dashboard` ile değiştirilir.

```text
/
└── /dashboard
```

Kullanıcı geri düğmesine bastığında ana sayfaya döner.

| Kullanım | Tarayıcı geçmişindeki davranış |
|---|---|
| `goPage('/profile')` | Farklı bir adrese geçerken yeni bir kayıt oluşturur. |
| `replacePage('/profile')` | Mevcut kaydı değiştirir. |

`replacePage()` özellikle aşağıdaki durumlarda kullanışlıdır.

- Başarılı bir giriş işleminin ardından kullanıcı paneline geçmek.
- Kayıt işlemi tamamlandıktan sonra profil sayfasını açmak.
- Geçici bir yükleme ekranından ayrılmak.
- Arama filtreleri değiştiğinde gereksiz geçmiş kayıtlarının oluşmasını önlemek.

Bu işlemler tarayıcının History API mekanizması üzerinden gerçekleştirilir.

- [MDN | History.pushState](https://developer.mozilla.org/en-US/docs/Web/API/History/pushState)
- [MDN | History.replaceState](https://developer.mozilla.org/en-US/docs/Web/API/History/replaceState)

## 5. Tarayıcı geçmişinde hareket etmek

### BackPage

Tarayıcı geçmişindeki önceki kayda dönmek için kullanılır.

```dart
Block.button(
  text: 'Geri dön',
  onClick: (details) {
    Navigator.backPage();
  },
)
```

### ForwardPage

Tarayıcı geçmişindeki ileri kayda gitmek için kullanılır.

```dart
Block.button(
  text: 'İleri git',
  onClick: (details) {
    Navigator.forwardPage();
  },
)
```

Aşağıdaki gezinme geçmişine sahip olduğumuzu düşünelim.

```text
Ana Sayfa → Kitaplar → Kitap Detayları
```

Kitap detayları sayfasındayken `backPage()` çağırırsak kitaplar sayfasına döneriz.

```text
Ana Sayfa → [Kitaplar] → Kitap Detayları
```

Ardından `forwardPage()` çağırırsak tekrar kitap detaylarına ulaşırız.

```text
Ana Sayfa → Kitaplar → [Kitap Detayları]
```

Bu metotlar tarayıcının kendi geçmişini kullanır. Dolayısıyla kullanıcının geçmişinde uygulamanın dışındaki internet siteleri de bulunabilir.

Kullanıcının kesin olarak belirli bir sayfaya ulaşmasını istiyorsan ilgili adresi `goPage()` veya `replacePage()` üzerinden açıkça belirtmelisin.

## 6. ReloadPage ile sayfayı yenilemek

Mevcut sayfanın güncel içeriğini almak için `reloadPage()` metodunu kullanabilirsin.

```dart
Block.button(
  text: 'Yenile',
  onClick: (details) async {
    await Navigator.reloadPage();
  },
)
```

Bu metot mevcut adresi yeniden yüklerken Tutisella!'nın sayfa önbelleğindeki mevcut kopyasını kullanmaz ve tarayıcı geçmişine yeni bir kayıt eklemez.

Özellikle sunucu tarafında değiştirilmiş verilerin yeniden alınması gerektiğinde kullanışlıdır.

### ReloadPage ve setState arasındaki fark

Her iki yöntem de görüntülenen içeriğin değişmesine neden olabilir. Ancak çalışma prensipleri farklıdır.

| Özellik | `setState()` | `Navigator.reloadPage()` |
|---|---|---|
| Mevcut arayüzü yeniden değerlendirir | Evet | Evet |
| Sunucudan güncel sayfa içeriğini ister | Hayır | Evet |
| Mevcut adresi korur | Evet | Evet |
| Yeni geçmiş kaydı oluşturur | Hayır | Hayır |
| Sayfa geçişi yaşam döngüsünü çalıştırır | Hayır | Uygulama içi yenilemede evet |

Örneğin bir sayaç değerini değiştirdiğinde `setState()`, sunucuda güncellenen bir ürün listesini yeniden almak istediğinde `reloadPage()` kullanabilirsin.

## 7. Dinamik sayfalar arasında gezinmek

Tutisella!'nın dinamik sayfa adresleri `Navigator` tarafından desteklenir.

Bir kitap detay sayfası tanımlayalım.

```dart
Page(
  path: '/books/:id',
  builder: (data) {
    final id = data['routeParams']['id'] as String;

    return [
      Block.h1('Kitap Detayları'),
      Block.p('Kitap numarası: $id'),
    ];
  },
)
```

Ardından istediğimiz kitabın sayfasına geçebiliriz.

```dart
Navigator.goPage('/books/42');
```

Bu durumda `routeParams` aşağıdaki veriyi içerir.

```json
{
  "id": "42"
}
```

Gerçek bir uygulamada adresi değişkenlerden elde edebiliriz.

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

Oluşturduğumuz fonksiyonu farklı kitaplar için kullanabiliriz.

```dart
Page(
  path: '/books',
  builder: (data) => [
    bookButton('42', 'Çalıkuşu'),
    bookButton('43', 'İnce Memed'),
    bookButton('44', 'Kürk Mantolu Madonna'),
  ],
)
```

Böylece tek bir dinamik `Page` tanımıyla farklı kitaplara ait sayfalar arasında geçiş gerçekleştirebiliriz.

### Query parametreleri

Gezinme sırasında URL üzerinden ek parametreler göndermek de mümkündür.

```dart
Navigator.goPage('/search?q=dart&page=2');
```

Kullanıcıdan alınan değerlerle bir adres oluştururken Dart'ın `Uri` sınıfından yararlanabilirsin.

```dart
final url = Uri(
  path: '/search',
  queryParameters: {
    'q': 'Dart Programlama',
    'page': '2',
  },
);

Navigator.goPage(url.toString());
```

`Uri` sınıfı, boşluklar ve özel karakterler için gerekli URL kodlama işlemlerini gerçekleştirir.

Sunucu tarafında bu parametrelere `handle` içerisinde `request.url.queryParameters` üzerinden erişebilirsin.

## 8. Sayfa içerisindeki belirli bir bölüme gitmek

Bir URL içerisinde `#` karakterinden sonra bulunan bölüme **fragment** adı verilir.

Fragment kullanarak bir sayfanın içerisindeki belirli bir HTML elemanına ulaşabiliriz.

```dart
Page(
  path: '/article',
  builder: (data) => [
    Block.h1('Dart Programlama'),

    Block.button(
      text: 'Yorumlara git',
      onClick: (details) {
        Navigator.goPage('/article#comments');
      },
    ),

    Block.p('Makale içeriği...'),

    Block.h2(
      'Yorumlar',
      id: 'comments',
    ),
  ],
)
```

Kullanıcı butona tıkladığında Tutisella! `comments` kimliğine sahip elemanı bulur ve görünür alana kaydırır.

Mevcut adres ile hedef adres arasındaki tek fark fragment olduğunda Tutisella! sayfanın HTML içeriğini yeniden istemeden bu işlemi gerçekleştirebilir.

```dart
Navigator.goPage('#comments');
```

Bu özellik özellikle uzun dokümantasyon sayfalarında, makalelerde ve içindekiler bölümlerinde kullanışlıdır.

## 9. Block.link ve Navigator ilişkisi

Bir sayfaya geçiş yapmak için her zaman bir buton ve `onClick` fonksiyonu tanımlaman gerekmez.

Tutisella! bunun için hazır bir bağlantı bileşeni sunar.

```dart
Block.link(
  '/about',
  text: 'Hakkımızda',
)
```

Bu bileşen HTML tarafında bir `a` elemanı oluşturur.

```html
<a href="/about" data-tutisella-navigate="1">
  Hakkımızda
</a>
```

`data-tutisella-navigate` niteliği, bağlantının uygun koşullarda Tutisella!'nın gezinme sistemi tarafından yönetilebileceğini belirtir.

Kullanıcı bağlantıya tıkladığında Tutisella! hedef adresi değerlendirir ve uygun bir uygulama içi sayfa bulunuyorsa `Navigator.goPage()` üzerinden geçiş gerçekleştirir.

### Standart tarayıcı davranışını kullanmak

Bir bağlantının doğrudan tarayıcı tarafından yönetilmesini istiyorsan `native` parametresini kullanabilirsin.

```dart
Block.link(
  '/about',
  text: 'Hakkımızda',
  native: true,
)
```

### Yeni sekmede açmak

```dart
Block.link(
  'https://github.com/Welverus/Tutisella',
  text: 'GitHub üzerinden incele',
  target: '_blank',
)
```

`target: '_blank'` kullanıldığında Tutisella! varsayılan olarak `rel="noopener noreferrer"` niteliğini de ekler.

### Gezinme menüsü oluşturmak

Birden fazla bağlantıyı `Block.nav()` içerisinde gruplayabiliriz.

```dart
Block.nav(
  label: 'Ana Menü',
  contents: [
    Block.link('/', text: 'Ana Sayfa'),
    Block.link('/books', text: 'Kitaplar'),
    Block.link('/about', text: 'Hakkımızda'),
    Block.link('/contact', text: 'İletişim'),
  ],
)
```

Normal sayfa bağlantılarında `Block.link()` kullanmak, tarayıcının bağlantı kopyalama ve yeni sekmede açma gibi yerleşik özelliklerini korur.

Bir işlem sonucunda programatik olarak sayfa değiştirmek istediğinde ise `Navigator` metotlarından yararlanabilirsin.

[Kaynak kodu incele | Navigation ve Block.link](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/navigation.dart)

## 10. Sayfa önbelleği

Bir kullanıcının aynı sayfaları tekrar tekrar ziyaret ettiği bir uygulama düşünelim.

Her geçişte aynı HTML içeriğinin yeniden aktarılması ağ trafiğini artırabilir. Tutisella!, uygun sayfa içeriklerini istemci belleğinde saklayarak bu maliyeti azaltabilen bir önbellek mekanizması sunar.

Önbellek davranışı her sayfa için ayrı ayrı yapılandırılabilir.

```dart
Page(
  path: '/about',
  cacheEnabled: true,
  cacheDuration: const Duration(minutes: 10),
  builder: (data) => [
    Block.h1('Hakkımızda'),
    Block.p('Kurumsal bilgilerimiz.'),
  ],
)
```

| Parametre | Varsayılan değer | Görevi |
|---|---|---|
| `cacheEnabled` | `false` | Sayfanın önbelleğe alınmasına izin verir. |
| `cacheDuration` | 5 dakika | Sayfanın önbellekte tutulabileceği süreyi belirler. |
| `preloadEnabled` | `false` | Sayfanın önceden yüklenmesine izin verir. |

### Önbellek nasıl çalışır?

Sunucu tarafından oluşturulan ve önbelleğe alınmasına izin verilen sayfalarda Tutisella! HTTP'nin `ETag` mekanizmasından yararlanır.

Sunucu, oluşturduğu HTML içeriğinin SHA-256 özetinden bir `ETag` değeri üretir.

Kullanıcı aynı sayfayı yeniden ziyaret ettiğinde istemci önbellekteki içeriğin doğrulama bilgisini sunucuya gönderir.

```http
If-None-Match: "abc123"
```

İçerik değişmemişse sunucu aşağıdaki durum koduyla yanıt verebilir.

```http
304 Not Modified
```

Bu durumda istemci daha önce sakladığı HTML içeriğini kullanır.

İçerik değişmişse sunucu güncel HTML belgesini gönderir ve önbellek yenilenir.

```text
Sayfa isteği
     │
     ▼
Önbellekte kayıt var mı?
     │
     ├── Hayır → HTML içeriğini al
     │
     └── Evet → Sunucuda doğrula
                    │
                    ├── 304 → Önbellekteki içeriği kullan
                    │
                    └── 200 → Yeni içeriği kullan
```

Dolayısıyla önbelleğin etkin olması her zaman HTTP isteğinin ortadan kalkacağı anlamına gelmez. İçeriğin güncelliği doğrulanırken aynı HTML belgesinin yeniden aktarılması önlenebilir.

### Önbellekteki sayfa sayısını öğrenmek

```dart
final count = Navigator.cacheCount;

print('Önbellekte $count sayfa bulunuyor.');
```

### Önbelleği temizlemek

```dart
Navigator.clearPageCache();
```

Bu işlem Tutisella!'nın gezinme önbelleğini temizler ve devam eden ön yükleme işlemlerini iptal eder.

Tarayıcı geçmişi, IndexedDB verileri ve diğer depolama alanları bu işlemden etkilenmez.

### Önbellek sınırları

Mevcut Navigator uygulamasında bellek tüketimini sınırlandırmak amacıyla bazı üst sınırlar bulunmaktadır.

| Özellik | Üst sınır |
|---|---|
| Önbellekteki sayfa sayısı | 12 |
| Toplam HTML uzunluğu | 2.097.152 karakter |
| Tek sayfanın HTML uzunluğu | 524.288 karakter |
| Önbellek süresi | 30 dakika |
| Eş zamanlı ön yükleme | 2 |

Oturum bilgilerini kullanan sunucu yanıtları ve `Cache-Control: no-store` başlığına sahip yanıtlar gezinme önbelleğine alınmaz.

- [Kaynak kodu incele | Navigator önbellek mekanizması](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigator_web.dart)
- [Kaynak kodu incele | NavigationResponse](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigation_response.dart)
- [MDN | ETag](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/ETag)

## 11. PreloadPage ile sayfaları önceden yüklemek

Ön yükleme veya İngilizce karşılığıyla **preloading**, kullanıcının ziyaret etmesi muhtemel bir sayfanın içeriğini henüz o sayfaya geçmeden hazırlama işlemidir.

Bir kitap listesini görüntüleyen kullanıcının kitap detaylarına gitme ihtimalinin yüksek olduğunu düşünelim.

Öncelikle hedef sayfada gerekli özellikleri etkinleştirelim.

```dart
Page(
  path: '/books/:id',
  cacheEnabled: true,
  preloadEnabled: true,
  cacheDuration: const Duration(minutes: 5),
  builder: (data) {
    final id = data['routeParams']['id'];

    return [
      Block.h1('Kitap Detayları'),
      Block.p('Kitap numarası: $id'),
    ];
  },
)
```

Artık ilgili sayfayı önceden yüklemeyi deneyebiliriz.

```dart
final result = await Navigator.preloadPage('/books/42');

if (result) {
  print('Kitap sayfası önbellekte hazır.');
}
```

Bu işlem kullanıcının bulunduğu sayfayı veya tarayıcı geçmişini değiştirmez.

### Fare hareketleriyle otomatik ön yükleme

Tutisella! uygun `Block.link()` bağlantılarında otomatik ön yükleme desteği sunar.

```dart
Block.link(
  '/books/42',
  text: 'Çalıkuşu',
)
```

Kullanıcı fare imlecini bağlantının üzerine getirdiğinde Tutisella! hedef sayfanın ön yükleme ayarlarını kontrol eder.

Fare bağlantının üzerinde yaklaşık 100 milisaniye kaldığında ön yükleme işlemi başlatılabilir.

Bu davranış sayesinde kullanıcının bağlantıya tıklamasından önce hedef sayfanın içeriği hazırlanmaya başlanır.

Ön yüklemenin çalışabilmesi için hedef sayfada aşağıdaki koşullar sağlanmalıdır.

```dart
cacheEnabled: true,
preloadEnabled: true,
```

Ayrıca önbellek süresinin sıfırdan büyük olması ve sunucu yanıtının önbelleğe alınmaya uygun olması gerekir.

Her bağlantının önceden yüklenmesi gereksiz ağ trafiğine neden olabilir. Bu özelliği ziyaret edilme olasılığı yüksek sayfalarda kullanmak daha verimlidir.

[Kaynak kodu incele | Ön yükleme algoritması](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/navigator/navigator_web.dart#L423-L470)

## 12. IsNavigating ile geçiş durumunu kontrol etmek

Bir sayfa geçişi devam ederken kullanıcının yeni bir geçiş başlatmasını engellemek isteyebilirsin.

`isNavigating` özelliği bu amaçla kullanılabilir.

```dart
Block.button(
  text: 'Kitapları görüntüle',
  onClick: (details) async {
    if (Navigator.isNavigating) return;

    await Navigator.goPage('/books');
  },
)
```

Bu örnekte devam eden bir gezinme isteği varsa yeni bir işlem başlatılmasını engelledik.

Tutisella! kendi içerisinde de eş zamanlı gezinme isteklerini yönetir. Yeni bir gezinme işlemi başlatıldığında devam eden önceki uygulama içi geçiş isteği iptal edilebilir.

Bu mekanizma, daha önce başlatılmış ancak geç tamamlanmış bir isteğin kullanıcının son seçtiği sayfanın üzerine yazmasını önlemeye yardımcı olur.

## 13. Sayfa yaşam döngüsü ve gezinme

Tutisella! içerisinde sayfa geçişleri sırasında `Page` sınıfına ait iki önemli yaşam döngüsü fonksiyonundan yararlanabiliriz.

- `pageStarted`
- `pageClosed`

```dart
Page(
  path: '/profile',

  pageStarted: () {
    print('Profil sayfası başlatıldı.');
  },

  pageClosed: () {
    print('Profil sayfasından ayrılındı.');
  },

  builder: (data) => [
    Block.h1('Profil'),
  ],
)
```

`pageStarted`, sayfanın istemci tarafında hazırlanmasının ardından çalıştırılır.

`pageClosed` ise Tutisella! tarafından yönetilen bir uygulama içi sayfa değişiminde mevcut sayfadan ayrılırken çalıştırılır.

Örneğin belirli aralıklarla veri alan bir zamanlayıcı oluşturabiliriz.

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
          print('Veriler kontrol ediliyor.');
        },
      );
    },

    pageClosed: () {
      timer?.cancel();
      timer = null;
    },

    builder: (data) => [
      Block.h1('Kontrol Paneli'),
    ],
  );
}
```

Kullanıcı kontrol paneline girdiğinde zamanlayıcı başlatılır. Uygulama içi bir geçişle başka bir sayfaya gidildiğinde zamanlayıcı durdurulur.

Tarayıcı sekmesinin kapatılması veya harici bir internet sitesine geçilmesi gibi durumlarda `pageClosed` fonksiyonunun çalışacağı garanti edilmez.

## 14. Navigator arka planda nasıl çalışıyor?

Tutisella! içerisinde bir sayfadan diğerine geçiş gerçekleştirildiğinde istemci tarafında çeşitli işlemler yürütülür.

Örneğin aşağıdaki metodu çağırdığımızı düşünelim.

```dart
await Navigator.goPage('/books/42');
```

Tutisella! öncelikle hedef adresi ve uygulamada kayıtlı sayfaları değerlendirir.

Uygulama içi geçişe uygun bir sayfa bulunduğunda genel olarak aşağıdaki işlemler gerçekleştirilir.

```text
Navigator.goPage('/books/42')
           │
           ▼
   Hedef adresi doğrula
           │
           ▼
   Kayıtlı sayfayı bul
           │
           ▼
   Önbelleği değerlendir
           │
           ▼
   Sayfa içeriğini al
           │
           ▼
   HTML belgesini doğrula
           │
           ▼
   Tarayıcı geçmişini güncelle
           │
           ▼
   Önceki sayfanın durumunu temizle
           │
           ▼
       pageClosed()
           │
           ▼
   Yeni HTML içeriğini yerleştir
           │
           ▼
   Block ve olay bağlantılarını oluştur
           │
           ▼
   Kaydırma konumunu ayarla
           │
           ▼
       pageStarted()
```

Geçiş sırasında önceki sayfaya ait olay dinleyicileri, geçici State değişiklikleri, açık modal pencereler, bildirimler ve çalışan animasyonlar temizlenir.

Yeni sayfanın HTML içeriği oluşturulurken belge başlığı, meta etiketleri ve sayfa verileri de güncellenir.

### Her geçiş uygulama içerisinde mi gerçekleşir?

Tutisella! bazı durumlarda tarayıcının standart sayfa yükleme mekanizmasına başvurur.

Örneğin:

- Hedef adres kayıtlı bir sayfayla eşleşmiyorsa,
- Hedef sayfa farklı bir uygulama derlemesine aitse,
- Sayfalar arasında uyumsuz JavaScript veya stil dosyaları bulunuyorsa,
- Sunucudan beklenen HTML belge yapısı alınamıyorsa,
- Hedef adres harici bir internet sitesine aitse.

Bu kontroller, mevcut uygulama ile uyumsuz bir HTML belgesinin çalışan arayüze yerleştirilmesini önlemeye yardımcı olur.

### Kaydırma konumunun korunması

Uzun bir kitap listesinin ortalarına kadar ilerlediğini ve bir kitabın detaylarına girdiğini düşünelim.

Geri döndüğünde listenin en başından devam etmek kullanıcı deneyimini olumsuz etkileyebilir.

Tutisella!, tarayıcı geçmişindeki kayıtlara ait yatay ve dikey kaydırma konumlarını saklar. Geçmiş üzerinden geri veya ileri gidildiğinde kayıtlı konumu geri yüklemeye çalışır.

Mevcut uygulamada en fazla 50 geçmiş kaydına ait kaydırma konumu saklanmaktadır.

- [Kaynak kodu incele | Sayfa geçiş algoritması](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/navigator/navigator_web.dart#L559-L706)
- [Kaynak kodu incele | Tarayıcı olayları ve geçmiş yönetimi](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/navigator/navigator_web.dart#L728-L844)
- [MDN | History API ile çalışmak](https://developer.mozilla.org/en-US/docs/Web/API/History_API/Working_with_the_History_API)

## Özet

Tutisella! içerisinde gezinme işlemlerini gerçekleştirirken ihtiyacına uygun metodu seçebilirsin.

| Gerçekleştirmek istediğin işlem | Kullanım |
|---|---|
| Başka bir sayfaya gitmek | `Navigator.goPage('/about')` |
| Mevcut geçmiş kaydını değiştirmek | `Navigator.replacePage('/about')` |
| Geçmişte geri gitmek | `Navigator.backPage()` |
| Geçmişte ileri gitmek | `Navigator.forwardPage()` |
| Mevcut sayfayı yenilemek | `Navigator.reloadPage()` |
| Bir sayfayı önceden yüklemek | `Navigator.preloadPage('/about')` |
| Sayfa önbelleğini temizlemek | `Navigator.clearPageCache()` |
| Gezinme durumunu öğrenmek | `Navigator.isNavigating` |
| Önbellekteki sayfa sayısını öğrenmek | `Navigator.cacheCount` |
| Belirli bir HTML elemanına gitmek | `Navigator.goPage('#comments')` |
| Standart bir bağlantı oluşturmak | `Block.link('/about')` |
| Tarayıcının doğal gezinmesini kullanmak | `Block.link('/about', native: true)` |

`Navigator` sınıfı, Tutisella!'nın sunucu tarafında oluşturulan sayfa yapısını tarayıcının geçmiş, önbellek ve DOM mekanizmalarıyla bir araya getirerek uygulama içi gezinmeyi yönetir.