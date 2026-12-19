# Başlangıç Fonksiyonu

Bir Dart uygulamasının çalışmaya başladığı nokta `main()` fonksiyonudur. Tutisella! uygulamalarında ise bu fonksiyon içerisinde bir `Tutisella` nesnesi oluşturur ve `init()` metodunu çağırırız.

`init()` metodu, uygulamanın yapılandırılmasından istemci kodlarının derlenmesine, HTTP sunucusunun başlatılmasından gelen isteklerin yönetilmesine kadar pek çok işlemi üstlenir.

Bu bölümde `init()` metodunun parametrelerini ve uygulamanın başlatılması sırasında gerçekleşen işlemleri inceleyeceğiz.

## 1. Uygulamayı başlatmak

Tutisella! uygulamasını başlatmanın en temel yolu aşağıdaki gibidir.

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

void main() {
  Tutisella().init(pages);
}
```

Bu kullanımda Tutisella!, bütün yapılandırma seçenekleri için varsayılan değerleri kullanır.

Geliştirme sürecinde ise genellikle aşağıdaki yapılandırmayı kullanmanı öneririz.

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

`init()` asenkron çalışan ve `Future<void>` döndüren bir metottur. Başlatma işleminin tamamlanmasını beklemek istiyorsan `await` kullanabilirsin.

```dart
Future<void> main() async {
  await Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
  );
}
```

[Kaynak kodu incele | Tutisella sınıfı ve init metodu](https://github.com/Welverus/Tutisella/blob/main/lib/src/services/initialize.dart)

## 2. Init parametreleri

`init()` metodunun kaynak kodundaki tanımı aşağıdaki gibidir.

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

Bu parametrelerin yalnızca ilki zorunludur. Diğer parametreler uygulamanın ihtiyaçlarına göre yapılandırılabilir.

| Parametre | Varsayılan | Görevi |
|---|---|---|
| `pages` | Zorunlu | Uygulamanın sayfalarını sağlayan fonksiyondur. |
| `systemLanguage` | `.enEN` | Sistem mesajlarının dilini belirler. |
| `languages` | `[]` | Desteklenen uygulama dilleri. Boş liste çok dilli yönlendirmeyi kapatır. |
| `defaultLanguage` | `null` | Varsayılan uygulama dili. Verilmezse veya desteklenmiyorsa listedeki ilk dil kullanılır. |
| `iWorkJustDesign` | `false` | Önceki derlemeyi kullanmaya yönelik eski yapılandırma seçeneğidir. |
| `isDebugMode` | `false` | Geliştirme modunu yönetir. |
| `sharedFiles` | `[]` | Sunucu ve istemci arasında paylaşılmasına izin verilen dosyaları belirler. |
| `seo` | `Seo()` | Uygulamanın genel SEO yapılandırmasını belirler. |
| `manifestData` | `{}` | Web uygulaması manifestini özelleştirir. |
| `generateDocker` | `true` | Docker yapılandırma dosyalarının üretilmesini yönetir. |
| `dockerImage` | `null` | Docker temel imajını belirler. |
| `fileUpload` | `null` | Dosya yükleme sistemini yapılandırır. |
| `maxConcurrentRequests` | `100` | Eş zamanlı işlenebilecek istek sayısını belirler. |
| `maxQueuedRequests` | `1000` | Kuyrukta bekleyebilecek istek sayısını belirler. |
| `requestQueueTimeout` | `5 saniye` | Bir isteğin kuyrukta bekleyebileceği süreyi belirler. |
| `gzipEnabled` | `true` | Gzip sıkıştırmasını yönetir. |
| `gzipLevel` | `6` | Sıkıştırma seviyesini belirler. |
| `gzipMinSize` | `1024` | Sıkıştırma için minimum yanıt boyutunu bayt cinsinden belirler. |
| `handle` | `null` | Gelen HTTP isteklerini işlemek için kullanılır. |
| `onClientError` | `null` | İstemciden bildirilen hataları yakalar. |
| `onClientLOG` | `null` | İstemciden iletilen diğer günlük kayıtlarını yakalar. |

## 3. Pages fonksiyonu

`init()` metodunun ilk parametresi aşağıdaki türe sahiptir.

```dart
List<Page> Function() pages
```

Bu ifade, herhangi bir parametre almayan ve geriye `List<Page>` döndüren bir fonksiyonu temsil eder.

`app.dart` içerisinde aşağıdaki gibi tanımlanabilir.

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

Burada dikkat etmen gereken önemli bir ayrıntı bulunmaktadır.

```dart
Tutisella().init(pages);
```

Yukarıdaki kullanım doğrudur.

```dart
Tutisella().init(pages());
```

Bu kullanım ise tür uyuşmazlığına neden olur.

| İfade | Tür |
|---|---|
| `pages` | `List<Page> Function()` |
| `pages()` | `List<Page>` |

`pages` ifadesi fonksiyonun kendisini, `pages()` ifadesi ise fonksiyonun çalıştırılması sonucunda elde edilen listeyi temsil eder.

Tutisella!, sayfa listesini ihtiyaç duyduğu zamanlarda yeniden oluşturabilmek için fonksiyonun kendisini alır.

Bu nedenle `pages()` içerisinde yalnızca bir kez gerçekleştirilmesini istediğin veritabanı bağlantısı kurma veya dosya oluşturma gibi işlemlerden kaçınmalısın.

Tutisella! ayrıca istemci kodlarını derlerken giriş dosyasının bulunduğu dizindeki `app.dart` dosyasını içe aktarır ve içerisindeki `pages` fonksiyonunu kullanır. Dolayısıyla bu dosyanın adı, konumu ve fonksiyonun adı önemlidir.

[Dart | Fonksiyonlar ve fonksiyon türleri](https://dart.dev/language/functions)

[Kaynak kodu incele | İstemci derleyicisi](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile.dart)

## 4. Geliştirme ve yayın modları

Tutisella! iki temel çalışma moduna sahiptir. Hangi modun kullanılacağını `isDebugMode` parametresi belirler.

### Geliştirme modu

```dart
Tutisella().init(
  pages,
  isDebugMode: true,
);
```

Geliştirme modu etkinleştirildiğinde Tutisella! proje içerisindeki Dart dosyalarında meydana gelen değişiklikleri takip eder.

Bir değişiklik algılandığında istemci kodları yeniden derlenir. Derleme başarılı olduğunda tarayıcı yeni sürümü algılar ve sayfayı yeniler.

Bu mekanizmaya **Live Reload** adı verilir.

Tutisella!, dosya değişikliklerini 500 milisaniyelik aralıklarla kontrol eder.

Sunucu tarafında çalışan `handle`, `init()` yapılandırması veya diğer sunucu kodlarında yaptığın değişikliklerin uygulanması için uygulamayı yeniden başlatman gerekir.

### Yayın modu

```dart
Tutisella().init(
  pages,
  isDebugMode: false,
);
```

Yayın modu varsayılan çalışma modudur. İstemci kodları derlenir, dağıtım dosyaları hazırlanır ve etkinleştirilmişse statik sayfa çıktıları oluşturulur.

| Özellik | Geliştirme modu | Yayın modu |
|---|---|---|
| `isDebugMode` | `true` | `false` |
| Sunucu adresi | `127.0.0.1` | `0.0.0.0` |
| Port | `8884` | `8884` |
| JavaScript derleme | Var | Var |
| Otomatik yeniden derleme | Var | Yok |
| Live Reload | Var | Yok |
| Statik sayfa üretimi | Yok | İsteğe bağlı |
| Docker dosyası üretimi | Yok | İsteğe bağlı |
| Zorunlu `noindex` | Var | Yok |

`0.0.0.0` adresi, sunucunun kullanılabilir IPv4 ağ arayüzlerinde dinleme yapmasını sağlar. Bu nedenle yayın modunda uygulamanın ağ üzerinden erişilebilirliği güvenlik duvarı ve ağ yapılandırmana bağlıdır.

### iWorkJustDesign

```dart
iWorkJustDesign: true,
```

Bu parametre mevcut kaynak kodunda bulunmaya devam etmektedir. Ancak güncel uygulamada güvenlik nedeniyle önceki JavaScript derlemesinin yeniden kullanılmasına izin verilmez.

Parametre etkinleştirilse bile yayın modunda yeni bir derleme gerçekleştirilir.

[Kaynak kodu incele | DebugCompiler](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile_debug.dart)

## 5. Sistem dili

`systemLanguage`, Tutisella! tarafından üretilen sistem mesajlarının hangi dilde gösterileceğini belirler.

```dart
Tutisella().init(
  pages,
  systemLanguage: PrintLang.trTR,
);
```

Mevcut dil seçenekleri şunlardır.

| Değer | Dil |
|---|---|
| `PrintLang.trTR` | Türkçe |
| `PrintLang.enEN` | İngilizce |

Dart'ın bağlama dayalı kısa yazım özelliğinden yararlanarak aşağıdaki şekilde de kullanabilirsin.

```dart
systemLanguage: .trTR,
```

Bu parametre derleme mesajlarını, uyarıları, hata bildirimlerini ve desteklenen diğer sistem günlüklerini etkiler.

Web sitenin içerik dilini ise `Seo` sınıfının `language` parametresiyle belirleyebilirsin.

## 6. SEO ve Manifest yapılandırması

Tutisella!, uygulamanın bütün sayfalarında geçerli olacak ortak SEO bilgilerini `init()` üzerinden tanımlamana olanak sağlar.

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

Burada tanımlanan bilgiler uygulamanın genel SEO yapılandırmasını oluşturur.

Bir sayfanın kendisine özgü SEO bilgileri bulunuyorsa Tutisella! genel yapılandırmayla sayfaya ait yapılandırmayı birleştirir. Sayfa düzeyinde tanımlanan değerler önceliklidir.

### Manifest

Web uygulaması manifesti, tarayıcılara uygulamanın adı, simgeleri, başlangıç adresi ve görüntülenme biçimi gibi bilgileri sağlayan bir JSON belgesidir.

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

Tutisella!, manifest için gerekli temel değerleri SEO yapılandırmasından üretir. `manifestData` içerisinde verdiğin değerler ilgili varsayılan alanların üzerine yazılır.

Başlatma işlemi sırasında aşağıdaki dosyalar otomatik olarak oluşturulur.

```text
build/
├── main.js
├── manifest.json
├── robots.txt
└── sitemap.xml
```

| Dosya | Görevi |
|---|---|
| `main.js` | Tarayıcıda çalışacak derlenmiş Dart kodlarını içerir. |
| `manifest.json` | Web uygulamasının manifest bilgilerini içerir. |
| `robots.txt` | Arama motoru tarayıcılarına yönelik kuralları içerir. |
| `sitemap.xml` | Arama motorlarına sunulan sayfa adreslerini içerir. |

[Kaynak kodu incele | SEO yapılandırması](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/seo.dart)

[Kaynak kodu incele | Dağıtım dosyalarının oluşturulması](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/deployment_files.dart)

## 7. SharedFiles ve bağımlılık denetimi

Tutisella! uygulamalarında Dart kodları iki farklı çalışma ortamında kullanılabilir.

- Sunucu üzerinde çalışan Dart kodları.
- JavaScript'e derlenerek tarayıcıda çalışan Dart kodları.

Bu iki ortamın erişebildiği kaynaklar birbirinden farklıdır. Örneğin sunucuda kullanılan bir veritabanı bağlantısının veya özel API anahtarının istemci kodlarına dahil edilmesi ciddi bir güvenlik problemine neden olabilir.

Tutisella!, derleme sırasında sunucu ve istemci bağımlılıklarını inceleyerek izin verilmeyen dosya ortaklıklarını tespit eder.

Ancak bazı dosyaları her iki ortamda da kullanmak isteyebilirsin.

```text
bin/
├── my_app.dart
├── app.dart
├── server/
│   └── database.dart
└── shared/
    └── book.dart
