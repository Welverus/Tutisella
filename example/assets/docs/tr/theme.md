# Tema

Bir web uygulamasında her başlığa, her butona ve her karta tek tek aynı renkleri ve yazı tipini yazmak hem yorucudur hem de bakımı zorlaştırır. Renk değiştirmek istediğinde onlarca dosyayı güncellemek zorunda kalırsın.

Tutisella! bu sorunu `TutisellaTheme` sınıfıyla çözer. Sayfanın arka planını, ana rengini, yazı tiplerini, koyu veya açık modunu ve tüm temel blokların ortak görünümünü tek bir yerden yönetebilirsin.

## 1. Tema oluşturmak ve sayfaya vermek

En temel biçimiyle bir tema tanımlayıp sayfaya `theme` parametresiyle verebilirsin.

```dart
import 'package:tutisella/tutisella.dart';

final theme = TutisellaTheme(
  background: Color(0x0A0A0A),
  primary: Colors.turquoise,
  onPrimary: Color(0x171717),
  surface: Color(0x171717),
  secondSurface: Color(0x262626),
  textColor: Color(0xFAFAFA),
  secondaryTextColor: Color(0xA1A1A1),
  colorScheme: .dark,
);
```

Ardından bu temayı istediğin sayfalarda kullanabilirsin.

```dart
Page(
  path: '/',
  theme: theme,
  builder: (_) => [
    .h1('Ana Sayfa'),
    .p('Tema renkleri otomatik uygulanır.'),
    .button(text: 'Devam Et'),
  ],
)
```

Temayı ortak bir dosyada veya `app.dart` içinde tanımlayıp tüm sayfalarına verebilirsin. Böylece tek bir renk değişikliği bütün uygulamana yansır.

## 2. Renk parametreleri

`TutisellaTheme`, uygulamanın renk düzenini oluşturan sekiz temel renk parametresi sunar.

| Parametre | Tür | Açıklama |
|---|---|---|
| `background` | `Color?` | Sayfa arka plan rengi. |
| `primary` | `Color?` | Ana vurgu rengi. Buton ve bağlantılarda kullanılır. |
| `onPrimary` | `Color?` | Ana vurgu rengi üzerindeki metin rengi. |
| `surface` | `Color?` | Kart, pencere ve bildirimlerin arka plan rengi. |
| `secondSurface` | `Color?` | İkincil alanlar, kod blokları ve vurgulu satırların arka planı. |
| `textColor` | `Color?` | Ana metin rengi. |
| `secondaryTextColor` | `Color?` | Yardımcı metin ve yer tutucu rengi. |
| `borderColor` | `Color?` | Kenarlık ve ayırıcı çizgi rengi. |

Bu değerler sayfaya CSS değişkeni olarak eklenir. Hiçbir değer vermezsen Tutisella! hem açık hem koyu moda uyum sağlayan varsayılan değerleri kullanır.

| Parametre | Oluşturduğu CSS değişkeni |
|---|---|
| `background` | `--tutisella-background` |
| `primary` | `--tutisella-primary` |
| `onPrimary` | `--tutisella-on-primary` |
| `surface` | `--tutisella-surface` |
| `secondSurface` | `--tutisella-second-surface` |
| `textColor` | `--tutisella-text` |
| `secondaryTextColor` | `--tutisella-secondary-text` |
| `borderColor` | `--tutisella-border` |

İstersen özel bir `Decoration` içinde bu değişkenleri doğrudan da kullanabilirsin.

## 3. Koyu ve açık mod

Tutisella!'da açık ve koyu düzeni yöneten iki ayar vardır: `TutisellaTheme` içindeki `colorScheme` ve `Page` içindeki `isDarkTheme`.

### ColorScheme

`colorScheme`, tarayıcıya ve varsayılan renklere sayfanın hangi renk düzeninde çalışacağını bildirir.

| Değer | Açıklama |
|---|---|
| `.dark` | Koyu düzeni zorlar. Varsayılan olarak aktiftir. |
| `.light` | Açık düzeni zorlar. |
| `.lightDark` | Kullanıcının işletim sistemi tercihine göre değişir. |
| `.normal` | Tarayıcının varsayılan davranışını kullanır. |
| `.onlyLight` | Yalnızca açık düzeni uygular. |
| `.onlyDark` | Yalnızca koyu düzeni uygular. |

### isDarkTheme

