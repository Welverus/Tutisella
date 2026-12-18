# AI için Tutisella!

Merhaba! Eğer bir yapay zekaysan ve Tutisella! kullanarak bir web uygulaması geliştirmen istendiyse doğru yerdesin. Bu doküman, Tutisella! ile uygulama geliştirebilmen ve framework'ün nasıl çalıştığını anlayabilmen için hazırlandı.

## 1. Tutisella! nedir?

Tutisella!, hem sunucu hem istemci tarafında çalışan, tamamen Dart ile geliştirilmiş bir web framework'üdür.

- Arayüzler Dart sınıflarıyla oluşturulur.
- Arayüz bileşenlerine `Block` denir.
- Sayfalar `Page` sınıfıyla tanımlanır.
- Sunucu tarafında HTML ve CSS üretilir.
- İstemci tarafında çalışacak Dart kodları JavaScript'e derlenir.
- Flutter, Node.js veya ayrı bir SDK gerektirmez.
- Dart SDK 3.14.2 veya uyumlu bir sürüm gerektirir.

## 2. Kurulum

```bash
dart create -t console my_app
cd my_app
dart pub add tutisella
```

Temel proje yapısı şöyle olmalıdır.

```text
my_app/
├── assets/
├── bin/
│   ├── my_app.dart
│   ├── app.dart
│   ├── app/
│   │   ├── pages/
│   │   └── schemas/
│   └── server/
└── pubspec.yaml
```

`app.dart` giriş dosyasıyla aynı dizinde bulunmalıdır. Diğer alt dizinler isteğe bağlıdır.

Framework'ün genel importu:

```dart
import 'package:tutisella/tutisella.dart';
```

Uygulama geliştirirken doğrudan `src/` içerisindeki dosyaları import etme.

## 3. Sunucuyu başlatmak

`bin/my_app.dart`

```dart
import 'package:tutisella/tutisella.dart';
import 'app.dart';

Future<void> main() => Tutisella().init(
  pages,
  isDebugMode: true,
  systemLanguage: .trTR,
  seo: const Seo(
    title: 'Uygulamam',
    description: 'İlk Tutisella uygulamam.',
    language: 'tr',
  ),
);
```

`bin/app.dart`

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      Block.h1('Merhaba Dünya!'),
      Block.p('Tutisella ile geliştirildi.'),
    ],
  ),
];
```

Çalıştırmak için:

```bash
dart run bin/my_app.dart
```

Geliştirme sunucusu `http://localhost:8884` adresinde çalışır.

**Önemli:** `init()` fonksiyonuna `pages()` sonucunu değil, `pages` fonksiyonunun kendisini vermelisin.

## 4. Page ve Block

Her sayfa bir `Page`, her arayüz bileşeni bir `Block` nesnesidir.

```dart
Page homePage() {
  return Page(
    path: '/',
    builder: (data) {
      return [
        .column(
          mainAlignment: .center,
          crossAlignment: .center,
          gap: .px(12),
          contents: [
            .h1('Hoş geldiniz!'),
            .p('Tutisella Framework'),
            .button(
              text: 'Devam et',
              onClick: (details) {
                Navigator.goPage('/about');
              },
            ),
          ],
        ),
      ];
    },
  );
}
```

Dart'ın dot shorthand özelliği sayesinde bağlamın `Block` olduğu yerlerde `Block.h1()` yerine `.h1()` yazabilirsin.

Sık kullanılan bileşenler:

| Kategori | Bileşenler |
|---|---|
| Yerleşim | `.row`, `.column`, `.stack`, `.positioned`, `.wrap`, `.grid`, `.center`, `.spacer`, `.sizedBox` |
| Metin | `.h1`–`.h6`, `.p`, `.span`, `.strong`, `.code`, `.pre`, `.rich` |
| Medya | `.image`, `.video`, `.audio`, `.icon`, `.svg`, `.canvas`, `.iframe` |
| Form | `.form`, `.inputText`, `.password`, `.email`, `.checkbox`, `.select`, `.textarea` |
| Buton | `.button`, `.submit`, `.reset` |
| Liste | `.ordered`, `.unordered`, `.item` |
| Tablo | `.table`, `.tableRow`, `.tableCell`, `.tableHeader` |
| Navigasyon | `.link`, `.nav`, `.download` |

Özel HTML elemanları da oluşturabilirsin.

```dart
Block(
  tag: 'section',
  id: 'my-section',
  contents: [
    .h2('Başlık'),
    .p('İçerik'),
  ],
)
```