```

Örneğin `book.dart` içerisinde hem sunucuda hem de istemcide kullanacağımız bir veri modeli bulunduğunu düşünelim.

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

Bu dosyanın iki ortam arasında paylaşılmasına açıkça izin verebiliriz.

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'shared/book.dart',
  ],
);
```

Dosya yolları uygulamanın giriş dosyasının bulunduğu dizine göre çözümlenir.

`sharedFiles` içerisine eklediğin dosyaların tarayıcı ortamında çalışmaya uygun olduğundan ve hassas bilgiler içermediğinden emin olmalısın.

[Kaynak kodu incele | DependencyCheck](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/dependency_check.dart)

## 8. İstek kuyruğu ve eş zamanlılık

Bir web sunucusuna aynı anda çok sayıda HTTP isteği gönderilebilir. Sunucunun kaynak tüketimini denetleyebilmek için Tutisella! içerisinde bir istek kuyruğu mekanizması bulunmaktadır.

```dart
Tutisella().init(
  pages,
  maxConcurrentRequests: 100,
  maxQueuedRequests: 1000,
  requestQueueTimeout: const Duration(seconds: 5),
);
```

Bu yapılandırmada sunucu aynı anda en fazla 100 isteği işler.

İşlem kapasitesi dolduğunda yeni istekler kuyruğa alınır. Kuyrukta en fazla 1000 istek bekleyebilir.

