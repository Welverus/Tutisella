# Uyğunlaşan Dizayn

Veb tətbiqini yalnız geniş kompüter ekranına görə dizayn etdikdə, telefon və ya planşet istifadəçiləri daşan yazılar və qırılan menyularla qarşılaşır.

Tutisella!, əlavə CSS media sorğuları yazmadan cihaz ölçüsünü idarə edə bilməyin üçün `pxResponsive` ölçü vahidini və reaktiv `Page.info` strukturunu birlikdə təqdim edir.

## 1. Ekran qırılmaları necə müəyyən edilir?

Tutisella!, brauzer genişliyinə (`window.innerWidth`) baxaraq cihaz növünü üç qrupa ayırır.

| Xüsusiyyət | Şərt (brauzer) | Server standartı |
|---|---|---|
| `Page.info.isMobile` | `width < 768` | `false` |
| `Page.info.isTablet` | `width >= 768` və `width < 1024` | `false` |
| `Page.info.isDesktop` | `width >= 1024` | `true` |

Bununla yanaşı yönləndirmə və toxunma məlumatları da oxuna bilər.

```dart
final info = Page.info;
if (info.isPortrait) {
  print('Dikey ekran: ${info.width}x${info.height}');
}
```

## 2. pxResponsive ilə tək sətirdə uyğunlaşan ölçü

`Margin`, `Padding`, `Width`, `Height`, `FontSize` və `Gap` kimi piksel əsaslı bütün CSS sinifləri `.pxResponsive(...)` konstruktorunu dəstəkləyir.

```dart
Block.column(
  decoration: Decoration(
    width: .pxResponsive(
      isDesktop: 960,
      isTablet: 680,
      isMobile: 340,
    ),
    padding: .pxResponsive(
      isDesktop: 32,
      isMobile: 16,
    ),
    gap: .pxResponsive(
      isDesktop: 24,
      isTablet: 16,
      isMobile: 12,
    ),
  ),
  contents: [
    .h1(
      'Duyarlı Başlık',
      decoration: Decoration(
        fontSize: .pxResponsive(isDesktop: 48, isTablet: 36, isMobile: 26),
      ),
    ),
    .p('Ekran boyutu değiştiğinde ölçüler otomatik güncellenir.'),
  ],
)
```

### Dəyər miras alma sırası

Üç parametrin hamısını vermək məcburiyyətində deyilsən. Bir cihaz üçün dəyər verilməzsə, Tutisella! müəyyən edilmiş üstünlük sırası ilə digər dəyəri istifadə edir, heç biri verilməzsə `0` qaytarır.

| Aktiv cihaz | Axtarış sırası |
|---|---|
| Mobil (`isMobile`) | `isMobile` -> `isTablet` -> `isDesktop` -> `0` |
| Planşet (`isTablet`) | `isTablet` -> `isMobile` -> `isDesktop` -> `0` |
| Masaüstü (`isDesktop`) | `isDesktop` -> `isTablet` -> `isMobile` -> `0` |

Məsələn, yalnız `isDesktop: 32` və `isMobile: 16` versən, planşetdə əvvəlcə `isTablet` axtarılır; boş olduğu üçün `isMobile` (`16`) dəyərini alır. Yalnız `isMobile: 12` versən, bütün cihazlarda `12` istifadə olunur.

## 3. Düzəni Page.info ilə dəyişmək

Yalnız ölçüləri deyil, birbaşa komponent strukturunu da ekran genişliyinə görə dəyişə bilərsən. Masaüstündə yan-yana (`row`) duran kartları mobildə alt-alta (`column`) düzmək bunun ən geniş yayılmış nümunəsidir.

```dart
Page(
  path: '/',
  builder: (data) {
    final info = Page.info;
    final items = [
      _kart('Hızlı Kurulum'),
      _kart('Tek Dil Dart'),
      _kart('Otomatik SEO'),
    ];
    if (info.isMobile) {
      return [
        .column(gap: .px(12), contents: items),
      ];
    }
    return [
      .row(mainAlignment: .center, gap: .px(20), contents: items),
    ];
  },
)
```

