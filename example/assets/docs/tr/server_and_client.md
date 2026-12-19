# Sunucu ve İstemci İletişimi

Tutisella! ile uygulama geliştirirken hem sunucu hem de istemci tarafındaki kodlarımızı Dart programlama diliyle yazıyoruz. Ancak bu kodlar farklı çalışma ortamlarında, farklı yetkilerle çalıştırılır.

Sunucu veritabanına bağlanabilir, dosya sistemine erişebilir ve özel API anahtarlarını kullanabilir. İstemci ise kullanıcının tarayıcısında çalışır ve kullanıcı arayüzünün yönetilmesinden sorumludur.

Bu iki çalışma ortamının sınırlarını doğru anlamak, güvenli ve sürdürülebilir bir Tutisella! uygulaması geliştirmek açısından oldukça önemlidir.

Bu bölümde istemci kodlarının nasıl derlendiğini, sunucu ile istemcinin nasıl haberleştiğini ve özel bilgilerin nasıl korunması gerektiğini inceleyeceğiz.

## 1. Sunucu ve istemci nedir?

Web uygulamalarında yaygın olarak kullanılan mimarilerden biri **Client-Server Architecture**, Türkçe karşılığıyla **İstemci-Sunucu Mimarisi** olarak adlandırılır.

Bu mimaride istemci bir hizmet talep eder, sunucu ise bu talebi değerlendirerek uygun bir yanıt oluşturur.

```text
┌─────────────────────┐
│       İstemci       │
│                     │
│  Kullanıcı arayüzü  │
│  Tarayıcı olayları  │
│  DOM yönetimi       │
└──────────┬──────────┘
           │
           │ HTTP İsteği
           ▼
┌─────────────────────┐
│       Sunucu        │
│                     │
│  Veritabanı         │
│  Yetkilendirme      │
│  İş mantığı         │
└──────────┬──────────┘
           │
           │ HTTP Yanıtı
           ▼
       İstemci
```

Tutisella! içerisinde bu iki ortamın sorumluluklarını aşağıdaki şekilde sınıflandırabiliriz.

| İşlem | Sunucu | İstemci |
|---|---|---|
| İlk HTML belgesini oluşturmak | Evet | Hayır |
| Kullanıcı arayüzünü yeniden değerlendirmek | Evet | Evet |
| Buton tıklamalarını dinlemek | Hayır | Evet |
| Sunucudaki veritabanına doğrudan bağlanmak | Evet | Hayır |
| Özel API anahtarlarını saklamak | Evet | Hayır |
| Tarayıcı geçmişini yönetmek | Hayır | Evet |
| Sunucu dosya sistemine erişmek | Evet | Hayır |
| Kullanıcı yetkilerini doğrulamak | Evet | Güvenilir değildir |
| Tarayıcıdaki IndexedDB verilerine erişmek | Hayır | Evet |

**İstemci tarafında çalışan kodların kullanıcı tarafından incelenebileceğini, değiştirilebileceğini ve taklit edilebileceğini her zaman göz önünde bulundurmalısın.**

## 2. Tutisella!'nın çalışma mimarisi

Bir Tutisella! projesi oluştururken aşağıdaki dosya yapısıyla karşılaşmıştık.

```text
my_app/
├── bin/
│   ├── my_app.dart
│   └── app.dart
├── assets/
└── pubspec.yaml
```

Burada iki farklı Dart dosyası önemli görevler üstlenir.

### my_app.dart

Uygulamanın sunucu tarafındaki giriş noktasıdır.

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

Bu dosya Dart VM üzerinde çalıştırılır.

Veritabanı bağlantıları, sunucu servisleri, özel yapılandırmalar ve HTTP isteklerinin yönetimi bu dosya üzerinden organize edilebilir.

### app.dart

Uygulamanın sayfalarını ve kullanıcı arayüzünü tanımlayan dosyadır.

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

Burada oldukça önemli bir ayrıntı bulunmaktadır.

**`app.dart` hem sunucu hem de istemci tarafından kullanılır.**

Sunucu bu dosyadaki sayfa tanımlarını kullanarak HTML belgesini oluşturur. İstemci ise aynı sayfa tanımlarının JavaScript'e derlenmiş hâlini kullanarak arayüz etkileşimlerini yönetir.

```text
                  app.dart
                     │
          ┌──────────┴──────────┐
          ▼                     ▼
      Dart VM              JavaScript
          │                     │
          ▼                     ▼
   HTML oluşturma         DOM yönetimi
   Sayfa oluşturma        Olay yönetimi
   Sunucu işlemleri       Arayüz güncelleme
```