Kuyruk dolduğunda veya bir isteğin bekleme süresi 5 saniyeyi geçtiğinde sunucu `503 Service Unavailable` yanıtı döndürür.

```text
Gelen HTTP İstekleri
         │
         ▼
  İşlem kapasitesi
         │
    ┌────┴────┐
    │         │
  Uygun      Dolu
    │         │
    ▼         ▼
  İşle     Kuyruğa al
              │
         ┌────┴────┐
         │         │
      Kapasite   Süre doldu
       açıldı    veya kuyruk dolu
         │         │
         ▼         ▼
       İşle       503
```

`requestQueueTimeout` yalnızca kuyrukta geçirilen süreyi sınırlar. İşlenmeye başlamış bir isteğin toplam çalışma süresini sınırlandırmaz.

Bu değerleri sunucunun işlemci kapasitesine, bellek miktarına ve uygulamanın gerçekleştirdiği işlemlere göre belirleyebilirsin.

[Kaynak kodu incele | RequestQueue](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/request_queue.dart)

## 9. Gzip sıkıştırması

Gzip, HTTP üzerinden aktarılan verilerin boyutunu küçültmek için kullanılan bir sıkıştırma yöntemidir.

Tutisella! içerisinde varsayılan olarak etkindir.

```dart
Tutisella().init(
  pages,
  gzipEnabled: true,
  gzipLevel: 6,
  gzipMinSize: 1024,
);
```

