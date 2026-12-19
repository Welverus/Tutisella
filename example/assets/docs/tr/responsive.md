# Duyarlı Tasarım

Bir web uygulamasını yalnızca geniş bilgisayar ekranına göre tasarladığında, telefon veya tablet kullanıcıları taşan yazılarla ve kırılan menülerle karşılaşır.

Tutisella!, cihaz boyutunu ekstra CSS medya sorguları yazmadan yönetebilmen için `pxResponsive` ölçü birimini ve tepkisel `Page.info` yapısını birlikte sunar.

## 1. Ekran kırılımları nasıl belirlenir?

Tutisella!, tarayıcı genişliğine (`window.innerWidth`) bakarak cihaz türünü üç gruba ayırır.

| Özellik | Koşul (tarayıcı) | Sunucu varsayılanı |
|---|---|---|
| `Page.info.isMobile` | `width < 768` | `false` |
| `Page.info.isTablet` | `width >= 768` ve `width < 1024` | `false` |
| `Page.info.isDesktop` | `width >= 1024` | `true` |

Bunun yanında yönelim ve dokunma bilgileri de okunabilir.

```dart
final info = Page.info;
if (info.isPortrait) {
  print('Dikey ekran: ${info.width}x${info.height}');
}
```

## 2. pxResponsive ile tek satırda duyarlı ölçü

`Margin`, `Padding`, `Width`, `Height`, `FontSize` ve `Gap` gibi piksel tabanlı tüm CSS sınıfları `.pxResponsive(...)` kurucusunu destekler.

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

### Değer devralma sırası

Üç parametrenin tamamını vermek zorunda değilsin. Bir cihaz için değer verilmezse Tutisella! belirlenmiş öncelik sırasıyla diğer değeri kullanır, hiçbiri verilmezse `0` döner.

| Aktif cihaz | Arama sırası |
|---|---|
| Mobil (`isMobile`) | `isMobile` -> `isTablet` -> `isDesktop` -> `0` |
| Tablet (`isTablet`) | `isTablet` -> `isMobile` -> `isDesktop` -> `0` |
| Masaüstü (`isDesktop`) | `isDesktop` -> `isTablet` -> `isMobile` -> `0` |

Örneğin yalnızca `isDesktop: 32` ve `isMobile: 16` verirsen, tablette önce `isTablet` aranır; boş olduğu için `isMobile` (`16`) değerini alır. Yalnızca `isMobile: 12` verirsen tüm cihazlarda `12` kullanılır.

## 3. Düzeni Page.info ile değiştirmek

Sadece ölçüleri değil, doğrudan bileşen yapısını da ekran genişliğine göre değiştirebilirsin. Masaüstünde yan yana (`row`) duran kartları mobilde alt alta (`column`) dizmek bunun en yaygın örneğidir.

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

> `builder` içinde `Page.info` okunduğu anda Tutisella! bu bağımlılığı kaydeder. Tarayıcı penceresi yeniden boyutlandırıldığında (`resize` veya `orientationchange`) sayfa otomatik olarak yeniden çizilir.

## 4. Kullanılabilir tüm Page.info özellikleri

| Özellik | Tür | Açıklama |
|---|---|---|
| `width` / `height` | `int` | Görüntü alanının piksel cinsinden genişliği ve yüksekliği. |
| `screenWidth` / `screenHeight` | `int` | Fiziksel cihaz ekranının genişliği ve yüksekliği. |
| `devicePixelRatio` | `double` | Ekran piksel yoğunluğu oranı. |
| `isMobile` / `isTablet` / `isDesktop` | `bool` | Ekran genişliğine göre cihaz sınıfı. |
| `isLandscape` / `isPortrait` | `bool` | Yatay veya dikey ekran yönelimi. |
| `isTouch` | `bool` | Cihazın dokunmatik girişi destekleyip desteklemediği. |
| `prefersDarkMode` | `bool` | Kullanıcının koyu mod tercihi. |
| `prefersReducedMotion` | `bool` | Azaltılmış hareket tercihi. |
| `isOnline` / `isVisible` / `isFocused` | `bool` | Ağ bağlantısı, sekme görünürlüğü ve odak durumu. |

## 5. Sunucu ve istemci davranışı

İlk HTML yanıtı sunucuda oluşturulurken tarayıcının gerçek ekran genişliği henüz bilinmez. Bu nedenle sunucu tarafında `Page.info` varsayılan değerlerle (`width: 1024`, `height: 768`, `isDesktop: true`) çalışır.

Sayfa tarayıcıda açıldığında istemci gerçek ekran genişliğini ölçer. Eğer ilk render ile tarayıcı boyutu farklıysa arayüz hızla güncellenir.

> Sunucuda sabit büyük piksel hesapları yapmak yerine `.percent(90)`, `maxWidth: .px(500)` veya `.pxResponsive(...)` gibi esnek ölçüler kullanmak ilk açılıştaki sıçramayı en aza indirir.

## 6. Sık yapılan hatalar

**Pencereyi küçülttüm ama `Page.info.isMobile` değişmedi.**
`Page.info` değerini sayfa dışında küresel bir değişkende saklamak yerine `builder` veya `schema` fonksiyonunun içinde taze olarak oku.

**Sunucuda mobildeki arayüz çizilmiyor.**
Sunucu isteği sırasında ekran genişliği bilinmediği için ilk HTML her zaman masaüstü varsayılanıyla üretilir; istemci yüklendiğinde gerçek cihaz boyutuna geçer.

**`pxResponsive` içine yüzde değeri veremedim.**
`pxResponsive` yalnızca piksel değerleri için tasarlanmıştır. Yüzde veya görüntü birimleri için `.percent(...)`, `.vw(...)` veya `Page.info.isMobile ? .percent(90) : .px(500)` yaklaşımını kullan.

## Özet

| İhtiyaç | Kullan |
|---|---|
| Cihaza göre piksel ölçüsü vermek | `.pxResponsive(isDesktop:, isTablet:, isMobile:)` |
| Mobilde farklı blok ağacı çizmek | `if (Page.info.isMobile)` |
| Gerçek zamanlı genişlik almak | `Page.info.width` |
| Sistem koyu modunu kontrol etmek | `Page.info.prefersDarkMode` |
| Hareket hassasiyetini kontrol etmek | `Page.info.prefersReducedMotion` |
