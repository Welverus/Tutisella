# Tutisella!'da Her Şey

Bir web uygulamasını oluşturan temel unsurları düşünelim. Kullanıcının ziyaret edebileceği sayfalar, bu sayfalarda bulunan başlıklar, metinler, görseller, butonlar ve bunların nasıl yerleştirileceğini belirleyen düzenler.

Tutisella!, bütün bu yapıları iki temel sınıf etrafında şekillendirir.

- **Page**, bir web sayfasını temsil eder.
- **Block**, sayfanın arayüzünü oluşturan bir bileşeni temsil eder.

Tutisella! ile uygulama geliştirirken karşılaşacağın pek çok yapı, doğrudan veya dolaylı olarak bu iki sınıfla ilişkilidir. Bu nedenle öncelikle bu sınıfların görevlerini ve birbirleriyle olan ilişkilerini anlamak gerekir.

## 1. Page nedir?

Bir web sayfası, ekranda gördüğümüz içeriklerin yanı sıra bir adrese, başlığa, açıklamaya, temaya ve çeşitli davranışlara sahiptir.

Tutisella!'da bütün bu özellikler `Page` sınıfı içerisinde tanımlanır.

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

Bu örnekte birbirinden farklı üç sorumluluk bulunur.

| Özellik | Sorumluluk |
|---|---|
| `path` | Sayfanın hangi adreste görüntüleneceğini belirler. |
| `seo` | Sayfanın başlık, açıklama ve diğer üst verilerini tanımlar. |
| `builder` | Sayfanın arayüzünü oluşturur. |

Örneğin `Seo` içerisinde tanımladığımız `title`, tarayıcı sekmesinde görüntülenen sayfa başlığını belirler. `Block.h1()` ise sayfanın gövdesinde kullanıcıya gösterilen bir başlık oluşturur.

Her ikisi de başlık olmasına rağmen HTML belgesi içerisinde farklı görevler üstlenir.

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

Yukarıdaki HTML, örneğin sadeleştirilmiş karşılığıdır.

`Page` sınıfının sahip olduğu bütün özellikleri [Tutisella! kaynak kodundaki page.dart dosyasından](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page.dart) inceleyebilirsin.

## 2. Block nedir?

`Block`, Tutisella!'nın temel arayüz birimidir. Bir HTML elemanının türünü, içeriğini, görünümünü, niteliklerini ve sahip olduğu etkileşimleri tanımlayabilir.

Örneğin bir paragraf oluşturmak istediğimizi düşünelim.

```dart
Block(
  tag: 'p',
  text: 'Merhaba Dünya!',
)
```

Bu tanımlama sonucunda oluşturulan HTML elemanının temel karşılığı şöyledir.

```html
<p>Merhaba Dünya!</p>
```

Aynı işlemi Tutisella!'nın sunduğu hazır metotlarla da gerçekleştirebiliriz.

```dart
Block.p('Merhaba Dünya!')
```

Her iki kullanım da bir `Block` nesnesi oluşturur.

`Block` sınıfının temel özelliklerinden bazıları şunlardır.

| Özellik | Açıklama |
|---|---|
| `tag` | Oluşturulacak HTML elemanının türü. |
| `id` | Bileşenin benzersiz kimliği. |
| `text` | Bileşenin metin içeriği. |
| `contents` | Bileşenin içerisinde bulunan diğer bileşenler. |
| `decoration` | Bileşenin görsel özellikleri. |
| `attributes` | HTML nitelikleri ve olay tanımları. |
| `className` | Bileşenin CSS sınıfı. |
| `onClick` | Tıklama gerçekleştiğinde çalıştırılacak fonksiyon. |

Burada önemli bir ayrıntı bulunmaktadır. Tutisella!'daki `Block` kavramı, CSS'teki `display: block` özelliğinden bağımsızdır. Bir `span`, `button`, `img` veya `input` elemanı da Tutisella! içerisinde bir Block olarak temsil edilir.

İlgili kaynak kodu [block.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/block.dart) dosyasında bulabilirsin.

## 3. Neden her şey Block?

Bir başlık, bir buton ve bir görsel birbirinden oldukça farklı özelliklere sahiptir. Buna rağmen arayüz içerisinde birlikte bulunabilmeleri ve aynı yöntemlerle yönetilebilmeleri gerekir.

