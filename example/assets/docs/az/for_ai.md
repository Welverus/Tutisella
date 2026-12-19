# AI üçün Tutisella!

Salam! Tutisella! istifadə edərək veb tətbiq hazırlamağın istənilibsə, doğru yerdəsən. Bu qısa bələdçi framework-ün bütün xüsusiyyətlərini tək səhifədə tez görməyin üçün hazırlanıb.

## 1. Tutisella! Nədir və Quraşdırma

Tutisella!, həm server, həm də brauzer tərəfində işləyən, tamamilə Dart ilə yazılmış tam yığınlı veb framework-üdür. Serverdə HTML/CSS yaradır, müştəri Dart kodunu JavaScript-ə kompilyasiya edir. Flutter, Node.js və ya ayrıca SDK tələb etmir (Dart SDK `3.14.2`+ kifayətdir).

```bash
dart create -t console my_app
cd my_app
dart pub add tutisella
dart run bin/my_app.dart
```

Tövsiyə olunan layihə strukturu:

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

Ümumi import: `import 'package:tutisella/tutisella.dart';` (`src/` altını birbaşa import etmə). `app.dart` giriş faylı ilə eyni qovluqda olmalıdır. Varsayılan ünvan `http://localhost:8884` kimidir.

## 2. Başlanğıc (`Tutisella().init`)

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
  seo: const Seo(title: 'Tətbiqim', description: 'Təsvir', language: 'tr'),
  handle: (request) async => null,
);
```

- `init()` daxilinə `pages()` nəticəsini deyil, `pages` funksiyasını ver.
- `isDebugMode: true`: 500 ms fayl izləmə, avtomatik yenidən kompilyasiya, `/_tutisella/version` ilə canlı yeniləmə və axtarış sistemlərinə `noindex`.
- `isDebugMode: false` (və ya `TUTISELLA_CONTAINER=1`): istehsal rejimi.
- Digər vacib parametrlər: `fileUpload`, `generateDocker`, `gzip`, sorğu növbəsi (`RequestQueue`), `onClientLOG`, `onClientError`.

## 3. `Page` və `Block`

Hər səhifə `Page`, hər interfeys elementi `Block` obyektidir. Kontekst `Block` olduqda Dart dot shorthand (`.h1()`, `.column()`) istifadə edilə bilər.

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
        .h1('Xoş gəldiniz!'),
        .p('Tutisella Framework'),
        .button(text: 'Davam et', onClick: (_) => Navigator.goPage('/about')),
      ],
    ),
  ],
);
```

Əsas komponentlər:

| Kateqoriya | Komponentlər |
|---|---|
| Yerləşdirmə | `.row`, `.column`, `.stack`, `.positioned`, `.wrap`, `.grid`, `.center`, `.spacer`, `.sizedBox` |
| Mətn | `.h1`–`.h6`, `.p`, `.span`, `.strong`, `.code`, `.pre`, `.rich`, `.markdown` |
| Media | `.image`, `.video`, `.audio`, `.icon`, `.svg`, `.canvas`, `.iframe` |
| Forma | `.form`, `.inputText`, `.password`, `.email`, `.checkbox`, `.select`, `.textarea` |
| Düymə | `.button`, `.submit`, `.reset` |
| Siyahı və Cədvəl | `.ordered`, `.unordered`, `.item`, `.listView`, `.table`, `.tableRow`, `.tableCell`, `.tableHeader` |
| Naviqasiya | `.link`, `.nav`, `.download` |

Xüsusi teq üçün `Block(tag: 'section', id: 'hero', contents: [...])`, təkrar istifadə edilə bilən hissələr üçün `Block` və ya `List<Block>` qaytaran Dart funksiyaları yaz.

## 4. `Decoration`, `TutisellaTheme` və Responsiv Dizayn

`Decoration` ilə CSS qaydaları Dart obyektləri kimi təyin olunur:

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

- Ölçü vahidləri: `.px()`, `.percent()`, `.vw()`, `.vh()` və piksel əsaslı siniflərdə `.pxResponsive(isDesktop: ..., isTablet: ..., isMobile: ...)`.
- Zəngin stil vasitələri: `Colors`, `Gradient`, `ScrollBar`, `boxShadow`, `backdropFilter`, `transition`, `transform`, `copyWith()`, `merge()`.
- Səhifənin ümumi teması: `TutisellaTheme(background: ..., primary: ..., surface: ..., textColor: ..., colorScheme: .dark)` obyektini `Page.theme` parametrinə ver.
- `Page.info` qırılma nöqtələri: `isMobile` (`<768`), `isTablet` (`768..1023`), `isDesktop` (`>=1024`). Həmçinin `width`, `height`, `isPortrait`, `isBrowser`, `isDebugMode`, `isStatic`, `path`, `queryParameters`, `prefersDarkMode`, `seo`. Server varsayılanı `1024x768` qəbul edilir.