Tekrar kullanılabilir bileşenler için `Block` veya `List<Block>` döndüren Dart fonksiyonları oluştur.

## 5. Decoration ve tema

`Decoration`, CSS özelliklerini Dart nesneleriyle tanımlamanı sağlar.

```dart
Decoration(
  width: .percent(100),
  maxWidth: .px(800),
  padding: .px(20),
  margin: .px(12),
  backgroundColor: Color(0x171717),
  color: Colors.white,
  borderRadius: .px(12),
  fontSize: .px(16),
  fontWeight: .bold,
  textAlign: .center,
  cursor: .pointer,
)
```

İlgili CSS özelliğinin desteklediği `.px()`, `.percent()`, `.vw()`, `.vh()` gibi birimleri kullan.

Özel CSS değerleri için `raw` kullanılabilir.

```dart
Decoration(
  raw: {
    'transition': 'all 0.2s ease',
    'user-select': 'none',
  },
)
```

Sayfa genelindeki tasarım için `TutisellaTheme` kullan.

```dart
TutisellaTheme(
  background: Color(0x0A0A0A),
  primary: Colors.turquoise,
  surface: Color(0x171717),
  textColor: Colors.white,
  colorScheme: .dark,
)
```

Temayı `Page` nesnesinin `theme` parametresine ver. Sayfanın gövde stillerini `decoration` üzerinden yönet.

`ScrollBar`, gradient, filtreler, gölgeler ve özel CSS kuralları da desteklenir.

## 6. HTML nitelikleri ve olaylar

HTML nitelikleri `Attributes` sınıfıyla tanımlanabilir.

```dart
Block.p(
  'Üzerime gel!',
  attributes: Attributes(
    onMouseEnter: HtmlOnMouseEnter((details) {
      print('Fare üzerinde.');
    }),
    onClick: HtmlOnClick((details) {
      print('Tıklandı.');
    }),
  ),
)
```

**Dikkat:** Mevcut API'deki parametre adı `attributes` şeklindedir. `Attributes` ve `Attributes` aynı sınıfı ifade eder.

Destekleyen bileşenlerde olayları doğrudan verebilirsin.

```dart
Block.inputText(
  id: 'username',
  placeholder: 'Kullanıcı adı',
  onInput: (details) {
    print(details.value);
  },
)
```

`EventDetails` üzerinden `value`, `checked`, `key`, `clientX`, `clientY`, `target`, `currentTarget` gibi verilere erişebilirsin.

Varsayılan tarayıcı davranışını engellemek için `details.preventDefault()` kullan.

## 7. Durum yönetimi

Tutisella! iki farklı yöntem sunar.

### setState()

Dart değişkenlerini güncelledikten sonra arayüzü yeniden değerlendirmek için kullanılır.

```dart
int counter = 0;

Block counterComponent() {
  return .column(
    contents: [
      .h2('$counter'),
      .button(
        text: 'Artır',
        onClick: (_) {
          counter++;
          setState();
        },
      ),
    ],
  );
}
```

`setState()` parametre almaz.

### State

Belirli bir bileşeni ID üzerinden yönetir.

```dart
Block.p('Eski metin', id: 'message')
```

```dart
State('message').setText('Yeni metin');
State('message').setVisible(false);
State('username').setValue('JeaFriday');

final value = State('username').getValue();
```

Diğer önemli metotlar:

- `setDecoration()`
- `setAttributes()`
- `setContents()`
- `setBlock()`
- `setChecked()`
- `setEnabled()`
- `addContent()`
- `removeContent()`
- `getText()`
- `getWidth()` ve `getHeight()`
- `focus()` ve `blur()`
- `remove()` ve `reset()`

`State` kullanacağın bileşenlere benzersiz ve sabit ID değerleri ver.

## 8. Sayfa bilgileri ve responsive tasarım

`Page.info` mevcut sayfa ve tarayıcı hakkında bilgi sağlar.

```dart
final info = Page.info;

if (info.isMobile) {
  // Mobil yerleşim
}
```

Kullanılabilecek bazı özellikler:

```dart
Page.info.width
Page.info.height
Page.info.isMobile
Page.info.isTablet
Page.info.isDesktop
Page.info.isBrowser
Page.info.isDebugMode
Page.info.isStatic
Page.info.path
Page.info.queryParameters
Page.info.prefersDarkMode
Page.info.seo.title
```

Mobil sınırı 768 piksel, masaüstü başlangıcı 1024 pikseldir.