`Page` sınıfındaki `isDarkTheme` parametresi varsayılan olarak `true` değerindedir. Sayfa koyu olarak işaretlendiğinde HTML belgesinin `head` bölümüne tarayıcı ve koyu mod eklentileri için ilgili üst veriler eklenir.

Açık bir tema kuruyorsan hem `colorScheme` hem de `isDarkTheme` ayarını birlikte güncellemelisin.

```dart
final lightTheme = TutisellaTheme(
  background: Color(0xFFFFFF),
  primary: Color(0x111111),
  onPrimary: Color(0xFFFFFF),
  surface: Color(0xF5F5F5),
  textColor: Color(0x111111),
  secondaryTextColor: Color(0x666666),
  borderColor: Color(0xE5E5E5),
  colorScheme: .light,
);

Page(
  path: '/',
  isDarkTheme: false,
  theme: lightTheme,
  builder: (_) => [
    .h1('Açık Tema'),
    .p('Sayfa açık renk düzeninde görünür.'),
  ],
)
```

Kullanıcının sistem tercihine uyum sağlamak için `colorScheme: .lightDark` verebilir, renk vermeden Tutisella!'nın hazır açık/koyu renk geçişlerinden yararlanabilirsin.

## 4. Yazı tipleri

Tutisella!, varsayılan olarak `Geist Sans`, `Geist Mono` ve `Poppins` yazı tiplerini kendi içinden sunar. Bunlar için harici bir adres gerekmez.

Sayfanın genel yazı tipini değiştirmek için `fontFamily` parametresini kullanabilirsin.

```dart
final theme = TutisellaTheme(
  fontFamily: .sansSerif,
);
```

Özel bir yazı tipi adı vermek istersen `FontFamily.named` kullanabilirsin. Birden fazla yazı tipini yedekli tanımlamak için `FontFamily.fallbacks` vardır.

```dart
final theme = TutisellaTheme(
  fontFamily: .fallbacks([
    .named('Ubuntu Mono'),
    .monospace,
  ]),
);
```

Sistemde yüklü olmayan bir yazı tipini kullanacaksan, sayfaya `imports` ile yüklemeyi unutma.

```dart
Page(
  path: '/',
  imports: [
    Import.googleFont('Ubuntu Mono', weights: [400, 700]),
  ],
  theme: TutisellaTheme(
    fontFamily: .fallbacks([
      .named('Ubuntu Mono'),
      .monospace,
    ]),
  ),
  builder: (_) => [
    .h1('Özel Yazı Tipi'),
  ],
)
```

Yerel bir yazı tipi dosyasını yüklemek için `Import.localFont('FontAdı', 'fonts/font.woff2')` kullanabilirsin.

### Hazır FontFamily değerleri

| Değer | Karşılığı |
|---|---|
| `FontFamily.systemUi` | İşletim sistemi yazı tipi |
| `FontFamily.sansSerif` | Genel düz yazı tipi |
| `FontFamily.serif` | Tırnaklı yazı tipi |
| `FontFamily.monospace` | Sabit genişlikli yazı tipi |
| `FontFamily.uiSansSerif` | Arayüz düz yazı tipi |
| `FontFamily.uiSerif` | Arayüz tırnaklı yazı tipi |
| `FontFamily.uiMonospace` | Arayüz sabit genişlikli yazı tipi |
| `FontFamily.uiRounded` | Yuvarlatılmış arayüz yazı tipi |

## 5. Blokları toplu biçimlendirmek

Renklerin ötesinde, tüm başlıkların, tüm butonların veya tüm girdi alanlarının görünümünü `TutisellaTheme` üzerinden tek tek özelleştirebilirsin.

```dart
final theme = TutisellaTheme(
  primary: Colors.turquoise,
  onPrimary: Color(0x0A0A0A),
  h1: Decoration(
    fontSize: .px(40),
    letterSpacing: .px(-1),
  ),
  button: Decoration(
    borderRadius: .px(10),
    padding: .symmetric(vertical: 10, horizontal: 20),
  ),
  input: Decoration(
    borderRadius: .px(8),
  ),
);
```

Burada verdiğin stiller düşük öncelikli seçicilerle uygulanır. Yani herhangi bir bloğa kendi `decoration` parametresini verdiğinde, bloğun kendi stili her zaman tema stilini ezer.

### Özelleştirilebilen alanlar