Bu nedenle `app.dart` ve onun istemci derlemesine dahil olan bağımlılıkları, tarayıcı ortamında çalışmaya uygun olmalıdır.

## 3. İstemci kodları nasıl derlenir?

Tutisella! uygulamasını aşağıdaki komutla çalıştırdığımızı düşünelim.

```bash
dart run bin/my_app.dart
```

`main()` fonksiyonu çalıştırılır ve `Tutisella().init()` metodu çağrılır.

Bu işlem sırasında Tutisella!, istemci tarafında kullanılacak JavaScript dosyasını oluşturmak için kendi derleme sürecini başlatır.

Tutisella!'nın istemci derleme işlemleri `compileClient()` fonksiyonu tarafından gerçekleştirilir.

### Adım 1 | app.dart dosyasının bulunması

Tutisella! öncelikle uygulamanın giriş dosyasının bulunduğu dizini tespit eder.

Kaynak kodunda bu işlem aşağıdaki şekilde gerçekleştirilir.

```dart
final directory = File.fromUri(Platform.script).parent;
final app = File("${directory.path}/app.dart");
```

Ardından `app.dart` dosyasının mevcut olup olmadığını kontrol eder.

Bu dosyanın bulunamaması durumunda derleme işlemi durdurulur.

`app.dart` dosyasının giriş dosyasıyla aynı dizinde bulunmasının nedeni budur.

### Adım 2 | Geçici bir giriş dosyasının oluşturulması

Dart kodlarının JavaScript'e derlenebilmesi için istemciye ait bir giriş noktası gerekir.

Tutisella! bu giriş noktasını otomatik olarak oluşturur.

Oluşturulan geçici dosyanın sadeleştirilmiş içeriği aşağıdaki gibidir.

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

Burada uygulamanın sunucu giriş dosyası olan `my_app.dart` içe aktarılmaz.

İstemci derlemesi `app.dart` ve onun ihtiyaç duyduğu bağımlılıklar üzerinden gerçekleştirilir.

### Adım 3 | Bağımlılıkların denetlenmesi

Tutisella! derleme işleminden önce sunucu ve istemci tarafındaki dosya bağımlılıklarını inceler.

İstemci ortamına uygun olmayan kütüphaneleri ve izin verilmeyen ortak dosyaları tespit etmeye çalışır.

Bu işlemi ilerleyen başlıklarda ayrıntılı olarak inceleyeceğiz.

### Adım 4 | JavaScript çıktısının oluşturulması

Bağımlılık denetimi başarıyla tamamlandığında Dart SDK'nın JavaScript derleyicisi çalıştırılır.

Tutisella!'nın gerçekleştirdiği işlemin sadeleştirilmiş komut karşılığı şöyledir.

```bash
dart compile js main.dart -o main.js
```

Derleme tamamlandıktan sonra kaynak dosyalarının derleme sırasında değişmediği doğrulanır ve onaylanan çıktı aşağıdaki konuma taşınır.

```text
build/
└── main.js
```

Bu işlemleri elle gerçekleştirmen gerekmez. Tutisella! bütün süreci otomatik olarak yönetir.

[Kaynak kodu incele | compileClient](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile.dart)