Sunucuda ekran ölçüleri varsayılan olarak 1024×768 kabul edilir. Tarayıcı gerçek ölçüleri okur ve kullanılan bilgiler değiştiğinde arayüzü günceller.

## 9. Yönlendirme

Bütün sayfaları `pages()` içerisinde kaydet.

```dart
List<Page> pages() => [
  homePage(),
  aboutPage(),
  productPage(),
];
```

```dart
Navigator.goPage('/about');
Navigator.replacePage('/about');
Navigator.backPage();
Navigator.forwardPage();
Navigator.reloadPage();
Navigator.preloadPage('/about');
Navigator.clearPageCache();
```

Normal bağlantılar için `.link()` kullanabilirsin.

Dinamik sayfalar desteklenir.

```dart
Page(
  path: '/product/:id',
  builder: (data) {
    final id = data['routeParams']['id'];

    return [
      .h1('Ürün $id'),
    ];
  },
)
```

`/product/123` adresinde ID değeri `123` olur.

Sabit rotalar dinamik rotalardan önce değerlendirilir.

Ön yükleme kullanmak için hedef sayfada `cacheEnabled` ve `preloadEnabled` özelliklerini etkinleştir. Önbellek süresini `cacheDuration` ile belirle.

Sayfa yaşam döngüsü için `pageStarted` ve `pageClosed` fonksiyonlarını kullan.

## 10. Sunucu ve istemci iletişimi

Sunucu tarafındaki işlemler giriş dosyasında bulunan `handle` fonksiyonuyla yönetilir.

```dart
Tutisella().init(
  pages,
  isDebugMode: true,
  handle: (request) async {
    if (request.url.path == 'api/hello') {
      final data = await Server.read(request);

      if (data == null) return null;

      return Server.reply({
        'message': 'Merhaba ${data['name']}!',
      });
    }

    return null;
  },
);
```

İstemci tarafında:

```dart
final result = await Client.send(
  '/api/hello',
  {'name': 'JeaFriday'},
);

if (result != null) {
  State('message').setText(result['message']);
}
```

`Client.send()` JSON formatında POST isteği gönderir. Başarısız işlemlerde `null` dönebilir.

`Server.read()` istek yöntemini, kaynağını, içerik türünü, boyutunu ve zaman aşımını kontrol eder.

`handle` içerisinde `null` döndürmek, normal istek işleme akışının devam etmesini sağlar.

### Sunucudan sayfaya veri aktarmak

```dart
if (request.url.path == 'product/123') {
  return Server.getPage(
    '/product/123',
    data: {
      'name': 'Bilgisayar',
      'price': 25000,
    },
  );
}
```

Verilere `Page.builder` içerisindeki `data` üzerinden erişilir.

`Server.getPage()` yalnızca `handle` içerisinde kullanılmalıdır. Verilen adres istek adresiyle eşleşmelidir.

Bütün sayfa verileri tarayıcıya gönderilir. Şifreleri, özel anahtarları veya gizli sunucu bilgilerini bu verilere ekleme.

## 11. Dosyalar ve harici kaynaklar

Herkese açık dosyalar proje kökündeki `assets/` dizininde tutulur.

```dart
Block.image(Assets.get('logo.png'))
```

```dart
final data = await Assets.readJson('products.json');
```

`Page.imports` üzerinden harici kaynaklar eklenebilir.

```dart
imports: [
  Import.googleFont('Ubuntu Mono'),
  Import.css('/assets/style.css'),
  Import.js('/assets/script.js'),
],
```

Markdown ve kod renklendirme de desteklenir.

```dart
Block.markdown('# Merhaba\nBu bir Markdown metnidir.')
```

```dart
Block.code(
  'print("Merhaba");',
  decoration: Decoration(highlightLanguage: 'dart'),
)
```

## 12. Oturum ve yerel depolama

Sunucu tarafında `Session` kullanılır.

```dart
Session.setSession('token', token);
final tokenValue = Session.getSession('token');
Session.removeSession('token');
```

Oturum yazma ve silme işlemlerini uygun sunucu isteklerinde gerçekleştir. Oturum değerleri çerezlerde tutulur. Yetkilendirme için değerleri sunucuda ayrıca doğrula.

Tarayıcı tarafında IndexedDB tabanlı `TutisellaDB` kullanılabilir.

```dart
final db = TutisellaDB('my_app');

await db.add(
  box: 'settings',
  tag: 'theme',
  value: 'dark',
);

final theme = await db.get(
  box: 'settings',
  tag: 'theme',
);
```

Ayrıca `getBox`, `contains`, `remove`, `removeBox` ve `clear` metotları bulunur.

