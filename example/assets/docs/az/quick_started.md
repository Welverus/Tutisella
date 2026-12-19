# Sürətli Başlanğıc

Tutisella!-nın sürətli başlanğıc bələdçisinə xoş gəlmisiniz. Bu bölmədə inkişaf mühitini hazırlayacaq, ilk veb tətbiqinizi yaradacaq və Tutisella!-nın əsas iş prinsiplərini öyrənəcəksiniz.

Bələdçi boyunca sadə bir veb səhifə yaradacaq, səhifənin görünüşünü tənzimləyəcək və istifadəçi qarşılıqlı əlaqələrinə cavab verən bir sayğac hazırlayacağıq.

## 1. Tələblər

Tutisella! istifadə etmək üçün kompüterinizdə [Dart SDK](https://dart.dev/get-dart) quraşdırılmış olması kifayətdir. Flutter, Node.js və ya əlavə bir veb inkişaf mühiti quraşdırmağınıza ehtiyac yoxdur.

Başlamazdan əvvəl terminal üzərindən Dart versiyasını yoxlayın.

```bash
dart --version
```

Tutisella! üçün ən azı Dart 3.14.2 versiyasından istifadə etməlisiniz.

Dart proqramlaşdırma dili ilə hələ tanış deyilsinizsə, [Dart dilinə giriş](https://dart.dev/language) sənədini nəzərdən keçirməyinizi tövsiyə edirik.

## 2. İlk layihənizi yaradın

Terminalı açın və aşağıdakı əmrləri ardıcıllıqla icra edin.

```bash
dart create -t console my_app
cd my_app
dart pub add tutisella
```

Bu əmrlərlə ardıcıllıqla:

1. `my_app` adlı yeni bir Dart layihəsi yaratdıq.
2. Yaratdığımız layihənin qovluğuna keçdik.
3. Tutisella! paketini layihə asılılıqlarına əlavə etdik.

Veb tətbiqi hazırlamağımıza baxmayaraq `console` şablonundan istifadə etdiyimizi fərq etmiş ola bilərsiniz. Bunun səbəbi tətbiqimizin bir Dart HTTP serveri üzərindən işə salınmasıdır. Brauzerin ehtiyac duyduğu HTML, CSS və JavaScript çıxışlarının yaradılmasını Tutisella! öz üzərinə götürür.

Dart-ın layihə yaratma və paket idarəetməsi haqqında daha ətraflı məlumat əldə etmək üçün [dart create](https://dart.dev/tools/dart-create) və [dart pub add](https://dart.dev/tools/pub/cmd/pub-add) sənədlərini nəzərdən keçirə bilərsiniz.

## 3. Layihə strukturunu hazırlamaq

Layihənin `bin` qovluğunda `my_app.dart` adlı bir fayl yaradıldığını görəcəksiniz. Eyni qovluqda `app.dart` adlı yeni bir fayl yaradın.

Bu mərhələdə istifadə edəcəyimiz fayllar bunlardır.

```text
my_app/
├── bin/
│   ├── my_app.dart
│   └── app.dart
└── pubspec.yaml
```

| Fayl | Vəzifəsi |
|---|---|
| `my_app.dart` | Tətbiqin giriş nöqtəsidir. Server burada işə salınır. |
| `app.dart` | Səhifələrin və istifadəçi interfeysinin təyin olunduğu fayldır. |
| `pubspec.yaml` | Layihə məlumatlarını, SDK tələblərini və asılılıqları ehtiva edir. |

Tutisella!, müştəri tərəfində işləyəcək kodları tərtib edərkən giriş faylının yerləşdiyi qovluqda `app.dart` faylını axtarır. Buna görə də faylın adı və yeri vacibdir.

## 4. Serveri konfiqurasiya etmək

`bin/my_app.dart` faylının mövcud məzmununu aşağıdakı kodla əvəz edin.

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

Dart tətbiqlərində proqramın işləməyə başladığı nöqtə `main()` funksiyasıdır. Burada bir `Tutisella` obyekti yaradır və `init()` metodu ilə tətbiqi işə salırıq.

İstifadə etdiyimiz parametrləri nəzərdən keçirək.

| Parametr | İzah |
|---|---|
| `pages` | Tətbiqdə olan səhifələri qaytaran funksiyadır. |
| `isDebugMode` | İnkişaf rejimini aktivləşdirir. |
| `systemLanguage` | Freymvork tərəfindən yaradılan sistem mesajlarının dilini müəyyən edir. |

Burada `pages` funksiyasını hələ təyin etməmişik. Növbəti addımda bu funksiyanı yaradacağıq.

## 5. İlk səhifənizi yaradın

`bin/app.dart` faylına aşağıdakı kodu əlavə edin.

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

Bu nümunədə Tutisella!-nın üç əsas anlayışı ilə qarşılaşırıq.

### Page

`Page`, bir veb səhifəni təmsil edir. Səhifənin ünvanı, məzmunu, teması, SEO məlumatları və həyat dövrü kimi xüsusiyyətlər bu sinif vasitəsilə idarə olunur.

`path: '/'` ifadəsi yaratdığımız səhifənin tətbiqin kök ünvanında göstəriləcəyini bildirir.

### Builder

`builder`, səhifənin məzmununu yaradan funksiyadır. Parametr olaraq səhifəyə ötürülən məlumatları alır və bir `List<Block>` qaytarır.

Tutisella!, səhifənin yaradılması və ya yenidən qiymətləndirilməsi lazım gəldikdə bu funksiyanı işə salır.

### Block

`Block`, istifadəçi interfeysini təşkil edən əsas quruluş vahididir. Başlıqlar, paraqraflar, düymələr, şəkillər və yerləşdirmə elementləri birer Block obyektidir.

Məsələn, aşağıdakı Dart kodu:

```dart
Block.h1('Merhaba Dünya!')
```

HTML tərəfində əsasən bu struktura uyğun gəlir.

```html
<h1>Merhaba Dünya!</h1>
```

Tutisella! həmçinin komponentlərin idarə olunması üçün lazım olan identifikator və üslub məlumatlarını avtomatik olaraq yaradır.

## 6. Tətbiqi işə salın

Layihənin kök qovluğunda aşağıdakı əmri icra edin.

```bash
dart run bin/my_app.dart
```

İlk işə salınma zamanı Tutisella! asılılıqları yoxlayır, müştəri kodlarını JavaScript-ə tərtib edir və HTTP serverini işə salır.

Proseslər tamamlandıqda brauzerinizdən [http://localhost:8884](http://localhost:8884) ünvanına keçin.

Yaratdığınız başlığı və paraqrafı görə bilməlisiniz.

İnkişaf rejimi aktiv olduğu müddətcə Tutisella! Dart fayllarındakı dəyişiklikləri izləyir. Müştəri kodları uğurla yenidən tərtib edildikdə brauzerdəki səhifə yenilənir. Server tərəfindəki dəyişikliklərin tətbiq olunması üçün tətbiqi yenidən başlatmağınız lazım ola bilər.

## 7. İnterfeysi tənzimləmək

Bir veb səhifə yaradarkən komponentlərin görünüşünü və bir-birinə nəzərən necə yerləşdiriləcəyini müəyyən etməliyik.

Tutisella! daxilində yerləşdirmə əməliyyatları üçün `Row`, `Column` və `Grid` kimi düzülüşləri yaradan Block metodları, vizual xüsusiyyətlər üçün isə `Decoration` sinfi istifadə olunur.

`app.dart` faylımızı aşağıdakı şəkildə yeniləyək.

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

Bu nümunədə `Block.column()` istifadə edərək komponentləri şaquli olaraq sıraladıq.

- `mainAlignment` əsas oxdakı hizalanmanı müəyyən edir.
- `crossAlignment` çarpaz oxdakı hizalanmanı müəyyən edir.
- `gap` komponentlər arasındakı boşluğu müəyyən edir.
- `contents` alt komponentləri ehtiva edir.
- `decoration` komponentin vizual xüsusiyyətlərini təyin edir.

`.px(12)` ifadəsi 12 pikseli, `.vh(100)` isə brauzerin görünüş sahəsinin tam hündürlüyünü təmsil edir.

Tutisella!-nın yerləşdirmə sistemi CSS xüsusiyyətlərindən istifadə edir. Yerləşdirmə davranışlarını daha yaxşı başa düşmək üçün [CSS Flexbox](https://developer.mozilla.org/en-US/docs/Web/CSS/CSS_flexible_box_layout/Basic_concepts_of_flexbox) və [CSS uzunluq vahidləri](https://developer.mozilla.org/en-US/docs/Web/CSS/length) haqqında məlumat əldə etməyiniz faydalı olacaq.

## 8. İstifadəçi qarşılıqlı əlaqəsi və vəziyyət idarəetməsi

İndi istifadəçi bir düyməyə hər basdıqda dəyəri artan sadə bir sayğac yaradaq.

`app.dart` faylının məzmununu aşağıdakı kodla əvəz edin.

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

Düyməyə hər kliklədikdə aşağıdakı əməliyyatlar baş verir.

1. Brauzer bir klikləmə hadisəsi yaradır.
2. `onClick` funksiyası işə salınır.
3. `counter` dəyişəninin dəyəri bir artırılır.
4. `setState()` interfeysin yenidən qiymətləndirilməsini təmin edir.
5. Tutisella! lazımi dəyişiklikləri brauzerdəki HTML elementlərinə tətbiq edir.

Bu əməliyyatlar zamanı səhifənin hamısının yenidən yüklənməsi və ya serverə yeni bir HTTP sorğusu göndərilməsi tələb olunmur.

Sayğac dəyəri brauzerin yaddaşında saxlanıldığı üçün səhifə tamamilə yeniləndikdə başlanğıc dəyərinə qayıdır.

### Niyə Block yazmağı dayandırdıq?

Son nümunədə `Block.column()` əvəzinə `.column()`, `Block.h1()` əvəzinə `.h1()` istifadə etdiyimizi fərq etmiş ola bilərsiniz.

Bu istifadə Dart-ın [Dot Shorthands](https://dart.dev/language/dot-shorthands) xüsusiyyəti sayəsində mümkündür. Dart gözlənilən məlumat növünü kontekstdən çıxara bildiyi hallarda sinif adını təkrar yazmağımıza ehtiyac qoymur.

Beləliklə, aşağıdakı iki ifadə eyni nəticəni verir.

```dart
Block title = Block.h1('Merhaba!');
```

```dart
Block title = .h1('Merhaba!');
```

## 9. Tutisella! arxa planda necə işləyir?

İndiyə qədər yalnız Dart kodu yazaraq həm bir HTTP serveri, həm də interaktiv bir veb interfeysi yaratdıq.

Bu əməliyyatın baş tutması üçün Tutisella! tətbiqi iki fərqli iş mühitində qiymətləndirir.

### Server tərəfi

Brauzer bir səhifə tələb etdikdə server müvafiq `Page` obyektini tapır. Səhifənin `builder` funksiyasını işə salaraq Block ağacını yaradır və bu ağacı HTML ilə CSS çıxışına çevirir.

Bu yanaşma [Server Tərəfli Yaratma (SSR)](https://web.dev/articles/rendering-on-the-web) adlanır.

### Müştəri tərəfi

Tutisella!, brauzerdə işləməli olan Dart kodlarını JavaScript-ə tərtib edir. Brauzer bu kodları işə salaraq istifadəçi qarşılıqlı əlaqələrini, vəziyyət dəyişikliklərini və səhifə keçidlərini idarə edir.

Bir interfeys dəyişikliyi baş verdikdə Tutisella! mövcud DOM strukturunu yeni yaradılan strukturla müqayisə edir və lazımi yeniləmələri icra edir.

Bu arxitektura səbəbindən `app.dart` daxilində istifadə etdiyiniz kitabxanaların həm server, həm də brauzer mühiti ilə uyğun olması lazımdır. Verilənlər bazası bağlantıları, məxfi açarlar və serverə məxsus əməliyyatlar server tərəfində saxlanılmalıdır.