[Dart | JavaScript derleme işlemleri](https://dart.dev/tools/dart-compile)

## 4. Tarayıcıya hangi kodlar gönderilir?

Aşağıdaki proje yapısına sahip olduğumuzu düşünelim.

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

Sunucu giriş dosyamızın aşağıdaki bağımlılıklara sahip olduğunu varsayalım.

```dart
// my_app.dart

import 'package:tutisella/tutisella.dart';

import 'app.dart';
import 'server/database.dart';
import 'server/authentication.dart';
import 'server/configuration.dart';
```

`app.dart` dosyamız ise aşağıdaki bağımlılıkları kullansın.

```dart
// app.dart

import 'package:tutisella/tutisella.dart';

import 'app/home_page.dart';
import 'app/profile_page.dart';
```

Bu durumda bağımlılık ilişkisi genel olarak aşağıdaki şekilde olacaktır.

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

İstemci derleyicisi `app.dart` üzerinden erişilebilen ve istemci için seçilen bağımlılıkları değerlendirir.

| Dosya | İstemci derlemesinin kapsamında mı? |
|---|---|
| `my_app.dart` | Hayır |
| `server/database.dart` | Hayır |
| `server/authentication.dart` | Hayır |
| `server/configuration.dart` | Hayır |
| `app.dart` | Evet |
| `app/home_page.dart` | Evet |
| `app/profile_page.dart` | Evet |
| `app/components/profile_card.dart` | Evet |

Bu tablo, yukarıda oluşturduğumuz bağımlılık yapısı için geçerlidir.

Bir dosyanın `server` isimli dizinde bulunması tek başına güvenlik sağlamaz. Dosyanın hangi kodlar tarafından içe aktarıldığı belirleyicidir.

Örneğin aşağıdaki kullanım hatalıdır.

```dart
// app.dart

import 'server/database.dart';
```

Aynı şekilde dolaylı bir bağımlılık da problem oluşturabilir.

```text
app.dart
└── profile_page.dart
    └── profile_card.dart
        └── database.dart
```

`app.dart` doğrudan `database.dart` dosyasını içe aktarmasa bile bağımlılık zinciri üzerinden bu dosyaya ulaşılmaktadır.

## 5. DependencyCheck ve güvenlik denetimi

Tutisella!, sunucuya özel kodların yanlışlıkla istemci derlemesine dahil edilmesi riskini azaltmak için `DependencyCheck` isimli bir bağımlılık denetim mekanizması kullanır.

Bu mekanizma Dart kaynak kodlarını AST üzerinden inceler.

### AST nedir?

AST, **Abstract Syntax Tree** ifadesinin kısaltmasıdır. Türkçeye Soyut Sözdizimi Ağacı olarak çevrilebilir.

Bir programlama dilinde yazılmış kaynak kodunun yapısal olarak temsil edilmesini sağlar.

Örneğin aşağıdaki Dart kodunu ele alalım.

```dart
import 'database.dart';

void main() {
  connectDatabase();
}
```

Bu kodun oldukça sadeleştirilmiş bir AST gösterimi aşağıdaki gibi düşünülebilir.

```text
CompilationUnit
├── ImportDirective
│   └── database.dart
└── FunctionDeclaration
    ├── main
    └── MethodInvocation
        └── connectDatabase
```

Tutisella! bağımlılık denetimi sırasında özellikle aşağıdaki Dart direktiflerini inceler.

- `import`
- `export`
- `part`
- Koşullu içe ve dışa aktarımlar

Bu incelemenin ardından sunucuya ve istemciye ait bağımlılık listeleri oluşturulur.

```text
Sunucu bağımlılıkları
         │
         ├── database.dart
         ├── authentication.dart
         └── book.dart
                   │
                   └── Ortak bağımlılık
                   │
İstemci bağımlılıkları
         │
         ├── book.dart
         ├── home_page.dart
         └── profile_page.dart
```

Tutisella! kendi ortak framework bağımlılıklarını ve izin verilen dosyaları dikkate alarak iki bağımlılık listesini karşılaştırır.

İzin verilmeyen bir çakışma tespit edilirse derleme işlemi iptal edilir.

Ayrıca istemcide kullanılamayacak SDK kütüphaneleri de denetlenir.

Örneğin aşağıdaki kütüphane sunucu dosya sistemine ve işletim sistemi kaynaklarına erişim sağlayabildiği için istemci kodlarında kullanılamaz.

```dart
import 'dart:io';
```

> Bağımlılık denetimi güvenlik açısından yardımcı bir mekanizmadır. Bir değişkenin parola veya API anahtarı içerdiğini otomatik olarak anlayamaz. Hassas verileri doğru ortamda saklama sorumluluğu geliştiriciye aittir.

[Kaynak kodu incele | DependencyCheck](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/dependency_check.dart)

## 6. SharedFiles ile ortak kod kullanmak

Bazı durumlarda sunucu ve istemci tarafında aynı veri modellerine veya yardımcı fonksiyonlara ihtiyaç duyabiliriz.

Örneğin bir kitabı temsil eden aşağıdaki Dart sınıfını ele alalım.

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

Bu sınıfı aşağıdaki konumda sakladığımızı düşünelim.

```text
bin/
├── my_app.dart
├── app.dart
└── shared/
    └── book.dart
```

Hem sunucu hem de istemci tarafında kullanacağımız bu dosyaya `sharedFiles` üzerinden izin verebiliriz.

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'shared/book.dart',
  ],
);
```

Dosya yolları sunucu giriş dosyasının bulunduğu dizine göre değerlendirilir.

### Hangi dosyalar paylaşılabilir?

| Dosya içeriği | Paylaşılması uygun mu? |
|---|---|
| Veri modelleri | Evet |
| Matematiksel hesaplamalar | Evet |
| Tarih biçimlendirme fonksiyonları | Evet |
| Genel doğrulama fonksiyonları | Evet |
| Herkese açık sabit değerler | Evet |
| Veritabanı bağlantı bilgileri | Hayır |
| Özel API anahtarları | Hayır |
| Şifreleme için kullanılan gizli anahtarlar | Hayır |
| Sunucuya özel kimlik doğrulama servisleri | Hayır |

`sharedFiles` parametresi bir dosyanın ortak kullanımına izin verir. Dosyanın içerisindeki bilgileri gizlemez veya şifrelemez.

Bir bağımlılık hatasıyla karşılaştığında ilgili dosyayı doğrudan `sharedFiles` listesine eklemeden önce içeriğini ve bağımlılıklarını incelemelisin.

## 7. Aynı paket iki farklı ortamda nasıl çalışıyor?

Sunucu ve istemci tarafında aşağıdaki paketi kullandığımızı fark etmiş olabilirsin.

```dart
import 'package:tutisella/tutisella.dart';
```

Peki aynı paket, birbirinden farklı iki çalışma ortamındaki özellikleri nasıl yönetiyor?

Tutisella! bunun için Dart'ın **Conditional Exports**, yani koşullu dışa aktarım özelliğinden yararlanır.

Örneğin kaynak kodunda `Client` sınıfı aşağıdaki şekilde dışa aktarılmaktadır.

```dart
export 'src/utils/network/client_server.dart'
    if (dart.library.js_interop)
        'src/utils/network/client_web.dart';
