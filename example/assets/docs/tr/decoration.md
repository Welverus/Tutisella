# Stil ve Decoration

Bir sayfanın veya bloğun yalnızca ne gösterdiği değil, ekranda nasıl göründüğü de önemlidir. Her elemana ham CSS metinleri yazmak hem yazım hatalarına yol açar hem de tür denetimini ortadan kaldırır.

Tutisella!, bunun için tipli ve öngörülebilir bir `Decoration` sınıfı sunar. Genişlikten gölgeye, renklerden kaydırma çubuğuna kadar tüm CSS özelliklerini doğrudan Dart içinde, otomatik tamamlama desteğiyle yazabilirsin.

## 1. Decoration nasıl uygulanır?

`Decoration` hem `Page` sınıfında hem de bütün `Block` bileşenlerinde kullanılabilir.

```dart
Block.column(
  decoration: Decoration(
    width: .px(360),
    padding: .px(20),
    backgroundColor: Color(0x171717),
    border: .of(width: 1, color: Color(0x262626)),
    borderRadius: .px(12),
  ),
  contents: [
    .h2('Öne Çıkan Kart'),
    .p('Tüm stil özellikleri tipli olarak tanımlanır.'),
  ],
)
```

> Nokta kısaltması (`.px`, `.of`, `.center`) kullanıldığında Dart beklenen CSS türünü parametreden otomatik anlar.

### Temel stil yöntemleri

| Yöntem | Dönüş | Açıklama |
|---|---|---|
| `copyWith(...)` | `Decoration` | Belirtilen alanları değiştirip yeni bir kopya üretir. |
| `merge(other)` | `Decoration` | İki `Decoration` nesnesini çakışan ham kuralları güncelleyerek birleştirir. |
| `toMap()` | `Map<String, String>` | Üretilen CSS özelliklerini anahtar-değer haritası olarak döner. |
| `toCss()` | `String` | Satır içi `style` niteliği için birleşik CSS metni üretir. |

## 2. Ölçü ve boşluk birimleri

Genişlik, yükseklik, kenar boşluğu ve yazı boyutu gibi alanların tamamı kendi tipli değer sınıfına sahiptir ve ortak ölçü kurucuları sunar.

```dart
Decoration(
  width: .percent(100),
  maxWidth: .px(960),
  minHeight: .vh(60),
  padding: .symmetric(vertical: 16, horizontal: 24),
  margin: .only(top: 12, bottom: 24),
  gap: .rem(1.5),
)
```

### Desteklenen başlıca birimler

| Kurucu | CSS karşılığı | Kullanım alanı |
|---|---|---|
| `.px(16)` | `16px` | Sabit piksel ölçüsü |
| `.pxResponsive(...)` | `16px` | Cihaza göre uyarlanan piksel ölçüsü |
| `.percent(50)` | `50%` | Kapsayıcıya göre yüzde oranı |
| `.vw(80)` / `.vh(100)` | `80vw` / `100vh` | Görüntü alanı genişlik ve yüksekliği |
| `.dvw(100)` / `.dvh(100)` | `100dvw` / `100dvh` | Dinamik mobil görüntü alanı birimleri |
| `.em(1.2)` / `.rem(1)` | `1.2em` / `1rem` | Yazı tipi boyutuna bağlı ölçüler |
| `.ch(60)` / `.pt(12)` | `60ch` / `12pt` | Karakter genişliği ve punto birimi |

`Margin` ve `Padding` gibi dört yönlü alanlarda `.symmetric(vertical: ..., horizontal: ...)` ve `.only(top: ..., right: ..., bottom: ..., left: ...)` kısayolları da bulunur.

## 3. Renkler (Color ve Colors)

`Color` sınıfı; arka plan, metin, kenarlık, gölge ve çizgi gibi renk kabul eden tüm özelliklerle doğrudan uyumludur.

```dart
Decoration(
  color: Colors.turquoise,
  backgroundColor: Color(0x0A0A0A),
  borderColor: Color.rgba(255, 255, 255, 0.12),
)
```

### Color oluşturma yolları

| Kullanım | Açıklama |
|---|---|
| `Color(0x0A0A0A)` | 24 bit tam sayı hex değerinden renk üretir. |
| `Color.fromHex('#00D2D3')` | Metin biçimindeki hex kodunu (3, 4, 6 veya 8 hane) okur. |
| `Color.rgb(0, 210, 211)` | Kırmızı, yeşil ve mavi kanallarla (0 ile 255 arası) üretir. |
| `Color.rgba(0, 210, 211, 0.5)` | Saydamlık (`0.0` ile `1.0`) ekleyerek renk oluşturur. |
| `Color.fromARGB(255, 0, 210, 211)` | Alfa kanallı klasik 0-255 tam sayı formatını kullanır. |
| `Color.hsl(180, 100, 41)` | Ton, doygunluk ve parlaklık değerleriyle üretir. |
| `Colors.turquoise` | Standart adlandırılmış CSS renk sabitlerinden seçer. |

> Geçersiz bir hex kodu veya aralık dışı kanal değeri verildiğinde Tutisella! hata fırlatmak yerine uyarı günlüğü yazar ve güvenli olarak `Colors.transparent` döner.

## 4. Gradyanlar (Gradient)

Arka planlarda veya metin üzerinde çok renkli geçişler oluşturmak için `gradient` parametresi kullanılır.

