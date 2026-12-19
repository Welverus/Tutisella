# Tema

Bir veb tətbiqində hər başlığa, hər düyməyə və hər karta tək-tək eyni rəngləri və şrifti yazmaq həm yorucudur, həm də baxımı çətinləşdirir. Rəng dəyişmək istədikdə onlarla faylı yeniləməli olursan.

Tutisella! bu problemi `TutisellaTheme` sinfi ilə həll edir. Səhifənin arxa planını, əsas rəngini, şriftlərini, tünd və ya açıq rejimini və bütün əsas blokların ortaq görünüşünü tək bir yerdən idarə edə bilərsən.

## 1. Tema yaratmaq və səhifəyə vermək

Ən sadə forması ilə bir tema təyin edib səhifəyə `theme` parametri ilə verə bilərsən.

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

Daha sonra bu temanı istədiyin səhifələrdə istifadə edə bilərsən.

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

Temanı ortaq bir faylda və ya `app.dart` daxilində təyin edib bütün səhifələrinə verə bilərsən. Beləliklə, tək bir rəng dəyişikliyi bütün tətbiqinə əks olunur.

## 2. Rəng parametrləri

`TutisellaTheme`, tətbiqin rəng düzənini təşkil edən səkkiz əsas rəng parametri təqdim edir.

| Parametr | Növ | İzah |
|---|---|---|
| `background` | `Color?` | Səhifə arxa plan rəngi. |
| `primary` | `Color?` | Əsas vurğu rəngi. Düymə və bağlantılarda istifadə olunur. |
| `onPrimary` | `Color?` | Əsas vurğu rəngi üzərindəki mətn rəngi. |
| `surface` | `Color?` | Kart, pəncərə və bildirişlərin arxa plan rəngi. |
| `secondSurface` | `Color?` | İkinci dərəcəli sahələr, kod blokları və vurğulu sətirlərin arxa planı. |
| `textColor` | `Color?` | Əsas mətn rəngi. |
| `secondaryTextColor` | `Color?` | Köməkçi mətn və yer tutucu rəngi. |
| `borderColor` | `Color?` | Kənarlıq və ayırıcı xətt rəngi. |

Bu dəyərlər səhifəyə CSS dəyişəni kimi əlavə olunur. Heç bir dəyər verməsən, Tutisella! həm açıq, həm də tünd rejimə uyğunlaşan standart dəyərlərdən istifadə edir.

| Parametr | Yaratdığı CSS dəyişəni |
|---|---|
| `background` | `--tutisella-background` |
| `primary` | `--tutisella-primary` |
| `onPrimary` | `--tutisella-on-primary` |
| `surface` | `--tutisella-surface` |
| `secondSurface` | `--tutisella-second-surface` |
| `textColor` | `--tutisella-text` |
| `secondaryTextColor` | `--tutisella-secondary-text` |
| `borderColor` | `--tutisella-border` |

İstəsən, xüsusi bir `Decoration` daxilində bu dəyişənləri birbaşa da istifadə edə bilərsən.

## 3. Tünd və açıq rejim

Tutisella!-da açıq və tünd düzəni idarə edən iki ayar var: `TutisellaTheme` daxilindəki `colorScheme` və `Page` daxilindəki `isDarkTheme`.

### ColorScheme

`colorScheme`, brauzerə və standart rənglərə səhifənin hansı rəng düzənində işləyəcəyini bildirir.

| Dəyər | İzah |
|---|---|
| `.dark` | Tünd düzəni məcbur edir. Standart olaraq aktivdir. |
| `.light` | Açıq düzəni məcbur edir. |
| `.lightDark` | İstifadəçinin əməliyyat sistemi seçiminə görə dəyişir. |
| `.normal` | Brauzerin standart davranışından istifadə edir. |
| `.onlyLight` | Yalnız açıq düzəni tətbiq edir. |
| `.onlyDark` | Yalnız tünd düzəni tətbiq edir. |

### isDarkTheme

`Page` sinfindəki `isDarkTheme` parametri standart olaraq `true` dəyərindədir. Səhifə tünd kimi işarələndikdə HTML sənədinin `head` bölməsinə brauzer və tünd rejim əlavələri üçün müvafiq üst məlumatlar əlavə olunur.

Açıq bir tema qurursansa, həm `colorScheme`, həm də `isDarkTheme` ayarını birlikdə yeniləməlisən.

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

İstifadəçinin sistem seçiminə uyğunlaşmaq üçün `colorScheme: .lightDark` verə bilər, rəng vermədən Tutisella!-nın hazır açıq/tünd rəng keçidlərindən yararlana bilərsən.

## 4. Şriftlər

Tutisella!, standart olaraq `Geist Sans`, `Geist Mono` və `Poppins` şriftlərini öz daxilindən təqdim edir. Bunlar üçün xarici ünvan tələb olunmur.

Səhifənin ümumi şriftini dəyişmək üçün `fontFamily` parametrindən istifadə edə bilərsən.

```dart
final theme = TutisellaTheme(
  fontFamily: .sansSerif,
);
```

Xüsusi bir şrift adı vermək istəsən `FontFamily.named` istifadə edə bilərsən. Birdən çox şrifti ehtiyatla təyin etmək üçün `FontFamily.fallbacks` mövcuddur.

```dart
final theme = TutisellaTheme(
  fontFamily: .fallbacks([
    .named('Ubuntu Mono'),
    .monospace,
  ]),
);
```

Sistemdə quraşdırılmamış bir şriftdən istifadə edəcəksənsə, səhifəyə `imports` ilə yükləməyi unutma.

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