```

Derleme ortamına göre farklı dosyalar seçilir.

```text
                 Client
                    │
        ┌───────────┴───────────┐
        ▼                       ▼
    Sunucu                   Tarayıcı
        │                       │
client_server.dart       client_web.dart
```

Tarayıcı tarafında `Client.send()` gerçek bir HTTP isteği gerçekleştirir.

Sunucu tarafındaki karşılığı ise bu metodun yalnızca tarayıcıda kullanılabileceğini bildirir ve `null` döndürür.

Benzer bir yaklaşım aşağıdaki yapılarda da kullanılmaktadır.

- `Navigator`
- `State`
- `Session`
- `Assets`
- `TutisellaDB`
- Picker sistemleri
- Animasyon sistemleri

Bu mekanizma sayesinde aynı Dart arayüzü üzerinden farklı çalışma ortamlarına uygun uygulamalar seçilebilir.

[Kaynak kodu incele | Tutisella! koşullu dışa aktarımları](https://github.com/Welverus/Tutisella/blob/main/lib/tutisella.dart)

[Dart | Koşullu içe ve dışa aktarımlar](https://dart.dev/tools/pub/create-packages#conditionally-importing-and-exporting-library-files)

## 8. İlk sayfa isteğinde neler gerçekleşir?

Bir kullanıcının web sitemizi ilk kez ziyaret ettiğini düşünelim.

```text
http://localhost:8884/profile
```

Tarayıcı ilgili adrese bir HTTP isteği gönderir.

Sunucu isteği değerlendirir, uygun sayfayı bulur ve `builder` fonksiyonunu çalıştırarak HTML belgesini oluşturur.

Bu yönteme **Server-Side Rendering (SSR)** adı verilir.

```text
Tarayıcı
    │
    │ GET /profile
    ▼
Tutisella! Sunucusu
    │
    ├── handle()
    ├── Sayfa eşleştirme
    ├── builder(data)
    ├── Block.toHTML()
    └── HTML belgesi
            │
            ▼
        Tarayıcı