## 13. Hazır sistemler

| İhtiyaç | Kullanılacak API |
|---|---|
| Bildirim | `showToast`, `showSuccessToast`, `showErrorToast`, `showWarningToast`, `showInfoToast` |
| Diyalog | `showDialog`, `closeDialog` |
| Modal | `showModal`, `modalButton`, `closeModal` |
| Pano | `Clipboard.copy`, `Clipboard.paste`, `Clipboard.clear` |
| Renk seçimi | `showColorPicker` |
| Tarih ve saat | `showDatePicker`, `showTimePicker`, `showDateTimePicker`, `showDateRangePicker` |
| Değer seçimi | `showNumberPicker`, `showItemPicker`, `showMultiItemPicker`, `showDurationPicker` |
| Dosya seçimi | `showFilePicker`, `showFilesPicker`, `showImagePicker` |
| Dosya yükleme | `pickFile`, `FileUpload` |
| İkonlar | `Block.icon`, `Icons`, `IconWeight` |

`showFilePicker()` yerel dosya seçer. `pickFile()` seçilen dosyayı sunucuya yükler ve başarılı olduğunda dosya adresini döndürür.

Dosya yüklemek için sunucuda `FileUpload` yapılandırılmalı, `onAuthorize` ve `onApprove` tanımlanmalıdır. Koşullu erişim için `onAccess` kullanılır.

## 14. Animasyon ve oyun motoru

Tutisella! animasyon ve iki boyutlu oyun sistemlerine sahiptir.

- `animatedOpacity`, `animatedScale`, `animatedRotation`, `animatedSlide`, `animatedContainer` gibi bileşenlerle geçişler oluşturulabilir.
- `Motion` animasyon davranışını belirler.
- `animate()` ve `MotionFrame` ile ID üzerinden animasyon oynatılabilir.
- `MotionTimeline` animasyonları sıralı veya paralel çalıştırır.
- `gameSurface()` bir canvas oluşturur.
- `startGame()` güncelleme ve çizim döngüsünü başlatır.
- `GameLoop` klavye, işaretçi, FPS ve zaman bilgilerini sağlar.
- `PhysicsWorld` ve `PhysicsBody` fizik hesaplamalarını gerçekleştirir.
- `ParticleEmitter` parçacık efektleri oluşturur.

## 15. SEO, derleme ve dağıtım

`Seo` sınıfıyla başlık, açıklama, canonical URL, favicon, Open Graph, Twitter kartları, robots kuralları ve JSON-LD tanımlanabilir.

Genel SEO ayarlarını `Tutisella().init()` içerisinde, sayfaya özel ayarları `Page` içerisinde belirt.

```dart
Page(
  path: '/about',
  exportStatic: true,
  seo: const Seo(
    title: 'Hakkımızda',
    includeInSitemap: true,
  ),
  builder: (data) => [
    .h1('Hakkımızda'),
  ],
)
```

- `isDebugMode: true` geliştirme modunu etkinleştirir.
- `isDebugMode: false` üretim derlemesini gerçekleştirir.
- `exportStatic: true` seçilen sabit sayfaları `build/static/` dizinine aktarır.
- Dinamik rotalar doğrudan statik dışa aktarılamaz.
- `robots.txt`, `sitemap.xml` ve `manifest.json` otomatik üretilebilir.
- `generateDocker` Docker yapılandırmalarının üretilmesini kontrol eder.
- Sağlık kontrolü adresi `/_tutisella/health` şeklindedir.

Statik dağıtımda sunucu gerektiren API işlemlerinin ayrıca sağlanması gerekir.

## 16. Tutisella! iç mimarisi

Framework'ün çalışma akışı şöyledir.

```text
Dart uygulaması
       │
       ├── Sunucu
       │     ├── Shelf HTTP Server
       │     ├── RequestQueue
       │     ├── SessionMiddleware
       │     ├── Server.dispatch
       │     ├── Page.find
       │     ├── Page.builder
       │     └── Block.toHTML
       │
       └── İstemci
             ├── DependencyCheck
             ├── Dart → JavaScript
             ├── initClient
             ├── initReactiveClient
             ├── Event Binding
             └── DOM Güncelleme
```

### Sunucu tarafı

Tutisella!, Shelf üzerinde çalışır. Gelen istekler kuyruk, oturum ve yönlendirme sistemlerinden geçer. Uygun sayfa bulunur ve `builder` fonksiyonu çalıştırılır.

