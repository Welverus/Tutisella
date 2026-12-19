# Hızlı Başlangıç

Tutisella!'nın hızlı başlangıç kılavuzuna hoş geldin. Bu bölümde geliştirme ortamını hazırlayacak, ilk web uygulamanı oluşturacak ve Tutisella!'nın temel çalışma prensiplerini öğreneceksin.

Kılavuz boyunca basit bir web sayfası oluşturacak, sayfanın görünümünü düzenleyecek ve kullanıcı etkileşimlerine yanıt veren bir sayaç geliştireceğiz.

## 1. Gereksinimler

Tutisella! kullanmak için bilgisayarında [Dart SDK](https://dart.dev/get-dart) kurulu olması yeterlidir. Flutter, Node.js veya ek bir web geliştirme ortamı kurmana gerek yoktur.

Başlamadan önce terminal üzerinden Dart sürümünü kontrol et.

```bash
dart --version
```

Tutisella! için en az Dart 3.14.2 sürümünü kullanmalısın.

Dart programlama diline henüz aşina değilsen [Dart diline giriş](https://dart.dev/language) dokümanını incelemeni öneririz.

## 2. İlk projeni oluştur

Terminali aç ve aşağıdaki komutları sırasıyla çalıştır.

```bash
dart create -t console my_app
cd my_app
dart pub add tutisella
```

Bu komutlarla sırasıyla:

1. `my_app` adında yeni bir Dart projesi oluşturduk.
2. Oluşturduğumuz projenin dizinine geçtik.
3. Tutisella! paketini proje bağımlılıklarına ekledik.

Bir web uygulaması geliştiriyor olmamıza rağmen `console` şablonunu kullandığımızı fark etmiş olabilirsin. Bunun nedeni, uygulamamızın bir Dart HTTP sunucusu üzerinden başlatılmasıdır. Tarayıcının ihtiyaç duyduğu HTML, CSS ve JavaScript çıktılarının oluşturulmasını Tutisella! üstlenir.

Dart'ın proje oluşturma ve paket yönetimi hakkında daha fazla bilgi edinmek için [dart create](https://dart.dev/tools/dart-create) ve [dart pub add](https://dart.dev/tools/pub/cmd/pub-add) dokümanlarını inceleyebilirsin.

## 3. Proje yapısını hazırlamak

Projenin `bin` dizininde `my_app.dart` adında bir dosya oluşturulduğunu göreceksin. Aynı dizinde `app.dart` adında yeni bir dosya oluştur.

Bu aşamada kullanacağımız dosyalar şunlardır.

```text
my_app/
├── bin/
│   ├── my_app.dart
│   └── app.dart
└── pubspec.yaml
```

| Dosya | Görevi |
|---|---|
| `my_app.dart` | Uygulamanın giriş noktasıdır. Sunucu burada başlatılır. |
| `app.dart` | Sayfaların ve kullanıcı arayüzünün tanımlandığı dosyadır. |
| `pubspec.yaml` | Proje bilgilerini, SDK gereksinimlerini ve bağımlılıkları içerir. |

Tutisella!, istemci tarafında çalışacak kodları derlerken giriş dosyasının bulunduğu dizinde `app.dart` dosyasını arar. Bu nedenle dosyanın adı ve konumu önemlidir.

## 4. Sunucuyu yapılandırmak

`bin/my_app.dart` dosyasının mevcut içeriğini aşağıdaki kodla değiştir.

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

Dart uygulamalarında programın çalışmaya başladığı nokta `main()` fonksiyonudur. Burada bir `Tutisella` nesnesi oluşturuyor ve `init()` metoduyla uygulamayı başlatıyoruz.

Kullandığımız parametreleri inceleyelim.

| Parametre | Açıklama |
|---|---|
| `pages` | Uygulamada bulunan sayfaları döndüren fonksiyondur. |
| `isDebugMode` | Geliştirme modunu etkinleştirir. |
| `systemLanguage` | Framework tarafından üretilen sistem mesajlarının dilini belirler. |

Burada `pages` fonksiyonunu henüz tanımlamadık. Bir sonraki adımda bu fonksiyonu oluşturacağız.

## 5. İlk sayfanı oluştur

`bin/app.dart` dosyasına aşağıdaki kodu ekle.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) {
      return [
        Block.h1('Merhaba Dünya!'),
        Block.p('İlk Tutisella uygulamama hoş geldiniz.'),
      ];
    },
  ),
];
```

Bu örnekte Tutisella!'nın üç temel kavramıyla karşılaşıyoruz.

### Page

`Page`, bir web sayfasını temsil eder. Sayfanın adresi, içeriği, teması, SEO bilgileri ve yaşam döngüsü gibi özellikler bu sınıf üzerinden yönetilir.

`path: '/'` ifadesi, oluşturduğumuz sayfanın uygulamanın kök adresinde gösterileceğini belirtir.

### Builder

`builder`, sayfanın içeriğini oluşturan fonksiyondur. Parametre olarak sayfaya aktarılan verileri alır ve bir `List<Block>` döndürür.

Tutisella!, sayfanın oluşturulması veya yeniden değerlendirilmesi gerektiğinde bu fonksiyonu çalıştırır.

### Block

`Block`, kullanıcı arayüzünü oluşturan temel yapı birimidir. Başlıklar, paragraflar, butonlar, görseller ve yerleşim elemanları birer Block nesnesidir.

Örneğin aşağıdaki Dart kodu:

```dart
Block.h1('Merhaba Dünya!')
```

HTML tarafında temel olarak şu yapıya karşılık gelir.

```html
<h1>Merhaba Dünya!</h1>
```

Tutisella! ayrıca bileşenlerin yönetilebilmesi için gerekli kimlik ve stil bilgilerini otomatik olarak oluşturur.

## 6. Uygulamayı çalıştır

Projenin kök dizininde aşağıdaki komutu çalıştır.

```bash
dart run bin/my_app.dart
```

İlk çalıştırmada Tutisella! bağımlılıkları denetler, istemci kodlarını JavaScript'e derler ve HTTP sunucusunu başlatır.

İşlemler tamamlandığında tarayıcından [http://localhost:8884](http://localhost:8884) adresine git.

Oluşturduğun başlığı ve paragrafı görüntüleyebiliyor olmalısın.

Geliştirme modu etkin olduğu sürece Tutisella! Dart dosyalarındaki değişiklikleri takip eder. İstemci kodları başarıyla yeniden derlendiğinde tarayıcıdaki sayfa yenilenir. Sunucu tarafındaki değişikliklerin uygulanması için uygulamayı yeniden başlatman gerekebilir.

## 7. Arayüzü düzenlemek

Bir web sayfası oluştururken bileşenlerin görünümünü ve birbirlerine göre nasıl konumlandırılacağını belirlememiz gerekir.

Tutisella! içerisinde yerleşim işlemleri için `Row`, `Column` ve `Grid` gibi düzenleri oluşturan Block metotları, görsel özellikler için ise `Decoration` sınıfı kullanılır.

`app.dart` dosyamızı aşağıdaki şekilde güncelleyelim.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) {
      return [
        Block.column(
          mainAlignment: .center,
          crossAlignment: .center,
          gap: .px(12),
          decoration: Decoration(
            minHeight: .vh(100),
            backgroundColor: Color(0x171717),
          ),
          contents: [
            Block.h1(
              'Merhaba Dünya!',
              decoration: Decoration(
                color: Colors.turquoise,
                fontSize: .px(36),
              ),
            ),
            Block.p(
              'İlk Tutisella uygulamam.',
              decoration: Decoration(
                color: Colors.white,
              ),
            ),
          ],
        ),
      ];
    },
  ),
];
```