```

Tarayıcı HTML belgesini aldıktan sonra içerisindeki JavaScript dosyasını yükler.

```html
<script defer src="/main.js"></script>
```

Gerçek uygulamada dosya adresine derleme kimliği de eklenebilir.

JavaScript çalıştırıldığında Tutisella! istemci tarafındaki başlatma işlemlerini gerçekleştirir.

1. HTML belgesiyle JavaScript çıktısının derleme kimliklerini kontrol eder.
2. Sunucunun gönderdiği sayfa verilerini okur.
3. Mevcut sayfanın Block yapısını yeniden değerlendirir.
4. Olay dinleyicilerini ilgili HTML elemanlarına bağlar.
5. Gezinme sistemini başlatır.
6. Varsa `pageStarted` fonksiyonunu çalıştırır.

Sunucuda oluşturulmuş HTML belgesinin istemci tarafında etkileşimli hâle getirilmesi genel olarak **hydration** kavramıyla açıklanır.

### Builder fonksiyonu neden birden fazla kez çalışıyor?

Aşağıdaki örneği inceleyelim.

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

Bu fonksiyon hem sunucu HTML belgesini oluştururken hem de istemci arayüzü hazırlarken çalışabilir.

Ayrıca `setState()` ve uygulama içi sayfa geçişleri sırasında yeniden değerlendirilebilir.

Bu nedenle `builder` içerisinde aşağıdaki gibi yan etkilere sahip işlemler gerçekleştirmekten kaçınmalısın.

- Veritabanına yeni kayıt eklemek.
- Ödeme işlemi başlatmak.
- E-posta göndermek.
- Sürekli yeni zamanlayıcılar oluşturmak.
- Her değerlendirmede HTTP isteği göndermek.

`builder` fonksiyonunun temel sorumluluğu mevcut verilerden kullanıcı arayüzünü oluşturmaktır.

[Kaynak kodu incele | Sunucu tarafında HTML üretimi](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart)

[Kaynak kodu incele | İstemci başlatma mekanizması](https://github.com/Welverus/Tutisella/blob/main/lib/client.dart)

[Kaynak kodu incele | Reaktif istemci](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart)

## 9. Sunucudan istemciye veri aktarmak

Sunucuda elde ettiğimiz verileri bir sayfaya aktarmak için `Server.getPage()` metodundan yararlanabiliriz.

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

Ardından `app.dart` içerisinde bu verileri kullanabiliriz.

```dart
Page(
  path: '/profile',
  builder: (data) => [
    Block.h1(data['username']),
    Block.p('Seviye: ${data['level']}'),
  ],
)
```

Peki bu veriler sunucu ve istemci arasında nasıl aktarılmaktadır?

Tutisella! sayfaya verilen `data` nesnesini öncelikle JSON biçimine dönüştürür.

```dart
final json = jsonEncode(data);
```

Ardından UTF-8 ve Base64 kodlamalarını uygular.

```dart
final encodedData = base64Encode(
  utf8.encode(json),
);
```

Elde edilen değer HTML belgesinin `head` bölümüne eklenir.

```html
<meta
  name="tutisella-page-data"
  content="..."
>
```

İstemci başlatıldığında bu veri okunur, kodlamalar çözümlenir ve yeniden bir Dart `Map` nesnesine dönüştürülür.

```dart
final data = jsonDecode(
  utf8.decode(
    base64Decode(encodedData),
  ),
);
```

Böylece sunucu ve istemci aynı sayfa verileri üzerinden arayüzü oluşturabilir.

### Base64 güvenli midir?

**Base64 bir kodlama yöntemidir. Kriptografik gizlilik sağlamaz.**

Tarayıcıya gönderilen Base64 verileri kolaylıkla çözümlenebilir.

Aşağıdaki kullanım ciddi bir güvenlik problemine neden olur.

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

`builder` içerisinde yalnızca `username` değerini görüntülesen bile diğer alanlar HTML belgesine dahil edilir.

Bu nedenle yalnızca istemcinin ihtiyaç duyduğu alanları göndermelisin.

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': user.username,
    'profileImage': user.profileImage,
  },
);
```

Ayrıca gönderilen verilerin JSON biçimine dönüştürülebilir olması gerekir.

## 10. Client.send ile sunucuya istek göndermek

Kullanıcının sayfayı ziyaret ettikten sonra sunucuyla yeniden iletişim kurması gerekebilir.

Örneğin:

- Bir ürünün stok durumunu sorgulamak.
- Kullanıcı bilgilerini güncellemek.
- Bir kitabı favorilere eklemek.
- Kullanıcı girişi gerçekleştirmek.
- Arama sonuçlarını getirmek.

Tutisella! bu işlemler için üç temel metot sunar.

| Metot | Çalışma ortamı | Görevi |
|---|---|---|
| `Client.send()` | İstemci | Sunucuya JSON verisi gönderir. |
| `Server.read()` | Sunucu | HTTP isteğini doğrular ve veriyi okur. |
| `Server.reply()` | Sunucu | JSON biçiminde yanıt oluşturur. |

İletişim süreci aşağıdaki şekilde gerçekleşir.

```text
İstemci                            Sunucu
   │                                  │
   │ Client.send()                    │
   │─────────────────────────────────►│
   │          HTTP POST               │
   │                                  │
   │                          Server.read()
   │                                  │
   │                           İşlemler
   │                                  │
   │                         Server.reply()
   │◄─────────────────────────────────│
   │          JSON Yanıtı             │
   │                                  │
   ▼                                  ▼
Arayüzü güncelle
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

Bu işlem aynı kökene bir HTTP `POST` isteği gönderir.

İsteğin gövdesi JSON biçimindedir.

```json
{
  "id": "42"
}
```

Tutisella! gerekli HTTP başlıklarını otomatik olarak oluşturur.

```http
Content-Type: application/json; charset=utf-8
Accept: application/json
X-Tutisella-Request: 1
```

### Server.read()

Sunucuya ulaşan istek `handle` içerisinde okunabilir.

```dart
final data = await Server.read(request);