| Parametre | Açıklama |
|---|---|
| `gzipEnabled` | Sıkıştırmayı etkinleştirir veya devre dışı bırakır. |
| `gzipLevel` | Sıkıştırma seviyesini belirler. |
| `gzipMinSize` | Sıkıştırılabilecek minimum yanıt boyutunu belirler. |

HTML, CSS, JavaScript, JSON, XML ve SVG gibi içerikler sıkıştırma için uygundur.

Tutisella! bir yanıtı sıkıştırmadan önce tarayıcının Gzip desteğini, içerik türünü, yanıt boyutunu ve çeşitli HTTP başlıklarını kontrol eder.

Örneğin varsayılan yapılandırmada 1024 bayttan küçük yanıtlar sıkıştırılmaz. Çerez veya yetkilendirme başlığı içeren istekler de sıkıştırma kapsamı dışında tutulur.

[Kaynak kodu incele | GzipMiddleware](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/gzip.dart)

## 10. HTTP istekleri ve istemci günlükleri

`init()` üzerinden sunucuya gelen istekleri ve istemciden iletilen günlük kayıtlarını yakalayabilirsin.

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

Gelen HTTP isteklerini uygulama düzeyinde işlemeni sağlar. Bu fonksiyon üzerinden sayfa oluşturabilir, API yanıtları döndürebilir ve kullanıcı yetkilendirmesi gerçekleştirebilirsin.

### onClientError

Tutisella!'nın istemci günlük sistemi üzerinden sunucuya bildirilen hataları yakalamanı sağlar.

### onClientLOG

İstemci tarafından sunucuya iletilen hata dışındaki günlük kayıtlarını yakalamanı sağlar.