```dart
Decoration(
  gradient: Gradient.linear(
    [Colors.turquoise, Color(0x3B82F6)],
    angle: 135,
  ),
)
```

| Kurucu | Açıklama |
|---|---|
| `Gradient.linear(colors, {angle = 180})` | Verilen açıyla doğrusal renk geçişi oluşturur. |
| `Gradient.radial(colors)` | Merkezden dışa dairesel renk geçişi oluşturur. |
| `Gradient.conic(colors, {angle = 0})` | Saat yönünde açısal konik geçiş oluşturur. |

`Gradient` en az iki renk ister. Tek renk verildiğinde veya liste boş olduğunda uyarı verir ve gradyanı devre dışı bırakır. Görseller (`img`) üzerine uygulandığında filtre katmanı olarak çalışır ve `imageOpacity` ile yoğunluğu ayarlanabilir.

## 5. Kenarlık, gölge, bulanıklık ve hareket

Kartlar, açılır pencereler ve etkileşimli butonlar için sıklıkla kullanılan bileşik özellikler de tiplidir.

```dart
Decoration(
  border: .of(width: 2, style: .solid, color: Colors.turquoise),
  borderRadius: .px(16),
  boxShadow: .combine([
    .offset(x: 0, y: 12, blur: 28, color: Color.rgba(0, 0, 0, 0.35)),
  ]),
  backdropFilter: .blur(12),
  transform: .rotate(-2),
  transition: .seconds(0.25),
)
```

| Özellik | Sık kullanılan yardımcı | Açıklama |
|---|---|---|
| `border` | `Border.of(width:, style:, color:)` | Tek satırda kalınlık, çizgi tipi ve renk verir. |
| `boxShadow` | `BoxShadow.offset(...)` / `.combine([...])` | Tekli veya çoklu kutu gölgesi tanımlar. |
| `backdropFilter` | `BackdropFilter.blur(10)` | Arka planı bulanıklaştırır veya parlaklık ayarlar. |
| `transform` | `Transform.rotate`, `.translateX`, `.translateY` | Elemanı döndürür veya kaydırır. |
| `transition` | `Transition.seconds(0.2)` / `.easeInOut` | Durum değişimlerinde yumuşak geçiş sağlar. |

## 6. Özel kaydırma çubuğu (ScrollBar)

Sayfanın veya kaydırılabilir bir bloğun kaydırma çubuğunu `scrollBar` ile gizleyebilir ya da rengini temana uyarlayabilirsin.

```dart
Decoration(
  overflowY: .scroll,
  scrollBar: ScrollBar(
    visible: true,
    width: .px(8),
    color: Color(0x404040),
    hoverColor: Colors.turquoise,
    backgroundColor: Color(0x121212),
    borderRadius: .px(8),
  ),
)
```

Kaydırma çubuğunu tamamen gizlemek için `ScrollBar(visible: false)` vermen yeterlidir.

## 7. Ham CSS kuralları (raw)

Henüz özel bir kurucuyla yazmak istemediğin veya tarayıcıya özel yeni bir CSS kuralı eklemen gereken durumlarda `raw` haritasını kullanabilirsin.

```dart
Decoration(
  padding: .px(16),
  raw: {
    'aspect-ratio': '16 / 9',
    'scroll-snap-align': 'start',
  },
)
```

`raw` içine yazdığın kurallar nihai satır içi stile eklenir. Ancak düzenli kullandığın stilleri mümkün olduğunca tipli parametrelerle yazmak hataları erken yakalamanı sağlar.

## 8. Sık yapılan hatalar

**Sayısal ölçü değerini doğrudan verdim ama kabul edilmedi.**
`width: 100` yerine `width: .px(100)` veya `width: .percent(100)` gibi ölçü birimini belirten kurucuları kullanmalısın.

**`margin` negatif verdim ama `padding` kabul etmiyor.**
CSS standardı gereği `margin` negatif değer alabilirken `padding`, `width` ve `height` gibi alanlarda en küçük değer `0` olarak sınırlanır. Negatif değer verirsen Tutisella! uyarı verir ve `0` kullanır.

**Gradyan veya gölge görünmüyor.**
`Gradient` için en az 2 renk verdiğinden, `BoxShadow` için ise bulanıklık (`blur`) veya konum (`x`, `y`) değerlerinin `0` dışında anlamlı bir değer taşıdığından emin ol.

**`copyWith` ile `raw` alanını ekledim ama eski kurallar silindi.**
`copyWith` verilen yeni `raw` haritasını eskisinin yerine koyar. İki `Decoration` nesnesinin ham kurallarını kaybetmeden birleştirmek için `merge()` metodunu kullan.

## Özet

| İhtiyaç | Kullan |
|---|---|
| Boyut ve boşluk tanımlamak | `.px()`, `.percent()`, `.vw()`, `.vh()`, `.symmetric()`, `.only()` |
| Ekrana göre piksel vermek | `.pxResponsive(isDesktop:, isTablet:, isMobile:)` |
| Renk tanımlamak | `Color(...)`, `Color.rgba(...)`, `Colors` |
| Çok renkli arka plan eklemek | `Gradient.linear`, `Gradient.radial`, `Gradient.conic` |
| Kenarlık ve gölge vermek | `Border.of(...)`, `BoxShadow.offset(...)` |
| Kaydırma çubuğunu gizlemek | `ScrollBar(visible: false)` |
| Desteklenmeyen ham CSS yazmak | `Decoration(raw: {...})` |