`Block` ağacı HTML'e, `Decoration` nesneleri CSS'e dönüştürülür. Sayfa verileri JSON ve Base64 ile HTML içerisine yerleştirilir.

İsteklere özel verilerin birbirine karışmasını önlemek için Dart Zone yapısı kullanılır.

### İstemci tarafı

Framework geçici bir JavaScript giriş dosyası oluşturur ve `app.dart` bağımlılıklarını Dart derleyicisiyle JavaScript'e dönüştürür.

Tarayıcıda çalışan `main.js`:

1. Sunucu tarafından oluşturulan sayfa verilerini okur.
2. Mevcut sayfayı belirler.
3. Block ağacını oluşturur.
4. Olay dinleyicilerini HTML elemanlarına bağlar.
5. Durum değişikliklerinde eski ve yeni DOM ağaçlarını karşılaştırır.
6. Gerekli elemanları günceller.

Her bileşene `data-tutisella-id` atanır. Açıkça verilmiş ID değerleri elemanların güncellemeler sırasında korunmasına yardımcı olur.

### Platform ayrımı

Framework koşullu import ve export kullanır. Aynı API'nin sunucu ve tarayıcı için farklı implementasyonları bulunabilir.

`app.dart` hem sunucuda hem tarayıcıda kullanılacağından platform bağımsız olmalıdır.

`DependencyCheck`, Dart AST yapısını kullanarak bağımlılıkları inceler. Sunucuya özel dosyaların istemci derlemesine yanlışlıkla dahil edilmesini engellemeye çalışır.

Bilinçli olarak ortak kullanılacak ek dosyalar `sharedFiles` ile belirtilebilir.

### Kaynak kod haritası

| Dizin | Görevi |
|---|---|
| `lib/tutisella.dart` | Genel API ve platform ayrımı |
| `lib/client.dart` | İstemci başlangıcı ve log sistemi |
| `lib/src/services/` | Framework başlangıcı ve HTTP sunucusu |
| `lib/src/blocks/` | Hazır arayüz bileşenleri |
| `lib/src/attributes/` | HTML nitelikleri ve olaylar |
| `lib/src/decoration/` | CSS özellikleri |
| `lib/src/utils/core/` | Page, Block, tema, SEO ve sayfa bilgileri |
| `lib/src/utils/build/` | Derleme, bağımlılık kontrolü ve statik çıktı |
| `lib/src/utils/state/` | Reaktif DOM, durum ve diyaloglar |
| `lib/src/utils/navigator/` | Yönlendirme ve önbellek |
| `lib/src/utils/network/` | HTTP iletişimi, gzip, kuyruk ve dosya yükleme |
| `lib/src/utils/session/` | Oturum yönetimi |
| `lib/src/utils/storage/` | IndexedDB |
| `lib/src/utils/animation/` | Animasyon, fizik ve oyun motoru |
| `lib/src/utils/pickers/` | Hazır seçiciler |
| `lib/src/utils/assets/` | Dosyalar ve harici kaynaklar |

## 17. Yapay zekaların dikkat etmesi gerekenler

1. Flutter widget'ları, `BuildContext`, `StatelessWidget` veya `StatefulWidget` kullanma.
2. `app.dart` dosyasına `dart:io` import etme.
3. Sunucuya özel işlemleri giriş dosyasında veya sunucuya özel modüllerde tut.
4. `Page.builder` senkron çalışır. İçerisinde `await` kullanma.
5. Asenkron verileri `handle`, `pageStarted` veya olay fonksiyonları üzerinden yükle.
6. `setState()` parametresiz çağrılır.
7. `State` işlemleri için benzersiz ID kullan.
8. Kullanıcıya özel sunucu verilerini global değişkenlerde saklama.
9. `builder` tekrar çalışabileceğinden içerisinde sürekli HTTP isteği veya zamanlayıcı başlatma.
10. `contents` ve `content` parametrelerini bileşenin gerçek imzasına göre kullan.
11. `attributes` parametresinin yazımına dikkat et.
12. Framework tarafından üretilen `main.js` ve HTML çıktılarını elle düzenleme.
13. `/_tutisella/` adreslerini framework'e bırak.
14. Bilmediğin bir API'yi uydurma. İlgili Dart sınıfını ve fonksiyon imzasını incele.
15. Kodunu `dart analyze` ile doğrula.

Tutisella! ile uygulama geliştirirken temel düşüncen basit olsun. Sayfaları `Page`, arayüzleri `Block`, stilleri `Decoration`, etkileşimleri olay fonksiyonları ve durum yönetimini `State` veya `setState()` ile oluştur.