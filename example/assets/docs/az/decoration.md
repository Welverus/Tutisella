# Stil və Decoration

Bir səhifənin və ya blokun yalnız nə göstərdiyi deyil, ekranda necə göründüyü də vacibdir. Hər elementə xam CSS mətnləri yazmaq həm yazı xətalarına gətirib çıxarır, həm də tip yoxlamasını aradan qaldırır.

Tutisella! bunun üçün tipləndirilmiş və proqnozlaşdırıla bilən `Decoration` sinfi təqdim edir. Enindən kölgəyə, rənglərdən sürüşdürmə çubuğuna qədər bütün CSS xüsusiyyətlərini birbaşa Dart içində, avtomatik tamamlama dəstəyi ilə yaza bilərsən.

## 1. Decoration necə tətbiq olunur?

`Decoration` həm `Page` sinfində, həm də bütün `Block` komponentlərində istifadə edilə bilər.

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

> Nöqtə qısaltması (`.px`, `.of`, `.center`) istifadə edildikdə Dart gözlənilən CSS tipini parametrdən avtomatik anlayır.

### Əsas stil metodları

| Metod | Qaytarılan | İzah |
|---|---|---|
| `copyWith(...)` | `Decoration` | Göstərilən sahələri dəyişdirib yeni bir nüsxə yaradır. |
| `merge(other)` | `Decoration` | İki `Decoration` obyektini toqquşan xam qaydaları yeniləyərək birləşdirir. |
| `toMap()` | `Map<String, String>` | Yaradılan CSS xüsusiyyətlərini açar-dəyər xəritəsi kimi qaytarır. |
| `toCss()` | `String` | Sətir içi `style` atributu üçün birləşdirilmiş CSS mətni yaradır. |

## 2. Ölçü və boşluq vahidləri

En, hündürlük, kənar boşluğu və şrift ölçüsü kimi sahələrin hamısı öz tipləndirilmiş dəyər sinfinə malikdir və ortaq ölçü konstruktorları təqdim edir.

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

### Dəstəklənən əsas vahidlər

| Konstruktor | CSS qarşılığı | İstifadə sahəsi |
|---|---|---|
| `.px(16)` | `16px` | Sabit piksel ölçüsü |
| `.pxResponsive(...)` | `16px` | Cihaza görə uyğunlaşdırılan piksel ölçüsü |
| `.percent(50)` | `50%` | Konteynerə görə faiz nisbəti |
| `.vw(80)` / `.vh(100)` | `80vw` / `100vh` | Görünüş sahəsinin eni və hündürlüyü |
| `.dvw(100)` / `.dvh(100)` | `100dvw` / `100dvh` | Dinamik mobil görünüş sahəsi vahidləri |
| `.em(1.2)` / `.rem(1)` | `1.2em` / `1rem` | Şrift ölçüsündən asılı ölçülər |
| `.ch(60)` / `.pt(12)` | `60ch` / `12pt` | Simvol eni və punto vahidi |

`Margin` və `Padding` kimi dörd istiqamətli sahələrdə `.symmetric(vertical: ..., horizontal: ...)` və `.only(top: ..., right: ..., bottom: ..., left: ...)` qısayolları da mövcuddur.

## 3. Rənglər (Color və Colors)

`Color` sinfi arxa plan, mətn, kənarlıq, kölgə və xətt kimi rəng qəbul edən bütün xüsusiyyətlərlə birbaşa uyğundur.

```dart
Decoration(
  color: Colors.turquoise,
  backgroundColor: Color(0x0A0A0A),
  borderColor: Color.rgba(255, 255, 255, 0.12),
)
```

### Color yaratma yolları

| İstifadə | İzah |
|---|---|
| `Color(0x0A0A0A)` | 24 bit tam ədəd hex dəyərindən rəng yaradır. |
| `Color.fromHex('#00D2D3')` | Mətn formatındakı hex kodunu (3, 4, 6 və ya 8 rəqəm) oxuyur. |
| `Color.rgb(0, 210, 211)` | Qırmızı, yaşıl və mavi kanallarla (0 ilə 255 arası) yaradır. |
| `Color.rgba(0, 210, 211, 0.5)` | Şəffaflıq (`0.0` ilə `1.0`) əlavə edərək rəng yaradır. |
| `Color.fromARGB(255, 0, 210, 211)` | Alfa kanallı klassik 0-255 tam ədəd formatından istifadə edir. |
| `Color.hsl(180, 100, 41)` | Ton, dolğunluq və parlaqlıq dəyərləri ilə yaradır. |
| `Colors.turquoise` | Standart adlandırılmış CSS rəng sabitlərindən seçir. |

> Etibarsız bir hex kodu və ya aralıqdan kənar kanal dəyəri verildikdə Tutisella! xəta atmaq əvəzinə xəbərdarlıq jurnalı yazır və təhlükəsiz olaraq `Colors.transparent` qaytarır.

## 4. Qradientlər (Gradient)

Arxa planlarda və ya mətn üzərində çoxrəngli keçidlər yaratmaq üçün `gradient` parametri istifadə olunur.

```dart
Decoration(
  gradient: Gradient.linear(
    [Colors.turquoise, Color(0x3B82F6)],
    angle: 135,
  ),
)
```

