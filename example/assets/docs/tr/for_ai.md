# AI için Tutisella!

Merhaba! Tutisella! kullanarak bir web uygulaması geliştirmen istendiyse doğru yerdesin. Bu özet rehber, framework'ün tüm özelliklerini tek sayfada hızlıca görmen için hazırlandı.

## 1. Tutisella! Nedir ve Kurulum

Tutisella!, hem sunucu hem tarayıcı tarafında çalışan, tamamen Dart ile yazılmış tam yığın bir web framework'üdür. Sunucuda HTML/CSS üretir, istemci Dart kodunu JavaScript'e derler. Flutter, Node.js veya ayrı SDK gerektirmez (Dart SDK `3.14.2`+ yeterlidir).

```bash
dart create -t console my_app
cd my_app
dart pub add tutisella
dart run bin/my_app.dart
```

Önerilen proje yapısı:

```text
my_app/
├── assets/
│   ├── docs/
│   └── lang/
└── bin/
    ├── my_app.dart
    ├── app.dart
    ├── app/
    │   ├── pages/
    │   ├── schemas/
    │   └── constants/
    └── server/
        └── handles/
```

Genel import: `import 'package:tutisella/tutisella.dart';` (`src/` altını doğrudan import etme). `app.dart`, giriş dosyasıyla aynı dizinde olmalıdır. Varsayılan adres `http://localhost:8884` şeklindedir.

## 2. Başlangıç (`Tutisella().init`)

```dart
import 'package:tutisella/tutisella.dart';
import 'app.dart';

Future<void> main() => Tutisella().init(
  pages,
  isDebugMode: true,
  systemLanguage: .trTR,
  defaultLanguage: 'tr',
  languages: ['tr', 'en'],
  sharedFiles: ['app/constants/shared.dart'],
  seo: const Seo(title: 'Uygulamam', description: 'Açıklama', language: 'tr'),
  handle: (request) async => null,
);
```

- `init()` içine `pages()` sonucunu değil `pages` fonksiyonunu ver.
- `isDebugMode: true`: 500 ms dosya izleme, otomatik yeniden derleme, `/_tutisella/version` ile canlı yenileme ve arama motorlarına `noindex`.
- `isDebugMode: false` (veya `TUTISELLA_CONTAINER=1`): üretim modu.
- Diğer önemli parametreler: `fileUpload`, `generateDocker`, `gzip`, istek kuyruğu (`RequestQueue`), `onClientLOG`, `onClientError`.

## 3. `Page` ve `Block`

Her sayfa `Page`, her arayüz öğesi `Block` nesnesidir. Bağlam `Block` olduğunda Dart dot shorthand (`.h1()`, `.column()`) kullanılabilir.

```dart
Page homePage() => Page(
  path: '/',
  exportStatic: true,
  cacheEnabled: true,
  preloadEnabled: true,
  cacheDuration: const Duration(minutes: 5),
  pageStarted: () {},
  pageClosed: () {},
  builder: (data) => [
    .column(
      mainAlignment: .center,
      crossAlignment: .center,
      gap: .px(12),
      contents: [
        .h1('Hoş geldiniz!'),
        .p('Tutisella Framework'),
        .button(text: 'Devam et', onClick: (_) => Navigator.goPage('/about')),
      ],
    ),
  ],
);
```

Başlıca bileşenler:

| Kategori | Bileşenler |
|---|---|
| Yerleşim | `.row`, `.column`, `.stack`, `.positioned`, `.wrap`, `.grid`, `.center`, `.spacer`, `.sizedBox` |
| Metin | `.h1`–`.h6`, `.p`, `.span`, `.strong`, `.code`, `.pre`, `.rich`, `.markdown` |
| Medya | `.image`, `.video`, `.audio`, `.icon`, `.svg`, `.canvas`, `.iframe` |
| Form | `.form`, `.inputText`, `.password`, `.email`, `.checkbox`, `.select`, `.textarea` |
| Buton | `.button`, `.submit`, `.reset` |
| Liste ve Tablo | `.ordered`, `.unordered`, `.item`, `.listView`, `.table`, `.tableRow`, `.tableCell`, `.tableHeader` |
| Gezinme | `.link`, `.nav`, `.download` |

Özel etiket için `Block(tag: 'section', id: 'hero', contents: [...])`, tekrar kullanılabilir parçalar için `Block` veya `List<Block>` döndüren Dart fonksiyonları yaz.

## 4. `Decoration`, `TutisellaTheme` ve Duyarlı Tasarım

`Decoration` ile CSS kuralları Dart nesneleri olarak tanımlanır:

```dart
Decoration(
  width: .pxResponsive(isDesktop: 960, isTablet: 680, isMobile: 340),
  padding: .pxResponsive(isDesktop: 24, isMobile: 12),
  backgroundColor: Color(0x171717),
  color: Colors.white,
  borderRadius: .px(12),
  cursor: .pointer,
  raw: {'user-select': 'none'},
)
```

- Ölçü birimleri: `.px()`, `.percent()`, `.vw()`, `.vh()` ve piksel tabanlı sınıflarda `.pxResponsive(isDesktop: ..., isTablet: ..., isMobile: ...)`.
- Zengin stil araçları: `Colors`, `Gradient`, `ScrollBar`, `boxShadow`, `backdropFilter`, `transition`, `transform`, `copyWith()`, `merge()`.
- Sayfa genel teması: `TutisellaTheme(background: ..., primary: ..., surface: ..., textColor: ..., colorScheme: .dark)` nesnesini `Page.theme` parametresine ver.
- `Page.info` kırılımları: `isMobile` (`<768`), `isTablet` (`768..1023`), `isDesktop` (`>=1024`). Ayrıca `width`, `height`, `isPortrait`, `isBrowser`, `isDebugMode`, `isStatic`, `path`, `queryParameters`, `prefersDarkMode`, `seo`. Sunucu varsayılanı `1024x768` kabul edilir.

## 5. `Attributes` ve Olaylar

HTML nitelikleri ve olaylar `attributes: Attributes(...)` veya destekleyen bloklarda doğrudan parametre (`onClick`, `onInput` vb.) ile verilir:

```dart
Block.inputText(
  id: 'username',
  placeholder: 'Kullanıcı adı',
  attributes: Attributes(
    onMouseEnter: HtmlOnMouseEnter((_) => print('Üzerinde')),
  ),
  onInput: (details) => print(details.value),
)
```

`EventDetails` üzerinden `value`, `checked`, `key`, `clientX`, `clientY`, `target`, `currentTarget` ve `preventDefault()` kullanılabilir.

## 6. Durum Yönetimi (`setState` ve `State`)

- `setState()`: Parametresiz çağrılır; Dart değişkenleri değiştikten sonra sayfa ağacını yeniden değerlendirip değişen DOM düğümlerini günceller.
- `State(id)`: Sabit ID verilmiş tekil bileşeni doğrudan yönetir: `setText()`, `setValue()`, `getValue()`, `getText()`, `setVisible()`, `setDecoration()`, `setAttributes()`, `setContents()`, `setBlock()`, `setChecked()`, `setEnabled()`, `addContent()`, `removeContent()`, `getWidth()`, `getHeight()`, `focus()`, `blur()`, `remove()`, `reset()`.

## 7. Yönlendirme ve `handle`

Sayfaları `pages()` listesine ekle. Dinamik rotalar (`/product/:id` -> `data['routeParams']['id']`) sabit rotalardan sonra değerlendirilir.

- Gezinme: `Navigator.goPage()`, `replacePage()`, `backPage()`, `forwardPage()`, `reloadPage()`, `preloadPage()`, `clearPageCache()` ve `.link()`.
- `handle(request)`: Sunucuda özel API veya dinamik sayfa yanıtı döndürmek için kullanılır. Normal akışa devam etmek için `null` döndür.
- `Server.getPage('/product/123', data: {...})`: Yalnızca `handle` içinde kullanılır; verilen adres istek adresiyle eşleşmelidir. `data` tarayıcıya gönderildiği için gizli bilgi koyma.

## 8. Sunucu-İstemci İletişimi ve Güvenlik

```dart
final result = await Client.send('/api/hello', {'name': 'JeaFriday'});
```

Sunucu tarafında `Server.read(request)` (yöntem, kaynak, içerik türü, boyut ve zaman aşımı denetler) ve `Server.reply({...})` kullanılır. Veri aktarım hataları için `TransferException` mevcuttur.

Güvenlik ve izolasyon:

- `DependencyCheck`: Sunucu ve istemci bağımlılık ağaçlarını AST ile tarar; `app.dart` içinde `dart:io`, `dart:isolate`, `dart:ffi`, `shelf` veya sunucu modülleri tespit edilirse derlemeyi iptal eder.
- Ortak saf sabit/model dosyaları `sharedFiles` ile belirtilir.
- `Assets.readFile` / `Assets.readJson` yalnızca `assets/` altını okur; `..`, `.`, `\`, `:` içeren yolları reddeder.

## 9. Çoklu Dil (`Lang`)

- `assets/lang/<dil>.json` dosyaları (`tr.json`, `en.json`...) anahtar-değer sözlüğü tutar (`{name}` yer tutucuları desteklenir).
- `init()` içinde `languages` ve `defaultLanguage` verildiğinde adresler otomatik `/<dil>/...` ön eki alır, kök `/` varsayılan dile yönlenir ve `sitemap.xml` her dil için üretilir.
- İstemci ve sunucuda: `Lang.current`, `Lang.defaultCode`, `Lang.supported`, `Lang.get('key')`, `Lang.set('en')`.
- Konsol dili (`systemLanguage`): `.trTR`, `.enEN`, `.deDE`, `.frFR`, `.zhCN`, `.ptPT`, `.arSA`, `.hiIN`, `.azAZ`, `.koKR`, `.jaJP`.

## 10. Varlıklar, İçe Aktarma, Markdown ve Kod

- `Assets.get('logo.png')`, `await Assets.readFile('...')`, `await Assets.readJson('...')`.
- `Page.imports`: `Import.googleFont('Ubuntu Mono')`, `Import.css('/assets/style.css')`, `Import.js('/assets/script.js')`.
- `Block.markdown(text)` ve `Block.code(source, decoration: Decoration(highlightLanguage: 'dart'))`.

## 11. Oturum ve Depolama

- Sunucuda çerez tabanlı `Session`: `Session.setSession()`, `Session.getSession()`, `Session.removeSession()` (yetkilendirmede sunucu doğrulaması yap).
- Tarayıcıda IndexedDB tabanlı `TutisellaDB('my_app')`: `add()`, `get()`, `getBox()`, `contains()`, `remove()`, `removeBox()`, `clear()`.

## 12. Hazır Sistemler, Dosya Yükleme ve Simgeler

| İhtiyaç | API |
|---|---|
| Bildirim | `showToast`, `showSuccessToast`, `showErrorToast`, `showWarningToast`, `showInfoToast` |
| Diyalog ve Modal | `showDialog`, `closeDialog`, `showModal`, `modalButton`, `closeModal` |
| Pano | `Clipboard.copy`, `Clipboard.paste`, `Clipboard.clear` |
| Seçiciler | `showColorPicker`, `showDatePicker`, `showTimePicker`, `showDateTimePicker`, `showDateRangePicker`, `showNumberPicker`, `showItemPicker`, `showMultiItemPicker`, `showDurationPicker`, `showFilePicker`, `showFilesPicker`, `showImagePicker` |
| Dosya yükleme | `pickFile`, `FileUpload` (`onAuthorize`, `onApprove`, `onAccess`), `FileRules` |
| Simgeler | `Block.icon`, `Icons`, `IconWeight` |

## 13. Animasyon ve Oyun Motoru

- Geçiş blokları: `animatedOpacity`, `animatedScale`, `animatedRotation`, `animatedSlide`, `animatedContainer`, davranış için `Motion`.
- Zaman çizelgesi: `animate()`, `MotionFrame`, `MotionTimeline`.
- 2B oyun: `gameSurface()`, `startGame()`, `GameLoop`, `PhysicsWorld`, `PhysicsBody`, `ParticleEmitter`.

## 14. SEO, Dağıtım ve Hata Ayıklama

- `Seo`: başlık, açıklama, canonical URL, favicon, Open Graph, Twitter kartları, robots ve JSON-LD (`Tutisella().init()` genel, `Page` sayfa bazlı).
- Çıktılar: `robots.txt`, `sitemap.xml`, `manifest.json`, statik aktarım (`exportStatic: true` -> `build/static/`, yalnızca sabit rotalar), Docker (`generateDocker`), sağlık kontrolü (`/_tutisella/health`).
- Hata ayıklama: Tarayıcıdaki `print()` ve hatalar `/_tutisella/log` üzerinden sunucu terminaline (`[CLIENT]`) iletilir; `onClientLOG` ve `onClientError` ile yakalanabilir.

## 15. İç Mimari ve Yapay Zekalar İçin Kritik Kurallar

- **Akış:** Sunucu (`Shelf` -> `RequestQueue` -> `SessionMiddleware` -> `Server.dispatch` -> `Page.find` -> `Block.toHTML`, istek izolasyonu için Dart `Zone`) ve İstemci (`DependencyCheck` -> `Dart->JS` -> `initClient` -> `initReactiveClient` -> DOM diff).
- Flutter widget'ları (`BuildContext`, `StatelessWidget`, `StatefulWidget`) kullanma.
- `app.dart` içine `dart:io` veya sunucuya özel kod ekleme.
- `Page.builder` senkrondur; içinde `await`, sürekli HTTP isteği veya zamanlayıcı kullanma (veri yüklemeyi `handle`, `pageStarted` veya olaylarda yap).
- `setState()` parametresizdir; `State` için benzersiz sabit ID ver.
- Kullanıcıya özel verileri sunucu global değişkenlerinde saklama.
- `/_tutisella/` yollarına ve üretilen `main.js` dosyasına dokunma.
- Bilmediğin bir API'yi uydurma; imzaları kontrol et ve kodu `dart analyze` ile doğrula.