Bu örnekte `Block.column()` kullanarak bileşenleri dikey olarak sıraladık.

- `mainAlignment` ana eksendeki hizalamayı belirler.
- `crossAlignment` çapraz eksendeki hizalamayı belirler.
- `gap` bileşenler arasındaki boşluğu belirler.
- `contents` alt bileşenleri içerir.
- `decoration` bileşenin görsel özelliklerini tanımlar.

`.px(12)` ifadesi 12 pikseli, `.vh(100)` ise tarayıcının görünüm alanı yüksekliğinin tamamını temsil eder.

Tutisella!'nın yerleşim sistemi CSS özelliklerinden yararlanır. Yerleşim davranışlarını daha iyi anlamak için [CSS Flexbox](https://developer.mozilla.org/en-US/docs/Web/CSS/CSS_flexible_box_layout/Basic_concepts_of_flexbox) ve [CSS uzunluk birimleri](https://developer.mozilla.org/en-US/docs/Web/CSS/length) hakkında bilgi edinmen faydalı olacaktır.

## 8. Kullanıcı etkileşimi ve durum yönetimi

Şimdi kullanıcı bir butona her bastığında değeri artan basit bir sayaç oluşturalım.

`app.dart` dosyasının içeriğini aşağıdaki kodla değiştir.