Aşağıdaki örneği inceleyelim.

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

Bu listede dört farklı HTML elemanı bulunmaktadır. Ancak Dart açısından her birinin dönüş türü `Block` olduğu için tamamını aynı liste içerisinde saklayabiliyoruz.

Bu ortak yapı sayesinde:

- Farklı bileşenler aynı veri yapısı içerisinde tutulabilir.
- Bileşenler birbirlerinin içerisine yerleştirilebilir.
- Arayüzler Dart fonksiyonlarıyla tekrar kullanılabilir hâle getirilebilir.
- Bütün bileşenler ortak bir HTML oluşturma sürecinden geçirilebilir.
- Durum yönetimi farklı bileşen türlerine uygulanabilir.

Bu yaklaşım, framework'ün her bileşen türü için tamamen bağımsız bir arayüz yönetim sistemi geliştirmesine duyulan ihtiyacı azaltır.

### Hazır bileşenler nasıl çalışıyor?

Tutisella!'da `Block.h1()`, `Block.image()` veya `Block.button()` gibi ifadeler kullandığında arka planda ilgili bileşeni oluşturan yardımcı metotlar çalıştırılır.

Örneğin `Block` sınıfı içerisinde aşağıdaki tanımlamalar bulunur.

```dart
static const h1 = Text.h1;
static const p = Text.p;
static const row = Layout.row;
static const column = Layout.column;
static const button = Button.create;
static const image = Media.image;
```

Bu nedenle aşağıdaki iki kullanım aynı bileşeni oluşturur.

```dart
Block.h1('Merhaba Dünya!')
```

```dart
Text.h1('Merhaba Dünya!')
```

Tutisella!, farklı kategorilere ayrılmış bileşenlere `Block` üzerinden ortak bir erişim noktası sunar.

Bu yapıların nasıl oluşturulduğunu ilgili kaynak dosyalarından inceleyebilirsin.

- [Text | Metin bileşenleri](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/text.dart)
- [Layout | Yerleşim bileşenleri](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/layout.dart)
- [Button | Buton bileşenleri](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/button.dart)
- [Media | Medya bileşenleri](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/media.dart)
- [Input | Girdi bileşenleri](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/input.dart)

## 4. Block ağacı

Bir web sayfasındaki elemanlar çoğunlukla hiyerarşik bir ilişkiye sahiptir. Bir kartın içerisinde görsel, başlık ve açıklama bulunabilir. Kartın kendisi de başka bir yerleşim elemanının içerisinde bulunabilir.

Tutisella!'da bu ilişki `contents` özelliğiyle kurulur.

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

Bu kodun oluşturduğu arayüz yapısını bir ağaç biçiminde gösterebiliriz.

```text
Column
├── H1
└── Row
    ├── Image
    └── Column
        ├── H2
        └── P
```

Bu yapıda başka bileşenleri içerisinde barındıran bileşenlere üst bileşen, onların içerisinde bulunan bileşenlere ise alt bileşen diyebiliriz.

Bir Block'un `contents` özelliği yine `List<Block>` türündedir. Bu sayede arayüz, ihtiyaç duyulan derinlikte oluşturulabilir.

Ancak HTML kuralları geçerliliğini korur. Örneğin `img`, `input` ve `br` gibi HTML elemanları alt eleman barındıramaz.