## 5. `Attributes` və Hadisələr

HTML atributları və hadisələr `attributes: Attributes(...)` və ya dəstəkləyən bloklarda birbaşa parametr (`onClick`, `onInput` və s.) ilə verilir:

```dart
Block.inputText(
  id: 'username',
  placeholder: 'İstifadəçi adı',
  attributes: Attributes(
    onMouseEnter: HtmlOnMouseEnter((_) => print('Üzərində')),
  ),
  onInput: (details) => print(details.value),
)
```

`EventDetails` vasitəsilə `value`, `checked`, `key`, `clientX`, `clientY`, `target`, `currentTarget` və `preventDefault()` istifadə edilə bilər.

## 6. Vəziyyət İdarəetməsi (`setState` və `State`)

- `setState()`: Parametrsiz çağırılır; Dart dəyişənləri dəyişdikdən sonra səhifə ağacını yenidən qiymətləndirib dəyişən DOM düyünlərini yeniləyir.
- `State(id)`: Sabit ID verilmiş tək komponenti birbaşa idarə edir: `setText()`, `setValue()`, `getValue()`, `getText()`, `setVisible()`, `setDecoration()`, `setAttributes()`, `setContents()`, `setBlock()`, `setChecked()`, `setEnabled()`, `addContent()`, `removeContent()`, `getWidth()`, `getHeight()`, `focus()`, `blur()`, `remove()`, `reset()`.

## 7. Marşrutlaşdırma və `handle`

Səhifələri `pages()` siyahısına əlavə et. Dinamik marşrutlar (`/product/:id` -> `data['routeParams']['id']`) sabit marşrutlardan sonra qiymətləndirilir.

- Naviqasiya: `Navigator.goPage()`, `replacePage()`, `backPage()`, `forwardPage()`, `reloadPage()`, `preloadPage()`, `clearPageCache()` və `.link()`.
- `handle(request)`: Serverdə xüsusi API və ya dinamik səhifə cavabı qaytarmaq üçün istifadə olunur. Normal axına davam etmək üçün `null` qaytar.
- `Server.getPage('/product/123', data: {...})`: Yalnız `handle` daxilində istifadə olunur; verilən ünvan sorğu ünvanı ilə uyğun gəlməlidir. `data` brauzerə göndərildiyi üçün gizli məlumat qoyma.

## 8. Server-Müştəri Əlaqəsi və Təhlükəsizlik

```dart
final result = await Client.send('/api/hello', {'name': 'JeaFriday'});
```

Server tərəfində `Server.read(request)` (metod, mənbə, məzmun növü, ölçü və vaxt aşımını yoxlayır) və `Server.reply({...})` istifadə olunur. Məlumat ötürmə xətaları üçün `TransferException` mövcuddur.

Təhlükəsizlik və izolyasiya:

- `DependencyCheck`: Server və müştəri asılılıq ağaclarını AST ilə skan edir; `app.dart` daxilində `dart:io`, `dart:isolate`, `dart:ffi`, `shelf` və ya server modulları aşkar edilərsə, kompilyasiyanı ləğv edir.
- Ortaq saf sabit/model faylları `sharedFiles` ilə göstərilir.
- `Assets.readFile` / `Assets.readJson` yalnız `assets/` altını oxuyur; `..`, `.`, `\`, `:` ehtiva edən yolları rədd edir.

## 9. Çoxdillilik (`Lang`)

- `assets/lang/<dil>.json` faylları (`tr.json`, `en.json`...) açar-dəyər lüğəti saxlayır (`{name}` yer tutucuları dəstəklənir).
- `init()` daxilində `languages` və `defaultLanguage` verildikdə ünvanlar avtomatik `/<dil>/...` ön şəkilçisi alır, kök `/` varsayılan dilə yönlənir və `sitemap.xml` hər dil üçün yaradılır.
- Müştəri və serverdə: `Lang.current`, `Lang.defaultCode`, `Lang.supported`, `Lang.get('key')`, `Lang.set('en')`.
- Konsol dili (`systemLanguage`): `.trTR`, `.enEN`, `.deDE`, `.frFR`, `.zhCN`, `.ptPT`, `.arSA`, `.hiIN`, `.azAZ`, `.koKR`, `.jaJP`.

## 10. Resurslar, İdxal, Markdown və Kod

- `Assets.get('logo.png')`, `await Assets.readFile('...')`, `await Assets.readJson('...')`.
- `Page.imports`: `Import.googleFont('Ubuntu Mono')`, `Import.css('/assets/style.css')`, `Import.js('/assets/script.js')`.
- `Block.markdown(text)` və `Block.code(source, decoration: Decoration(highlightLanguage: 'dart'))`.

## 11. Sessiya və Saxlama

- Serverdə kukiyə əsaslanan `Session`: `Session.setSession()`, `Session.getSession()`, `Session.removeSession()` (səlahiyyətləndirmədə server doğrulaması et).
- Brauzerdə IndexedDB əsaslı `TutisellaDB('my_app')`: `add()`, `get()`, `getBox()`, `contains()`, `remove()`, `removeBox()`, `clear()`.

## 12. Hazır Sistemlər, Fayl Yükləmə və İkonlar

| Ehtiyac | API |
|---|---|
| Bildiriş | `showToast`, `showSuccessToast`, `showErrorToast`, `showWarningToast`, `showInfoToast` |
| Dialoq və Modal | `showDialog`, `closeDialog`, `showModal`, `modalButton`, `closeModal` |
| Mübadilə buferi | `Clipboard.copy`, `Clipboard.paste`, `Clipboard.clear` |
| Seçicilər | `showColorPicker`, `showDatePicker`, `showTimePicker`, `showDateTimePicker`, `showDateRangePicker`, `showNumberPicker`, `showItemPicker`, `showMultiItemPicker`, `showDurationPicker`, `showFilePicker`, `showFilesPicker`, `showImagePicker` |
| Fayl yükləmə | `pickFile`, `FileUpload` (`onAuthorize`, `onApprove`, `onAccess`), `FileRules` |
| İkonlar | `Block.icon`, `Icons`, `IconWeight` |

## 13. Animasiya və Oyun Mühərriki

- Keçid blokları: `animatedOpacity`, `animatedScale`, `animatedRotation`, `animatedSlide`, `animatedContainer`, davranış üçün `Motion`.
- Zaman xətti: `animate()`, `MotionFrame`, `MotionTimeline`.
- 2D oyun: `gameSurface()`, `startGame()`, `GameLoop`, `PhysicsWorld`, `PhysicsBody`, `ParticleEmitter`.

## 14. SEO, Yerləşdirmə və Xəta Sazlama

- `Seo`: başlıq, təsvir, canonical URL, favicon, Open Graph, Twitter kartları, robots və JSON-LD (`Tutisella().init()` ümumi, `Page` səhifə əsaslı).
- Çıxışlar: `robots.txt`, `sitemap.xml`, `manifest.json`, statik ixrac (`exportStatic: true` -> `build/static/`, yalnız sabit marşrutlar), Docker (`generateDocker`), sağlamlıq yoxlaması (`/_tutisella/health`).
- Xəta sazlama: Brauzerdəki `print()` və xətalar `/_tutisella/log` vasitəsilə server terminalına (`[CLIENT]`) ötürülür; `onClientLOG` və `onClientError` ilə tutula bilər.

## 15. Daxili Memarlıq və Süni İntellektlər Üçün Kritik Qaydalar

- **Axın:** Server (`Shelf` -> `RequestQueue` -> `SessionMiddleware` -> `Server.dispatch` -> `Page.find` -> `Block.toHTML`, sorğu izolyasiyası üçün Dart `Zone`) və Müştəri (`DependencyCheck` -> `Dart->JS` -> `initClient` -> `initReactiveClient` -> DOM diff).
- Flutter vidcetlərindən (`BuildContext`, `StatelessWidget`, `StatefulWidget`) istifadə etmə.
- `app.dart` daxilinə `dart:io` və ya serverə xas kod əlavə etmə.
- `Page.builder` sinxrondur; daxilində `await`, davamlı HTTP sorğusu və ya taymer istifadə etmə (məlumat yükləməni `handle`, `pageStarted` və ya hadisələrdə et).
- `setState()` parametrsizdir; `State` üçün unikal sabit ID ver.
- İstifadəçiyə özəl məlumatları server qlobal dəyişənlərində saxlama.
- `/_tutisella/` yollarına və yaradılan `main.js` faylına toxunma.
- Bilmədiyin bir API-ni uydurma; imzaları yoxla və kodu `dart analyze` ilə doğrula.