if (data == null) return null;

final id = data['id'];
```

`Server.read()` doğrulama başarısız olduğunda `null` döndürür. Tutisella! ilgili hata yanıtını otomatik olarak hazırlar.

### Server.reply()

Sunucuda gerçekleştirilen işlemin sonucunu istemciye göndermek için kullanılır.

```dart
return Server.reply({
  'success': true,
  'title': 'Çalıkuşu',
});
```

İstemci tarafında başarılı yanıt bir `Map<String, dynamic>` olarak elde edilir.

```dart
if (result != null) {
  print(result['title']);
}
```

Başarısız HTTP yanıtlarında, bağlantı hatalarında veya geçersiz JSON yanıtlarında `Client.send()` hatayı kaydeder ve `null` döndürür.

[Kaynak kodu incele | Client.send](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/client_web.dart)

[Kaynak kodu incele | Server.read ve Server.reply](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/server.dart)

## 11. Uygulamalı örnek: Kitap stok sorgulama

Bir kitap satış uygulaması geliştirdiğimizi düşünelim.

Sunucuda bir kitabın adı, numarası ve depoda bulunan toplam adedi tutulmaktadır.

Kullanıcının kitabın stokta bulunup bulunmadığını öğrenmesini istiyoruz. Ancak depoda kaç adet kitap bulunduğu işletmeye özel bir bilgidir.

Bu örnek üzerinden sunucu ve istemci arasındaki veri paylaşımını inceleyelim.

### Sunucu | my_app.dart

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

### İstemci | app.dart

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

### Veri akışını inceleyelim

Kullanıcı ana sayfayı ziyaret ettiğinde sunucu aşağıdaki sayfa verilerini gönderir.

```json
{
  "id": "42",
  "title": "Çalıkuşu"
}
```

Kullanıcı stok sorgulama butonuna tıkladığında istemci şu veriyi gönderir.

```json
{
  "id": "42"
}
```

Sunucu kendi içerisindeki stok miktarını değerlendirir.

```dart
book.stock > 0
```

Ardından yalnızca işlemin sonucunu istemciye gönderir.

```json
{
  "available": true
}
```

Bu örnekte sunucunun sahip olduğu bilgilerle istemcinin erişebildiği bilgiler arasında bilinçli bir ayrım oluşturduk.

| Bilgi | Sunucu | İstemci |
|---|---|---|
| Kitap numarası | `42` | `42` |
| Kitap adı | Çalıkuşu | Çalıkuşu |
| Stok miktarı | `7` | Gönderilmedi |
| Stok durumu | `true` | `true` |

Gerçek bir uygulamada `book` değişkeninin yerine veritabanından alınan bir kayıt kullanılabilir. İletişimin temel prensibi değişmeyecektir.

## 12. Özel bilgileri nasıl saklamalıyız?

Bir uygulama geliştirirken aşağıdaki gibi özel bilgilere ihtiyaç duyabilirsin.

- Veritabanı kullanıcı adı ve parolası
- Özel API anahtarları
- E-posta servislerinin erişim bilgileri
- Ödeme sistemi anahtarları
- İmzalama ve şifreleme anahtarları

Bu bilgilerin istemci derlemesine dahil edilmemesi gerekir.

### Hatalı kullanım

```dart
// app.dart

const apiKey = 'PRIVATE_API_KEY';
```

Bu değer istemci tarafındaki bir işlemde kullanılıyorsa JavaScript çıktısına dahil edilebilir.

Değişkeni özel olarak tanımlamak da bu problemi çözmez.

```dart
const _apiKey = 'PRIVATE_API_KEY';
```

Dart içerisindeki `_` karakteri kütüphane düzeyinde erişim kısıtlaması sağlar. Derlenmiş uygulama içerisindeki bir değerin gizliliğini garanti etmez.

### Sunucu ortam değişkenlerini kullanmak

Özel bilgileri sunucunun çalışma ortamından elde edebilirsin.

```dart
// server/configuration.dart

import 'dart:io';

