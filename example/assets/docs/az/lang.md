# Çoxdillilik (Lang)

Tətbiqini birdən çox dildə təqdim etmək istədikdə mətnləri səhifələrin içinə tək-tək köçürmək dəstəyi çətinləşdirir. Həmçinin hər dil üçün ayrıca səhifə yolları qurmaq, brauzer dilinə görə yönləndirmə etmək və sayt xəritəsini (`sitemap.xml`) yeniləmək lazımdır.

Tutisella!, bütün bu prosesi `assets/lang/` altındakı JSON lüğətləri, avtomatik dil ön şəkilçili marşrutlar və `Lang` sinfi ilə tək bir sistemdə birləşdirir.

## 1. Dil fayllarını hazırlamaq

Layihə kökündəki `assets/lang/` qovluğunun içinə dəstəklədiyin hər dil kodu üçün bir JSON faylı yarat.

Məsələn `assets/lang/tr.json`:

```json
{
  "nav_home": "Ana Sayfa",
  "nav_docs": "Dökümanlar",
  "welcome_user": "Hoş geldin, {name}!"
}
```

Və `assets/lang/en.json`:

```json
{
  "nav_home": "Home",
  "nav_docs": "Documentation",
  "welcome_user": "Welcome, {name}!"
}
```

Fayl adları kiçik hərfli dil kodları ilə (`tr.json`, `en.json`, `de.json`) uyğunlaşmalıdır.

## 2. `init()` daxilində dilləri aktivləşdirmək

Dilləri aktiv hala gətirmək üçün `Tutisella().init` içinə `languages` və `defaultLanguage` parametrlərini ver.

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