Yerli bir şrift faylını yükləmək üçün `Import.localFont('FontAdı', 'fonts/font.woff2')` istifadə edə bilərsən.

### Hazır FontFamily dəyərləri

| Dəyər | Qarşılığı |
|---|---|
| `FontFamily.systemUi` | Əməliyyat sistemi şrifti |
| `FontFamily.sansSerif` | Ümumi düz şrift |
| `FontFamily.serif` | Çıxıntılı şrift |
| `FontFamily.monospace` | Sabit enli şrift |
| `FontFamily.uiSansSerif` | İnterfeys düz şrifti |
| `FontFamily.uiSerif` | İnterfeys çıxıntılı şrifti |
| `FontFamily.uiMonospace` | İnterfeys sabit enli şrifti |
| `FontFamily.uiRounded` | Yuvarlaqlaşdırılmış interfeys şrifti |

## 5. Blokları toplu formatlaşdırmaq

Rənglərdən əlavə, bütün başlıqların, bütün düymələrin və ya bütün daxiletmə sahələrinin görünüşünü `TutisellaTheme` üzərindən tək-tək fərdiləşdirə bilərsən.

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

Burada verdiyin üslublar aşağı prioritetli seçicilərlə tətbiq olunur. Yəni hər hansı bir bloka öz `decoration` parametrini verdikdə, blokun öz üslubu həmişə tema üslubunu əvəz edir.

### Fərdiləşdirilə bilən sahələr

| Kateqoriya | Parametrlər |
|---|---|
| Ümumi | `body`, `text` |
| Mətnlər | `h1`, `h2`, `h3`, `h4`, `h5`, `h6`, `paragraph` |
| Media | `image`, `video`, `audio` |
| Forma və Qarşılıqlı Əlaqə | `button`, `input`, `checkbox`, `radio`, `range`, `select`, `textarea`, `form`, `label` |
| Cədvəl | `table`, `tableHeader`, `tableRow`, `tableCell` |
| Naviqasiya və Siyahı | `link`, `navigation`, `list`, `listItem` |
| Pəncərələr və Kart | `dialog`, `modal`, `toast`, `popup`, `card` |

### Xüsusi CSS qaydaları (cssRules)

Hazır sahələrin kifayət etmədiyi yerdə sinif adları və ya seçicilər üçün `cssRules` xəritəsindən istifadə edə bilərsən.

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

### Standart üslubları söndürmək (useDefaults)

Tutisella!, başlanğıcda `button`, `input`, `h1`, `p` və pəncərə sinifləri üçün müasir bir əsas üslub paketi və standart şriftlər yükləyir. Sıfırdan tamamilə öz CSS strukturunu qurmaq istəsən, `useDefaults: false` verə bilərsən.

```dart
final rawTheme = TutisellaTheme(
  useDefaults: false,
);
```

`useDefaults: false` olduqda standart şriftlər və hazır komponent üslubları səhifəyə əlavə olunmur. Yalnız sənin təyin etdiyin rəng dəyişənləri, komponent üslubları və `cssRules` yaradılır.

## 6. Seçici temaları və mətnləri

Tarix, saat, rəng və ya dəyər seçicilərindən istifadə edirsənsə, onların görünüşünü və dil ayarlarını da temaya bağlaya bilərsən.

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

| Parametr | Növ | İzah |
|---|---|---|
| `pickerTheme` | `PickerTheme` | Seçicilərin rəng, şrift və künc radiuslarını müəyyən edir. |
| `pickerTexts` | `PickerTexts` | Ləğv et, təsdiqlə, ay və gün adları kimi mətnləri fərdiləşdirir. |
| `pickerSettings` | `PickerSettings` | Dil, 24 saat formatı, həftənin ilk günü və tarix sırasını tənzimləyir. |

## 7. Tez-tez edilən səhvlər

**Açıq tema qurdum, amma forma sahələri və ya sürüşdürmə zolağı tünd qaldı.**
`Page` daxilindəki `isDarkTheme: false` və `TutisellaTheme` daxilindəki `colorScheme: .light` ayarlarının hər ikisini birdən verdiyindən əmin ol.

**Xüsusi şrift yüklənmir.**
`FontFamily.named` yalnız brauzerə hansı şrifti axtaracağını deyir. Şrift daxili deyilsə, səhifəyə `Import.googleFont(...)` və ya `Import.localFont(...)` ilə əlavə etməyi unutma.

**Tema düymə rəngini dəyişdim, amma düyməm dəyişmədi.**
Düymənin öz `decoration` parametrində `backgroundColor` təyin etmisənsə, həmin rəng temadakı üslubu əvəz edir. Ümumi üslubun keçərli olması üçün blok üzərindəki xüsusi arxa planı sil.

**Hər səhifədə temanı təkrar-təkrar yazmalı oluram.**
Tək bir `TutisellaTheme` obyekti və ya getter təyin edib bütün səhifələrinin `theme` parametrinə eyni obyekti ver.

## Xülasə

| Ehtiyac | İstifadə et |
|---|---|
| Tətbiq rənglərini müəyyən etmək | `background`, `primary`, `surface`, `textColor` |
| Tünd və ya açıq rejim seçmək | `colorScheme` və `Page.isDarkTheme` |
| Şrifti dəyişmək | `fontFamily` və lazım gələrsə `Page.imports` |
| Bütün başlıq və ya düymələri formatlaşdırmaq | `h1`, `button`, `input` kimi `Decoration` sahələri |
| Xüsusi seçici qaydaları yazmaq | `cssRules` |
| Daxili üslubları deaktiv etmək | `useDefaults: false` |
| Seçiciləri temaya uyğunlaşdırmaq | `pickerTheme`, `pickerTexts`, `pickerSettings` |