class ServerConfig {
  static String? get apiKey {
    return Platform.environment['PRIVATE_API_KEY'];
  }
}
```

Bu dosyayı yalnızca sunucu tarafında kullanmalısın.

```dart
// my_app.dart

import 'server/configuration.dart';
```

Bir servis çağrısı gerçekleştirmeden önce gerekli yapılandırmayı kontrol edebilirsin.

```dart
final apiKey = ServerConfig.apiKey;

if (apiKey == null || apiKey.isEmpty) {
  return Server.reply(
    {'error': 'Servis kullanılamıyor.'},
    statusCode: 503,
  );
}
```

İstemci, gerçekleştirmek istediği işlemi kendi sunucusuna bildirir. Sunucu gerekli özel anahtarı kullanarak harici servisle iletişim kurar ve istemciye yalnızca paylaşılması gereken sonucu gönderir.

```text
Tarayıcı
    │
    │ İşlem talebi
    ▼
Tutisella! Sunucusu
    │
    │ Özel API anahtarı
    ▼
Harici servis
    │
    │ Servis yanıtı
    ▼
Tutisella! Sunucusu
    │
    │ Paylaşılabilir sonuç
    ▼
Tarayıcı
```

[Dart | Platform.environment](https://api.dart.dev/dart-io/Platform/environment.html)

### Assets dizinine dikkat et

Tutisella! projesindeki `assets` dizini, tarayıcıya sunulacak herkese açık kaynakları barındırır.

```text
assets/
├── images/
├── fonts/
├── docs/
└── config.json
```

Örneğin `config.json` dosyasına aşağıdaki adres üzerinden erişilebilir.

```text
http://localhost:8884/assets/config.json
```

Bu nedenle özel yapılandırma dosyalarını, veritabanı yedeklerini, `.env` dosyalarını ve gizli anahtarları `assets` dizininde saklamamalısın.

Bir dosyayı yalnızca sunucuda `Assets.readFile()` veya `Assets.readJson()` ile okuyor olman, o dosyayı özel hâle getirmez.

## 13. İstemciden gelen verilere güvenmek

Sunucu ve istemci iletişiminde önemli güvenlik prensiplerinden biri, istemciden gelen bütün verilerin doğrulanmasıdır.

Bir alışveriş uygulamasında aşağıdaki isteğin gönderildiğini düşünelim.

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

Kullanıcı tarayıcıdan gönderilen bu isteği değiştirebilir.

Fiyat bilgisinin doğruluğunu yalnızca istemcinin gönderdiği değere göre kabul eden bir sunucu, hatalı fiyatlarla işlem gerçekleştirebilir.

Daha uygun bir yaklaşım, istemcinin satın almak istediği ürünü ve miktarı bildirmesidir.

```dart
await Client.send(
  '/api/purchase',
  {
    'productId': '42',
    'quantity': 1,
  },
);
```

Sunucu ise aşağıdaki işlemleri kendisi gerçekleştirir.

1. Kullanıcının kimliğini doğrular.
2. İlgili ürünü veritabanından bulur.
3. İstenen miktarın geçerliliğini kontrol eder.
4. Güncel fiyatı güvenilir veri kaynağından alır.
5. Stok durumunu kontrol eder.
6. Toplam tutarı hesaplar.
7. Kullanıcının işlem yetkisini doğrular.
8. Gerekli koşullar sağlandığında işlemi gerçekleştirir.

Aynı prensip kullanıcı rolleri ve erişim yetkileri için de geçerlidir.

```dart
if (isAdmin) {
  // Yönetim panelini görüntüle
}
```

Bir yönetim butonunun istemci tarafında gizlenmesi, ilgili sunucu işleminin yetkisiz kullanıcılara kapatıldığı anlamına gelmez.

**Yetkilendirme kararı her zaman sunucu tarafından verilmelidir.**

## 14. Tutisella!'nın iletişim kontrolleri

Tutisella! içerisinde `Client.send()` ve `Server.read()` belirli iletişim kurallarına göre çalışır.

| Kontrol | Varsayılan davranış |
|---|---|
| HTTP yöntemi | `POST` |
| İçerik türü | `application/json` |
| İstek gövdesi | JSON nesnesi |
| İstemci istek boyutu sınırı | 1 MiB |
| Sunucu okuma boyutu sınırı | 1 MiB |
| İstemci zaman aşımı | 20 saniye |
| Sunucu okuma zaman aşımı | 10 saniye |
| İstemci istek kaynağı | Aynı köken |
| HTTP yönlendirmeleri | `Client.send()` tarafından reddedilir. |

Sunucu tarafındaki bazı doğrulama hataları aşağıdaki HTTP durum kodlarıyla ifade edilir.

| HTTP kodu | Açıklama |
|---|---|
| `400` | Geçersiz JSON veya veri yapısı |
| `403` | İzin verilmeyen istek kaynağı veya eksik istek başlığı |
| `404` | İlgili işlemin bulunamaması |
| `405` | Desteklenmeyen HTTP yöntemi |
| `408` | İstek okuma süresinin aşılması |
| `413` | İstek boyutunun sınırı aşması |
| `415` | Desteklenmeyen içerik türü |
| `500` | Beklenmeyen sunucu hatası |

Bu kontroller veri aktarımını düzenler ve belirli geçersiz istekleri reddeder.

Ancak `X-Tutisella-Request` başlığının bulunması veya isteğin beklenen JSON yapısına sahip olması kullanıcının kimliğini kanıtlamaz.

Kimlik doğrulama, oturum yönetimi, erişim yetkileri ve uygulamaya özgü veri doğrulama işlemleri ayrıca gerçekleştirilmelidir.

## 15. Önerilen proje mimarisi

Tutisella! uygulaman büyüdükçe sunucu, istemci ve ortak kodlarını farklı dizinlerde organize etmek geliştirme sürecini kolaylaştıracaktır.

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

Bu dizin yapısı bir mimari öneridir. Tutisella! uygulamanın bütün alt dizinlerini bu şekilde düzenlemeni zorunlu tutmaz.

Önemli olan dosyalar arasındaki bağımlılıkların doğru yönetilmesidir.

```text
         Sunucu             İstemci
            │                  │
            │                  │
            └───────┬──────────┘
                    ▼
               Ortak Kodlar