> `builder` daxilində `Page.info` oxunduğu anda Tutisella! bu asılılığı qeydə alır. Brauzer pəncərəsi yenidən ölçüləndirildikdə (`resize` və ya `orientationchange`) səhifə avtomatik olaraq yenidən çəkilir.

## 4. İstifadə edilə bilən bütün Page.info xüsusiyyətləri

| Xüsusiyyət | Növ | Təsvir |
|---|---|---|
| `width` / `height` | `int` | Görüntü sahəsinin piksel ilə genişliyi və hündürlüyü. |
| `screenWidth` / `screenHeight` | `int` | Fiziki cihaz ekranının genişliyi və hündürlüyü. |
| `devicePixelRatio` | `double` | Ekran piksel sıxlığı nisbəti. |
| `isMobile` / `isTablet` / `isDesktop` | `bool` | Ekran genişliyinə görə cihaz sinfi. |
| `isLandscape` / `isPortrait` | `bool` | Üfüqi və ya şaquli ekran yönü. |
| `isTouch` | `bool` | Cihazın toxunma girişini dəstəkləyib-dəstəkləmədiyi. |
| `prefersDarkMode` | `bool` | İstifadəçinin qaranlıq rejim seçimi. |
| `prefersReducedMotion` | `bool` | Azaldılmış hərəkət seçimi. |
| `isOnline` / `isVisible` / `isFocused` | `bool` | Şəbəkə bağlantısı, vərəq görünməsi və fokus vəziyyəti. |

## 5. Server və müştəri davranışı

İlk HTML cavabı serverdə yaradılarkən brauzerin həqiqi ekran genişliyi hələ məlum olmur. Buna görə server tərəfində `Page.info` standart dəyərlərlə (`width: 1024`, `height: 768`, `isDesktop: true`) işləyir.

Səhifə brauzerdə açıldıqda müştəri həqiqi ekran genişliyini ölçür. Əgər ilk render ilə brauzer ölçüsü fərqlidirsə, interfeys sürətlə yenilənir.

> Serverdə sabit böyük piksel hesablamaları etmək əvəzinə `.percent(90)`, `maxWidth: .px(500)` və ya `.pxResponsive(...)` kimi elastik ölçülərdən istifadə etmək ilk açılışdakı sıçrayışı minimuma endirir.

## 6. Tez-tez edilən səhvlər

**Pəncərəni kiçiltdim, amma `Page.info.isMobile` dəyişmədi.**
`Page.info` dəyərini səhifədən kənarda qlobal dəyişəndə saxlamaq əvəzinə `builder` və ya `schema` funksiyasının daxilində yenidən oxu.

**Serverdə mobildəki interfeys çəkilmir.**
Server sorğusu zamanı ekran genişliyi məlum olmadığı üçün ilk HTML həmişə masaüstü standartı ilə yaradılır; müştəri yükləndikdə həqiqi cihaz ölçüsünə keçir.

**`pxResponsive` daxilinə faiz dəyəri verə bilmədim.**
`pxResponsive` yalnız piksel dəyərləri üçün nəzərdə tutulub. Faiz və ya görüntü vahidləri üçün `.percent(...)`, `.vw(...)` və ya `Page.info.isMobile ? .percent(90) : .px(500)` yanaşmasından istifadə et.

## Xülasə

| Ehtiyac | İstifadə et |
|---|---|
| Cihaza görə piksel ölçüsü vermək | `.pxResponsive(isDesktop:, isTablet:, isMobile:)` |
| Mobildə fərqli blok ağacı çəkmək | `if (Page.info.isMobile)` |
| Real vaxt genişliyini almaq | `Page.info.width` |
| Sistem qaranlıq rejimini yoxlamaq | `Page.info.prefersDarkMode` |
| Hərəkət həssaslığını yoxlamaq | `Page.info.prefersReducedMotion` |