Bu fonksiyonları kullanarak kendi günlük kayıt sistemini oluşturabilir veya uygulamanı harici bir hata takip servisine bağlayabilirsin.

## 11. Docker ve dosya yükleme yapılandırması

Tutisella!, uygulamanın Docker ortamında çalıştırılabilmesi için gerekli yapılandırma dosyalarını otomatik olarak oluşturabilir.

```dart
Tutisella().init(
  pages,
  generateDocker: true,
);
```

Uygun koşullarda yayın modunda aşağıdaki dosyalar oluşturulur.

```text
my_app/
├── .dockerignore
├── Dockerfile
└── docker-compose.yml
```

Tutisella! mevcut Docker yapılandırma dosyalarının üzerine yazmaz.

Varsayılan olarak kullanılan Dart SDK sürümüne uygun bir Docker imajı seçilir. İstersen temel imajı kendin belirleyebilirsin.

```dart
Tutisella().init(
  pages,
  generateDocker: true,
  dockerImage: 'dart:3.14.2-sdk',
);
```

Docker dosyalarının otomatik olarak oluşturulmasını istemiyorsan `generateDocker` parametresini `false` olarak ayarlayabilirsin.

### FileUpload

`fileUpload` parametresi, Tutisella!'nın dahili dosya yükleme ve dosya sunma mekanizmasını yapılandırmak için kullanılır.

Varsayılan değeri `null` olduğu için dosya yükleme sistemi başlangıçta devre dışıdır.

Bu parametre bir `FileUpload` nesnesi kabul eder. Dosya yükleme dizini ve erişim kuralları ilgili sınıf üzerinden yapılandırılır.

[Kaynak kodu incele | FileUpload](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/file_upload_server.dart)

## 12. Init arka planda nasıl çalışıyor?

`Tutisella().init()` metodunu çağırdığımızda bir dizi hazırlık işlemi gerçekleştirilir.

Bu süreci sadeleştirerek aşağıdaki şekilde gösterebiliriz.

```text
main()
  │
  └── Tutisella().init()
          │
          ├── Sistem dilini belirle
          ├── Yapılandırma değerlerini doğrula
          ├── İstek kuyruğunu oluştur
          ├── SEO yapılandırmasını hazırla
          ├── Statik kaynakları hazırla
          ├── Dosya yükleme sistemini başlat
          ├── Derleme kimliği oluştur
          ├── Bağımlılıkları denetle
          ├── İstemci kodlarını JavaScript'e derle
          ├── Dağıtım dosyalarını oluştur
          ├── Gerekirse statik sayfaları üret
          ├── HTTP istek işleyicilerini hazırla
          ├── Oturum yönetimini yapılandır
          ├── Gzip sıkıştırmasını yapılandır
          └── HTTP sunucusunu başlat
```

Başlatma işlemi başarıyla tamamlandığında uygulama `8884` numaralı port üzerinden hizmet vermeye başlar.

Tutisella! ayrıca sunucunun çalışıp çalışmadığını denetleyebilmen için dahili bir sağlık kontrolü adresi sunar.

```text
http://localhost:8884/_tutisella/health
```

Sunucu çalışıyorsa bu adrese gönderilen bir `GET` isteği aşağıdaki yanıtı döndürür.

```text
OK
```

Bu adres özellikle Docker sağlık kontrollerinde ve sunucu izleme sistemlerinde kullanılabilir.

[Kaynak kodu incele | Tutisella! başlatma algoritması](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/services/initialize.dart#L24-L256)

## 13. Örnek başlangıç yapılandırması

Öğrendiğimiz özelliklerin bir bölümünü bir araya getirerek bir kitaplık uygulaması için başlangıç yapılandırması oluşturalım.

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

Her uygulamada bütün bu parametreleri tanımlaman gerekmez. Tutisella! kullanılmayan seçenekler için varsayılan değerler sağlar.

Küçük bir uygulama geliştirirken `pages`, `isDebugMode` ve `systemLanguage` parametreleriyle başlayabilir, uygulamanın ihtiyaçları geliştikçe diğer yapılandırma seçeneklerinden yararlanabilirsin.