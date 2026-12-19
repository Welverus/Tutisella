# Büyük Proje Düzeni

Tek sayfalık küçük denemelerde tüm kodları `app.dart` içinde tutmak kolaydır. Ancak proje büyüyüp onlarca sayfa, tekrar eden üst menüler, alt bilgi alanları ve sunucu rotaları eklendiğinde tek bir dosya hızla karmaşıklaşır.

Tutisella!, sunucu ile istemci sınırını bozmadan projeni temiz klasörlere bölmeni sağlar.

## 1. Önerilen klasör yapısı

Büyüyen bir Tutisella! projesinde sunucu tarafı, arayüz sayfaları, ortak şemalar ve sabitler birbirinden ayrılmalıdır.

```text
my_app/
├── assets/
│   ├── docs/
│   ├── images/
│   └── lang/
└── bin/
    ├── my_app.dart
    ├── app.dart
    ├── constants/
    │   ├── langs.dart
    │   └── route_names.dart
    ├── server/
    │   └── handles/
    │       └── docs.dart
    └── app/
        ├── pages/
        │   ├── home_page.dart
        │   └── docs_page.dart
        └── schemas/
            ├── top_bar.dart
            └── bottom_bar.dart
```

## 2. Giriş ve kayıt dosyaları

### `my_app.dart`

Yalnızca sunucu yapılandırmasını, dil listesini, `handle` yönlendirmelerini ve `Tutisella().init(...)` çağrısını tutar. Sayfa veya blok çizim kodu burada yer almaz.

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';
import 'constants/langs.dart';
import 'server/handles/docs.dart';

void main() {
  Tutisella().init(
    pages,
    isDebugMode: true,
    defaultLanguage: 'tr',
    languages: langs,
    handle: (request) async {
      final parts = request.url.pathSegments;
      if (parts.firstOrNull == 'docs' && parts.length == 2) {
        return handleDocs(request);
      }
      return null;
    },
  );
}
```

### `app.dart`

Tema tanımını ve sayfa listesini dışa aktarır. Tüm sayfaların tek bir `pages()` fonksiyonunda toplandığı merkez dosyadır.

```dart
import 'package:tutisella/tutisella.dart';

import 'app/pages/docs_page.dart';
import 'app/pages/home_page.dart';

final theme = TutisellaTheme(
  background: Color(0x0A0A0A),
  primary: Colors.turquoise,
);

List<Page> pages() => [
  homePage(),
  docsPage(),
];
```

## 3. Şemalar (schemas) ile tekrar kullanılabilir bileşenler

Birden fazla sayfada görünen üst menü, alt bilgi, kart veya modal pencereleri `app/schemas/` altında küçük fonksiyonlar olarak yazabilirsin.

```dart
import 'package:tutisella/tutisella.dart';

Block topBar({required int activePage}) {
  return .row(
    mainAlignment: .spaceBetween,
    decoration: Decoration(
      width: .percent(100),
      padding: .symmetric(vertical: 14, horizontal: 24),
    ),
    contents: [
      .h2('Tutisella!'),
      .row(
        gap: .px(16),
        contents: [
          .link('/', text: Lang.get('nav_home')),
          .link('/docs', text: Lang.get('nav_docs')),
        ],
      ),
    ],
  );
}
```

Bir sayfanın içinde kullanırken sadece fonksiyonu çağırman yeterlidir. Birden fazla blok döndüren şemaları ise `...bottomBar()` biçiminde yayma operatörüyle ekleyebilirsin.

## 4. Sayfalar (pages) ve işleyiciler (handles)

Her sayfa kendi dosyasında `Page` döndüren bir fonksiyon olarak yazılır.

- `app/pages/` içindeki dosyalar tarayıcıya da derlenir. Bu yüzden burada asla `dart:io`, veritabanı sürücüsü veya gizli API anahtarı bulunmamalıdır.
- `server/handles/` içindeki dosyalar yalnızca `my_app.dart` tarafından içe aktarılır. Veritabanı sorguları, `Assets.readFile(...)` okumaları veya `Session` denetimleri burada yapılır ve sonuç `Server.getPage(path, data: ...)` ile sayfaya gönderilir.

## 5. Sabitler ve paylaşılan dosyalar

Hem sunucunun hem de istemcinin ihtiyaç duyduğu saf sabit listeler (`langs.dart` gibi) ayrı bir `constants/` klasöründe tutulabilir.

Ancak aynı dosyayı hem `my_app.dart` (veya `server/`) hem de `app.dart` (veya `app/`) içe aktarıyorsa, güvenlik denetimi bunu çakışan dosya olarak durdurur. Gerçekten ikisinin de okuması gereken güvenli bir sabit dosyan varsa bunu `sharedFiles` ile açıkça bildirmelisin.

```dart
Tutisella().init(
  pages,
  sharedFiles: ['constants/langs.dart'],
);
```

## 6. Sık yapılan hatalar

**`server/` altındaki bir dosyayı yanlışlıkla sayfa dosyasından içe aktardım.**
Derleyici istemciye sızmayı önlemek için derlemeyi durdurur. Sunucu işleyicisiyle sayfa arasındaki veri akışını `import` ile değil `Server.getPage(..., data: ...)` veya `Client.send(...)` ile kur.

**Şemada `Page.info` kullandım ama ekran büyüyünce güncellenmedi.**
Şemayı bir fonksiyon olarak tanımla ve `Page.info` değerini sayfanın `builder` çağrısı sırasında taze olarak okut.

**`app.dart` dosyasını başka bir klasöre taşıdım, proje açılmıyor.**
Tutisella!, derleme sırasında giriş noktasının yanında `app.dart` dosyasını arar. Alt sayfaları istediğin kadar klasöre bölebilirsin ama `app.dart` dosyası ana giriş dosyasının yanında kalmalıdır.

## Özet

| Klasör / Dosya | Rolü | Nerede çalışır? |
|---|---|---|
| `bin/my_app.dart` | Sunucu başlatma ve rota yakalama | Yalnızca sunucu |
| `bin/server/handles/` | İş mantığı, veri hazırlama, yetkilendirme | Yalnızca sunucu |
| `bin/app.dart` | Tema ve `pages()` kayıt noktası | Sunucu ve istemci |
| `bin/app/pages/` | Sayfa tanımları | Sunucu ve istemci |
| `bin/app/schemas/` | Ortak arayüz parçaları | Sunucu ve istemci |
| `bin/constants/` | Sabit değerler (`sharedFiles` gerekebilir) | İhtiyaca göre |