```dart
import 'package:tutisella/tutisella.dart';

int counter = 0;

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) {
      return [
        .column(
          mainAlignment: .center,
          crossAlignment: .center,
          gap: .px(12),
          decoration: Decoration(
            minHeight: .vh(100),
          ),
          contents: [
            .h1('Sayaç'),
            .p('Mevcut değer: $counter'),
            .button(
              text: 'Artır',
              onClick: (details) {
                counter++;
                setState();
              },
            ),
          ],
        ),
      ];
    },
  ),
];
```

Butona her tıkladığında aşağıdaki işlemler gerçekleşir.

1. Tarayıcı bir tıklama olayı oluşturur.
2. `onClick` fonksiyonu çalıştırılır.
3. `counter` değişkeninin değeri bir artırılır.
4. `setState()` arayüzün yeniden değerlendirilmesini sağlar.
5. Tutisella! gerekli değişiklikleri tarayıcıdaki HTML elemanlarına uygular.

Bu işlemler sırasında sayfanın tamamının yeniden yüklenmesi veya sunucuya yeni bir HTTP isteği gönderilmesi gerekmez.

Sayaç değeri tarayıcının belleğinde tutulduğu için sayfa tamamen yenilendiğinde başlangıç değerine döner.

### Neden Block yazmayı bıraktık?

Son örnekte `Block.column()` yerine `.column()`, `Block.h1()` yerine `.h1()` kullandığımızı fark etmiş olabilirsin.

Bu kullanım Dart'ın [Dot Shorthands](https://dart.dev/language/dot-shorthands) özelliği sayesinde mümkündür. Dart, beklenen veri türünü bağlamdan çıkarabildiği durumlarda sınıf adını tekrar yazmamıza gerek bırakmaz.

Dolayısıyla aşağıdaki iki ifade aynı sonucu üretir.

```dart
Block title = Block.h1('Merhaba!');
```

```dart
Block title = .h1('Merhaba!');
```

## 9. Tutisella! arka planda nasıl çalışıyor?

Şimdiye kadar yalnızca Dart kodu yazarak hem bir HTTP sunucusu hem de etkileşimli bir web arayüzü oluşturduk.

Bu işlemin gerçekleşebilmesi için Tutisella! uygulamayı iki farklı çalışma ortamında değerlendirir.

### Sunucu tarafı

Tarayıcı bir sayfa talep ettiğinde sunucu ilgili `Page` nesnesini bulur. Sayfanın `builder` fonksiyonunu çalıştırarak Block ağacını oluşturur ve bu ağacı HTML ile CSS çıktısına dönüştürür.

Bu yaklaşım [Sunucu Taraflı Oluşturma (SSR)](https://web.dev/articles/rendering-on-the-web) olarak adlandırılır.

### İstemci tarafı

Tutisella!, tarayıcıda çalışması gereken Dart kodlarını JavaScript'e derler. Tarayıcı bu kodları çalıştırarak kullanıcı etkileşimlerini, durum değişikliklerini ve sayfa geçişlerini yönetir.

Bir arayüz değişikliği gerçekleştiğinde Tutisella! mevcut DOM yapısını yeni oluşturulan yapıyla karşılaştırır ve gerekli güncellemeleri gerçekleştirir.

Bu mimari nedeniyle `app.dart` içerisinde kullandığın kütüphanelerin hem sunucu hem de tarayıcı ortamıyla uyumlu olması gerekir. Veritabanı bağlantıları, özel anahtarlar ve sunucuya özgü işlemler sunucu tarafında tutulmalıdır.