Bu hiyerarşik yaklaşım, tarayıcıların HTML belgelerini temsil etmek için kullandığı [Document Object Model (DOM)](https://developer.mozilla.org/en-US/docs/Web/API/Document_Object_Model/Introduction) yapısıyla doğrudan ilişkilidir.

## 5. Kendi bileşenlerini oluşturmak

Bir uygulamanın farklı bölümlerinde aynı arayüzü kullanmak isteyebilirsin. Örneğin bir kitap satış sitesinde her kitap için benzer bir kart tasarımı bulunacaktır.

Tutisella!'da kendi bileşenini oluşturmak için `Block` döndüren bir Dart fonksiyonu yazman yeterlidir.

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

Artık bu bileşeni farklı verilerle istediğimiz kadar kullanabiliriz.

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

Kartların görünümünü değiştirmek istediğimizde yalnızca `bookCard()` fonksiyonunu düzenlememiz yeterlidir.

### Birden fazla Block döndürmek

Bazı durumlarda bileşenleri yeni bir kapsayıcı elemanın içerisine yerleştirmeden birlikte kullanmak isteyebilirsin.

Bunun için `List<Block>` döndüren bir fonksiyon oluşturabilirsin.

```dart
List<Block> pageHeader() {
  return [
    .h1('Kitaplığım'),
    .p('Okumak istediğiniz kitabı seçin.'),
    .sizedBox(height: 20),
  ];
}
```

Bu fonksiyonun döndürdüğü listeyi Dart'ın spread operatörüyle mevcut listeye ekleyebilirsin.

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

`...` operatörü, döndürülen listenin elemanlarını bulundukları konuma ayrı ayrı ekler. Böylece fazladan bir HTML kapsayıcısı oluşturulmaz.

Bu konuda daha fazla bilgi için [Dart koleksiyonları ve spread operatörleri](https://dart.dev/language/collections#spread-operators) dokümanını inceleyebilirsin.

## 6. Page ve Block nasıl HTML'e dönüştürülüyor?

Tutisella! bir sayfayı oluştururken öncelikle ilgili `Page` nesnesini belirler. Ardından sayfanın `builder` fonksiyonunu çalıştırarak bir `List<Block>` elde eder.

Her Block, kendi HTML karşılığını oluşturabilen `toHTML()` metoduna sahiptir.

```dart
final block = Block.h1('Merhaba Dünya!');

print(block.toHTML());
```

Bir Block içerisinde başka Block nesneleri bulunuyorsa onların da `toHTML()` metotları çağrılır. Bu işlem, ağacın en altındaki bileşenlere ulaşılana kadar devam eder.

Bilgisayar bilimlerinde bu yöntem [özyineleme (recursion)](https://developer.mozilla.org/en-US/docs/Glossary/Recursion) olarak adlandırılır.

Oluşturma sürecini sadeleştirerek ifade edebiliriz.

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

Sunucu, elde edilen HTML içeriğini sayfanın SEO bilgileri, teması, harici kaynakları ve gerekli JavaScript dosyalarıyla birleştirerek tarayıcıya gönderir.

İstemci tarafında ise aynı arayüz tanımları olay dinleyicilerinin bağlanması ve durum değişikliklerinin DOM üzerine uygulanması için kullanılır.

Bu sürecin kaynak kodlarını aşağıdaki dosyalardan inceleyebilirsin.

| Kaynak | Görevi |
|---|---|
| [page.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page.dart) | Sayfa tanımı ve içerik oluşturma |
| [block.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/block.dart) | Bileşen tanımı ve HTML dönüşümü |
| [page_renderer.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart) | HTML belgesinin oluşturulması |
| [reactive_web.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart) | İstemci etkileşimleri ve DOM güncellemeleri |

## 7. Ne zaman Page, ne zaman Block kullanmalıyım?

Bir arayüz geliştirirken oluşturacağın yapının bağımsız bir sayfa mı yoksa mevcut bir sayfanın parçası mı olduğunu belirlemelisin.

| Oluşturulacak yapı | Kullanılacak tür |
|---|---|
| Ana sayfa | `Page` |
| Kullanıcı profili sayfası | `Page` |
| Ürün detay sayfası | `Page` |
| Navigasyon çubuğu | `Block` |
| Kullanıcı profil kartı | `Block` |
| Ürün kartı | `Block` |
| Giriş formu | `Block` |
| Birden fazla bağımsız arayüz elemanı | `List<Block>` |

Örneğin bir alışveriş uygulamasında `/products` adresi bir Page ile temsil edilir. Bu sayfada görüntülenen her ürün kartı ise bir Block olarak oluşturulabilir. Kullanıcı bir ürünü seçtiğinde ziyaret edeceği `/products/:id` adresi de ayrı bir Page ile tanımlanabilir.

Bu ayrım, uygulamanın yönlendirme yapısıyla arayüz bileşenlerini birbirinden bağımsız olarak geliştirebilmeni sağlar. Sayfalar uygulamanın adreslenebilir bölümlerini, Block nesneleri ise bu bölümlerin içeriklerini oluşturur.