void main() {
  Tutisella().init(
    pages,
    systemLanguage: .trTR,
    defaultLanguage: 'tr',
    languages: ['tr', 'en', 'de'],
  );
}
```

| Parametr | Növ | Açıqlama |
|---|---|---|
| `languages` | `List<String>` | Dəstəklənən dil kodları siyahısı. Boşdursa, çoxdillilik bağlıdır. |
| `defaultLanguage` | `String?` | Standart ehtiyat dil kodu. Verilməzsə, siyahının ilk elementi seçilir. |
| `systemLanguage` | `PrintLang` | Tutisella! server və tərtibçi konsol jurnallarının dilini müəyyən edir. |

### `systemLanguage` (`PrintLang`) seçimlər

Tərtibatçı konsol çıxışları üçün bu dillər daxili olaraq dəstəklənir: `.trTR`, `.enEN`, `.deDE`, `.frFR`, `.zhCN`, `.ptPT`, `.arSA`, `.hiIN`, `.azAZ`, `.koKR`, `.jaJP`.

## 3. Mətnləri oxumaq və dil dəyişdirmək (`Lang`)

Səhifələr və sxemlər daxilində mətn oxuyarkən sabit sətir yerinə `Lang.get` istifadə et.

```dart
.h1(Lang.get('nav_home'))
.p(Lang.get('welcome_user', {'name': 'Ada'}))
```

Əgər aktiv dil faylında istənilən açar tapılmazsa, Tutisella! əvvəlcə `defaultLanguage` lüğətinə baxır, orada da yoxdursa açarın özünü qaytarır. Beləliklə, əskik tərcüməyə görə boş ekran yaranmır.

### İstifadə edilə bilən `Lang` üzvləri

| Üzv | Növ | Açıqlama |
|---|---|---|
| `Lang.current` | `String` | Hazırkı aktiv dil kodu (`"tr"`, `"en"` kimi). |
| `Lang.defaultCode` | `String` | Ehtiyat olaraq təyin edilən standart dil kodu. |
| `Lang.supported` | `List<String>` | Təyin edilmiş dəstəklənən dil kodları siyahısı. |
| `Lang.get(key, [params])` | `String` | Lüğətdən tərcüməni oxuyur və `{param}` sahələrini doldurur. |
| `Lang.set(code)` | `Future<bool>` | Brauzerdə aktiv dili dəyişdirir və müvafiq dil ünvanına keçir. |

Brauzer daxilində bir düymə və ya seçici ilə dili dəyişdirmək üçün `Lang.set` çağırmağın kifayətdir:

```dart
.button(
  text: 'English',
  onClick: (details) async {
    await Lang.set('en');
  },
)
```

`Lang.set` mövcud səhifənin yolunu qoruyaraq yalnız əvvəldəki dil ön şəkilçisini yeniləyir (məsələn, `/tr/docs` ünvanından `/en/docs` ünvanına keçir).

## 4. Ünvan yönləndirməsi, `handle` və SEO

`languages` siyahısı təyin edildikdə Tutisella! bu əməliyyatları avtomatik yerinə yetirir:

- **Avtomatik yönləndirmə:** İstifadəçi dil ön şəkilçisi olmadan `/` və ya `/docs` ünvanına gəldikdə brauzerin `Accept-Language` başlığına baxılır; uyğun gələn ilk dil (yoxdursa `defaultLanguage`) seçilərək `/tr` və ya `/en/docs` ünvanına yönləndirilir.
- **`handle` uyğunluğu:** Server tərəfində `handle` çağırılmazdan əvvəl əvvəldəki dil ön şəkilçisi ünvandan təmizlənir. Yəni `/tr/docs/theme` sorğusunda `handle` daxilindəki `request.url.pathSegments` dəyəri birbaşa `['docs', 'theme']` kimi gəlir; hər dil üçün ayrıca `if/switch` yazmağa ehtiyac yoxdur.
- **SEO və `sitemap.xml`:** HTML sənədinin `lang` atributu aktiv dilə təyin edilir və `sitemap.xml` çıxışı hər səhifə üçün bütün dillərlə avtomatik yaradılır.

## 5. Server və müştəri

`Lang.get`, `Lang.current`, `Lang.defaultCode` və `Lang.supported` həm serverdə, həm də brauzerdə eyni şəkildə işləyir. Aktiv dil lüğəti server tərəfindən səhifəyə təhlükəsiz şəkildə ötürülür.

`Lang.set` isə yalnız brauzerdə işləyir. Serverdə çağırılarsa xəbərdarlıq jurnalı yazır və `false` qaytarır.

## 6. Tez-tez edilən səhvlər

**`assets/lang/en.json` yaratdığım halda tərcümələr görünmür.**
`Tutisella().init` daxilində `languages: ['tr', 'en']` siyahısına `'en'` kodunu əlavə etdiyindən və JSON faylının etibarlı bir JSON obyekti (`{...}`) olduğundan əmin ol.

**`Lang.get('merhaba')` ekranda sadəcə `'merhaba'` yazır.**
Açar həm aktiv dil faylında, həm də standart dil faylında tapılmamış deməkdir. JSON faylındakı açar yazılışını yoxla.

**`handle` daxilində `/tr/docs` tutmağa çalışdım, amma işləmədi.**
Tutisella!, dil ön şəkilçisini `handle` əvvəlində avtomatik çıxarır. Yönləndirməni dil kodu olmadan `/docs` üzərindən yoxlamalısan.

**Parametrli mətndə `{name}` dəyişmədi.**
`Lang.get('welcome_user', {'name': 'Ada'})` daxilində verdiyin açarın JSON faylındakı fiqurlu mötərizə daxilindəki adla birebir eyni olduğundan əmin ol.

## Xülasə

| Ehtiyac | İstifadə et |
|---|---|
| Lüğət fayllarını saxlamaq | `assets/lang/<code>.json` |
| Çoxdilliliyi aktivləşdirmək | `Tutisella().init(..., languages:, defaultLanguage:)` |
| Konsol jurnal dilini seçmək | `systemLanguage: .trTR` |
| Tərcümə mətni oxumaq | `Lang.get('anahtar', {'param': deger})` |
| Aktiv dili dəyişdirmək | `await Lang.set('en')` |
| Aktiv və dəstəklənən dilləri öyrənmək | `Lang.current`, `Lang.supported` |