```

Ortak kodlar hem sunucu hem de istemci tarafından kullanılabilir. İstemciye ait kodlar sunucuya özel bağımlılıkları içe aktarmamalıdır.

## Özet

Tutisella! aynı programlama diliyle hem sunucu hem de istemci uygulamaları geliştirebilmeni sağlar. Bununla birlikte iki çalışma ortamı arasında açık bir güvenlik sınırı bulunmaktadır.

Bir Tutisella! uygulaması geliştirirken aşağıdaki prensipleri benimsemelisin.

1. `app.dart` dosyasının hem sunucuda hem de istemcide kullanıldığını unutma.
2. Sunucuya özel işlemleri giriş dosyasında veya sunucu modüllerinde gerçekleştir.
3. İstemci bağımlılıklarına gizli bilgiler dahil etme.
4. `sharedFiles` parametresini yalnızca bilinçli olarak paylaşacağın dosyalar için kullan.
5. `Server.getPage()` ve `Server.reply()` üzerinden gönderilen bütün verilerin kullanıcı tarafından okunabileceğini kabul et.
6. İstemciden gelen verileri sunucu tarafında doğrula.
7. Kimlik doğrulama ve yetkilendirme kararlarını sunucuda gerçekleştir.
8. `assets` dizininde yalnızca paylaşılabilir dosyaları bulundur.
9. Hassas bilgileri hata mesajlarına veya günlük kayıtlarına dahil etme.
10. Yayın ortamında istemci ve sunucu arasındaki iletişimi HTTPS üzerinden gerçekleştir.

## Kaynak kodları

Tutisella!'nın sunucu ve istemci mimarisini daha ayrıntılı incelemek istersen aşağıdaki kaynak dosyalarından yararlanabilirsin.

| Kaynak | Sorumluluk |
|---|---|
| [initialize.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/services/initialize.dart) | Sunucunun başlatılması ve HTTP isteklerinin yönetilmesi |
| [compile.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile.dart) | Dart kodlarının JavaScript'e derlenmesi |
| [compile_debug.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile_debug.dart) | Geliştirme modunda yeniden derleme |
| [dependency_check.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/dependency_check.dart) | AST tabanlı bağımlılık denetimi |
| [page_renderer.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart) | HTML üretimi ve sayfa verilerinin aktarılması |
| [client.dart](https://github.com/Welverus/Tutisella/blob/main/lib/client.dart) | İstemcinin başlatılması ve günlük sistemi |
| [reactive_web.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart) | İstemci arayüzü ve DOM yönetimi |
| [server.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/server.dart) | HTTP isteklerinin okunması ve yanıtlanması |
| [client_web.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/client_web.dart) | Tarayıcıdan sunucuya veri gönderilmesi |
| [tutisella.dart](https://github.com/Welverus/Tutisella/blob/main/lib/tutisella.dart) | Platforma özgü koşullu dışa aktarımlar |