| Konstruktor | İzah |
|---|---|
| `Gradient.linear(colors, {angle = 180})` | Verilən bucaqla xətti rəng keçidi yaradır. |
| `Gradient.radial(colors)` | Mərkəzdən xaricə dairəvi rəng keçidi yaradır. |
| `Gradient.conic(colors, {angle = 0})` | Saat əqrəbi istiqamətində bucaqlı konik keçid yaradır. |

`Gradient` ən azı iki rəng tələb edir. Tək rəng verildikdə və ya siyahı boş olduqda xəbərdarlıq verir və qradienti deaktiv edir. Şəkillər (`img`) üzərinə tətbiq edildikdə filtr qatı kimi işləyir və `imageOpacity` ilə sıxlığı tənzimlənə bilər.

## 5. Kənarlıq, kölgə, bulanıqlıq və hərəkət

Kartlar, açılan pəncərələr və interaktiv düymələr üçün tez-tez istifadə olunan mürəkkəb xüsusiyyətlər də tipləndirilmişdir.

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

| Xüsusiyyət | Tez-tez istifadə olunan köməkçi | İzah |
|---|---|---|
| `border` | `Border.of(width:, style:, color:)` | Tək sətirdə qalınlıq, xətt tipi və rəng verir. |
| `boxShadow` | `BoxShadow.offset(...)` / `.combine([...])` | Təkli və ya çoxlu qutu kölgəsi təyin edir. |
| `backdropFilter` | `BackdropFilter.blur(10)` | Arxa planı bulanıqlaşdırır və ya parlaqlığı tənzimləyir. |
| `transform` | `Transform.rotate`, `.translateX`, `.translateY` | Elementi döndərir və ya sürüşdürür. |
| `transition` | `Transition.seconds(0.2)` / `.easeInOut` | Vəziyyət dəyişikliklərində yumşaq keçid təmin edir. |

## 6. Xüsusi sürüşdürmə çubuğu (ScrollBar)

Səhifənin və ya sürüşdürülə bilən bir blokun sürüşdürmə çubuğunu `scrollBar` ilə gizlədə və ya rəngini temana uyğunlaşdıra bilərsən.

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

Sürüşdürmə çubuğunu tamamilə gizlətmək üçün `ScrollBar(visible: false)` verməyin kifayətdir.

## 7. Xam CSS qaydaları (raw)

Hələ xüsusi bir konstruktorla yazmaq istəmədiyin və ya brauzerə özəl yeni bir CSS qaydası əlavə etməli olduğun hallarda `raw` xəritəsindən istifadə edə bilərsən.

```dart
Decoration(
  padding: .px(16),
  raw: {
    'aspect-ratio': '16 / 9',
    'scroll-snap-align': 'start',
  },
)
```

`raw` içinə yazdığın qaydalar yekun sətir içi stilə əlavə olunur. Lakin müntəzəm istifadə etdiyin stilləri mümkün qədər tipləndirilmiş parametrlərlə yazmaq xətaları erkən tutmağına kömək edir.

## 8. Tez-tez edilən xətalar

**Rəqəmsal ölçü dəyərini birbaşa verdim, amma qəbul edilmədi.**
`width: 100` əvəzinə `width: .px(100)` və ya `width: .percent(100)` kimi ölçü vahidini göstərən konstruktorlardan istifadə etməlisən.

**`margin` mənfi verdim, amma `padding` qəbul etmir.**
CSS standartına görə `margin` mənfi dəyər ala bildiyi halda, `padding`, `width` və `height` kimi sahələrdə ən kiçik dəyər `0` olaraq məhdudlaşdırılır. Mənfi dəyər versən, Tutisella! xəbərdarlıq verir və `0` istifadə edir.

**Qradient və ya kölgə görünmür.**
`Gradient` üçün ən azı 2 rəng verdiyindən, `BoxShadow` üçün isə bulanıqlıq (`blur`) və ya mövqe (`x`, `y`) dəyərlərinin `0`-dan fərqli mənalı bir dəyər daşıdığından əmin ol.

**`copyWith` ilə `raw` sahəsini əlavə etdim, amma köhnə qaydalar silindi.**
`copyWith` verilən yeni `raw` xəritəsini köhnəsinin yerinə qoyur. İki `Decoration` obyektinin xam qaydalarını itirmədən birləşdirmək üçün `merge()` metodundan istifadə et.

## Xülasə

| Ehtiyac | İstifadə et |
|---|---|
| Ölçü və boşluq təyin etmək | `.px()`, `.percent()`, `.vw()`, `.vh()`, `.symmetric()`, `.only()` |
| Ekrana görə piksel vermək | `.pxResponsive(isDesktop:, isTablet:, isMobile:)` |
| Rəng təyin etmək | `Color(...)`, `Color.rgba(...)`, `Colors` |
| Çoxrəngli arxa plan əlavə etmək | `Gradient.linear`, `Gradient.radial`, `Gradient.conic` |
| Kənarlıq və kölgə vermək | `Border.of(...)`, `BoxShadow.offset(...)` |
| Sürüşdürmə çubuğunu gizlətmək | `ScrollBar(visible: false)` |
| Dəstəklənməyən xam CSS yazmaq | `Decoration(raw: {...})` |