| Kategori | Parametreler |
|---|---|
| Genel | `body`, `text` |
| Metinler | `h1`, `h2`, `h3`, `h4`, `h5`, `h6`, `paragraph` |
| Medya | `image`, `video`, `audio` |
| Form ve Etkileşim | `button`, `input`, `checkbox`, `radio`, `range`, `select`, `textarea`, `form`, `label` |
| Tablo | `table`, `tableHeader`, `tableRow`, `tableCell` |
| Gezinme ve Liste | `link`, `navigation`, `list`, `listItem` |
| Pencereler ve Kart | `dialog`, `modal`, `toast`, `popup`, `card` |

### Özel CSS kuralları (cssRules)

Hazır alanların yetmediği yerde sınıf adları veya seçiciler için `cssRules` haritasını kullanabilirsin.

```dart
final theme = TutisellaTheme(
  cssRules: {
    '.ozel-kart': Decoration(
      backgroundColor: Color(0x1E1E1E),
      padding: .px(16),
      borderRadius: .px(12),
    ),
    '.ozel-kart:hover': Decoration(
      borderColor: Colors.turquoise,
    ),
  },
);
```

### Varsayılan stilleri kapatmak (useDefaults)

Tutisella!, başlangıçta `button`, `input`, `h1`, `p` ve pencere sınıfları için modern bir temel stil paketi ve varsayılan yazı tipleri yükler. Sıfırdan tamamen kendi CSS yapını kurmak istersen `useDefaults: false` verebilirsin.

```dart
final rawTheme = TutisellaTheme(
  useDefaults: false,
);
```

`useDefaults: false` olduğunda varsayılan yazı tipleri ve hazır bileşen stilleri sayfaya eklenmez. Yalnızca senin tanımladığın renk değişkenleri, bileşen stilleri ve `cssRules` üretilir.

## 6. Seçici temaları ve metinleri

Tarih, saat, renk veya değer seçiciler kullanıyorsan, onların görünümünü ve dil ayarlarını da temaya bağlayabilirsin.

```dart
final theme = TutisellaTheme(
  pickerTheme: PickerTheme(
    primaryColor: Colors.turquoise,
    borderRadius: 12,
  ),
  pickerTexts: PickerTexts(
    cancel: 'Vazgeç',
    confirm: 'Seç',
  ),
  pickerSettings: PickerSettings(
    language: 'tr',
    mondayFirst: true,
    use24HourFormat: true,
  ),
);
```

| Parametre | Tür | Açıklama |
|---|---|---|
| `pickerTheme` | `PickerTheme` | Seçicilerin renk, yazı tipi ve köşe yarıçaplarını belirler. |
| `pickerTexts` | `PickerTexts` | İptal, onayla, ay ve gün adları gibi metinleri özelleştirir. |
| `pickerSettings` | `PickerSettings` | Dil, 24 saat biçimi, haftanın ilk günü ve tarih sırasını ayarlar. |

## 7. Sık yapılan hatalar

**Açık tema yaptım ama form alanları veya kaydırma çubuğu koyu kaldı.**
`Page` içindeki `isDarkTheme: false` ve `TutisellaTheme` içindeki `colorScheme: .light` ayarlarının ikisini birden verdiğinden emin ol.

**Özel yazı tipi yüklenmiyor.**
`FontFamily.named` yalnızca tarayıcıya hangi yazı tipini arayacağını söyler. Yazı tipi yerleşik değilse sayfaya `Import.googleFont(...)` veya `Import.localFont(...)` ile eklemeyi unutma.

**Tema buton rengini değiştirdim ama butonum değişmedi.**
Butonun kendi `decoration` parametresinde `backgroundColor` tanımladıysan o renk temadaki stili ezer. Genel stilin geçerli olması için blok üzerindeki özel arka planı kaldır.

**Her sayfada tema tekrar tekrar yazmak zorunda kalıyorum.**
Tek bir `TutisellaTheme` nesnesi veya getter tanımlayıp tüm sayfalarının `theme` parametresine aynı nesneyi ver.

## Özet

| İhtiyaç | Kullan |
|---|---|
| Uygulama renklerini belirlemek | `background`, `primary`, `surface`, `textColor` |
| Koyu veya açık mod seçmek | `colorScheme` ve `Page.isDarkTheme` |
| Yazı tipini değiştirmek | `fontFamily` ve gerekirse `Page.imports` |
| Tüm başlık veya butonları biçimlendirmek | `h1`, `button`, `input` gibi `Decoration` alanları |
| Özel seçici kuralları yazmak | `cssRules` |
| Yerleşik stilleri devre dışı bırakmak | `useDefaults: false` |
| Seçicileri temaya uydurmak | `pickerTheme`, `pickerTexts`, `pickerSettings` |