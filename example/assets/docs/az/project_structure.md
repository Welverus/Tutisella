# Böyük Layihə Quruluşu

Tək səhifəlik kiçik sınaqlarda bütün kodları `app.dart` daxilində saxlamaq asandır. Lakin layihə böyüyüb onlarla səhifə, təkrarlanan üst menyular, alt məlumat sahələri və server marşrutları əlavə edildikdə tək bir fayl sürətlə qarışır.

Tutisella!, server ilə müştəri sərhədini pozmadan layihəni təmiz qovluqlara bölməyə imkan verir.

## 1. Tövsiyə olunan qovluq quruluşu

Böyüyən bir Tutisella! layihəsində server tərəfi, interfeys səhifələri, ortaq sxemlər və sabitlər bir-birindən ayrılmalıdır.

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

## 2. Giriş və qeydiyyat faylları

### `my_app.dart`

Yalnız server konfiqurasiyasını, dil siyahısını, `handle` yönləndirmələrini və `Tutisella().init(...)` çağırışını saxlayır. Səhifə və ya blok çəkmə kodu burada yer almır.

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

Tema tərifini və səhifə siyahısını ixrac edir. Bütün səhifələrin tək bir `pages()` funksiyasında toplandığı mərkəz fayldır.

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

## 3. Sxemlər (schemas) ilə təkrar istifadə oluna bilən komponentlər

Birdən çox səhifədə görünən üst menyu, alt məlumat, kart və ya modal pəncərələri `app/schemas/` altında kiçik funksiyalar kimi yaza bilərsən.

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

Bir səhifənin daxilində istifadə edərkən sadəcə funksiyanı çağırmağın kifayətdir. Birdən çox blok qaytaran sxemləri isə `...bottomBar()` formasında yayma operatoru ilə əlavə edə bilərsən.

## 4. Səhifələr (pages) və işləyicilər (handles)

Hər səhifə öz faylında `Page` qaytaran bir funksiya kimi yazılır.

- `app/pages/` daxilindəki fayllar brauzerə də tərtib edilir. Buna görə burada əsla `dart:io`, verilənlər bazası sürücüsü və ya gizli API açarı olmamalıdır.
- `server/handles/` daxilindəki fayllar yalnız `my_app.dart` tərəfindən idxal olunur. Verilənlər bazası sorğuları, `Assets.readFile(...)` oxumaları və ya `Session` yoxlamaları burada aparılır və nəticə `Server.getPage(path, data: ...)` ilə səhifəyə göndərilir.

## 5. Sabitlər və paylaşılan fayllar

Həm serverin, həm də müştərinin ehtiyac duyduğu saf sabit siyahılar (`langs.dart` kimi) ayrıca bir `constants/` qovluğunda saxlanıla bilər.

Lakin eyni faylı həm `my_app.dart` (və ya `server/`), həm də `app.dart` (və ya `app/`) idxal edirsə, təhlükəsizlik yoxlaması bunu toqquşan fayl kimi dayandırır. Həqiqətən ikisinin də oxuması lazım olan təhlükəsiz sabit faylın varsa, bunu `sharedFiles` ilə açıq şəkildə bildirməlisən.

```dart
Tutisella().init(
  pages,
  sharedFiles: ['constants/langs.dart'],
);
```

## 6. Tez-tez edilən səhvlər

**`server/` altındakı bir faylı səhvən səhifə faylından idxal etdim.**
Tərtibçi müştəriyə sızmanın qarşısını almaq üçün tərtibi dayandırır. Server işləyicisi ilə səhifə arasındakı məlumat axınını `import` ilə deyil, `Server.getPage(..., data: ...)` və ya `Client.send(...)` ilə qur.

**Sxemdə `Page.info` istifadə etdim, amma ekran böyüdükdə yenilənmədi.**
Sxemi bir funksiya kimi təyin et və `Page.info` dəyərini səhifənin `builder` çağırışı zamanı təzə olaraq oxut.

**`app.dart` faylını başqa bir qovluğa köçürdüm, layihə açılmır.**
Tutisella!, tərtib zamanı giriş nöqtəsinin yanında `app.dart` faylını axtarır. Alt səhifələri istədiyin qədər qovluğa bölə bilərsən, amma `app.dart` faylı əsas giriş faylının yanında qalmalıdır.

## Xülasə

| Qovluq / Fayl | Rolu | Harada işləyir? |
|---|---|---|
| `bin/my_app.dart` | Server başlatma və marşrut tutma | Yalnız server |
| `bin/server/handles/` | İş məntiqi, məlumat hazırlama, səlahiyyətləndirmə | Yalnız server |
| `bin/app.dart` | Tema və `pages()` qeydiyyat nöqtəsi | Server və müştəri |
| `bin/app/pages/` | Səhifə tərifləri | Server və müştəri |
| `bin/app/schemas/` | Ortaq interfeys hissələri | Server və müştəri |
| `bin/constants/` | Sabit dəyərlər (`sharedFiles` tələb oluna bilər) | Ehtiyaca görə |
