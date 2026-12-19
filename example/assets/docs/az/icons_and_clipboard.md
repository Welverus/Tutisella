# İkonlar və Bufer

İnterfeysdə hər ikon üçün xarici fayl və ya şrift paketi əlavə etməyinə ehtiyac yoxdur. Tutisella!, öz daxilində 1500-dən çox hazır vektorial ikon və brauzer buferinə daxil olmaq üçün sadə bir `Clipboard` sinfi təqdim edir.

| Alət | Nə işə yarayır? |
|---|---|
| `Icons` və `.icon()` | Hazır vektorial ikonları (`svg`) göstərir. |
| `Clipboard` | Buferə mətn kopyalayır, buferdən mətn oxuyur və buferi təmizləyir. |

## 1. İkonlar (Icons)

Bir ikonu göstərmək üçün `Block.icon(...)` və ya qısaca `.icon(...)` istifadə olunur.

```dart
.icon(
  Icons.user,
  size: 28,
  color: Colors.turquoise,
)
```

| Parametr | Standart | Təsvir |
|---|---|---|
| `icon` | məcburi | `Icons` sinfindən seçilən `IconData` ikonu. |
| `id` | `null` | Blokun identifikatoru. |
| `weight` | `.regular` | İkon qalınlığı və stili (`IconWeight`). |
| `size` | `24` | Genişlik və hündürlük (piksel). |
| `color` | `null` | İkon rəngi. Boşdursa üst blokun mətn rəngini alır. |
| `label` | `null` | Ekran oxuyucular üçün əlçatanlıq təsviri. |
| `decoration` | `null` | Əlavə CSS xüsusiyyətləri. |
| `attributes` | `null` | HTML atributları və hadisələr. |
| `onClick` | `null` | Klikləmə hadisəsi. |

> `color` təyin etməsən, ikon `currentColor` istifadə edir. Yəni bir düymənin və ya mətnin içinə qoyduqda olduğu yerin rəngini öz-özünə alır.

### İkon qalınlıqları (IconWeight)

Hər ikon altı fərqli qalınlıq və görünüşdə gəlir.

| Dəyər | Təsvir |
|---|---|
| `IconWeight.regular` | Standart xətt qalınlığı (standart). |
| `IconWeight.thin` | İncə xətli. |
| `IconWeight.light` | Yüngül xətli. |
| `IconWeight.bold` | Qalın xətli. |
| `IconWeight.fill` | İçi dolu. |
| `IconWeight.duotone` | İki tonlu (yarı şəffaf dolgulu). |

```dart
.row(
  gap: .px(12),
  contents: [
    .icon(Icons.heart, weight: .thin),
    .icon(Icons.heart, weight: .regular),
    .icon(Icons.heart, weight: .bold),
    .icon(Icons.heart, weight: .fill, color: Color(0xEF4444)),
    .icon(Icons.heart, weight: .duotone, color: Colors.turquoise),
  ],
)
```

### Düymə daxilində ikon istifadə etmək

`.button(...)` daxilinə `contents` ilə ikon və mətn yerləşdirə bilərsən.

```dart
.button(
  contents: [
    .icon(Icons.trash, size: 18),
    .span('Sil'),
  ],
  onClick: (details) {
    print('Silindi.');
  },
)
```

### Əlçatanlıq

İkon yalnız vizual bəzək məqsədlidirsə, `label` boş buraxıla bilər (ekran oxuyuculardan gizlənir). İkon təkbaşına bir məna daşıyırsa (məsələn, yalnız ikondan ibarət bir düymə), `label` verməyin lazımdır.

```dart
.icon(
  Icons.magnifyingGlass,
  size: 20,
  label: 'Ara',
)
```

## 2. Bufer (Clipboard)

`Clipboard` sinfi, istifadəçinin sistem buferinə mətn yazmağına, buferdəki mətni oxumağına və buferi təmizləməyinə imkan verir.

| Metod | Qaytarış | Təsvir |
|---|---|---|
| `Clipboard.copy(text)` | `Future<bool>` | Verilən mətni buferə kopyalayır. Uğurludursa `true` qaytarır. |
| `Clipboard.paste()` | `Future<String?>` | Buferdəki mətni oxuyur. Uğursuzdursa `null` qaytarır. |
| `Clipboard.clear()` | `Future<bool>` | Buferi boş mətnlə təmizləyir. |

### Buferə kopyalama

```dart
bool copied = false;

Page(
  path: '/',
  builder: (data) => [
    .button(
      contents: [
        .icon(copied ? Icons.check : Icons.copy, size: 18),
        .span(copied ? 'Kopyalandı' : 'Bağlantıyı Kopyala'),
      ],
      onClick: (details) async {
        final ok = await Clipboard.copy('https://welverus.com');
        if (ok) {
          copied = true;
          setState();
          showSuccessToast('Panoya kopyalandı.');
        } else {
          showErrorToast('Kopyalama izni verilmedi.');
        }
      },
    ),
  ],
)
```

### Buferdən oxuma və təmizləmə

```dart
.row(
  gap: .px(8),
  contents: [
    .button(
      contents: [
        .icon(Icons.clipboard, size: 18),
        .span('Yapıştır'),
      ],
      onClick: (details) async {
        final text = await Clipboard.paste();
        if (text != null) {
          State('code-input').setValue(text);
        }
      },
    ),
    .button(
      text: 'Panoyu Temizle',
      onClick: (details) async {
        await Clipboard.clear();
        showInfoToast('Pano temizlendi.');
      },
    ),
  ],
)
```

### Brauzer icazələri və təhlükəsizlik qaydaları

Brauzerlər buferi qorumaq üçün iki qayda tətbiq edir:

- Buferə giriş yalnız təhlükəsiz bağlantılarda (`https://` və ya yerli inkişaf üçün `http://localhost`) işləyir.
- `Clipboard.paste()` çağırıldıqda brauzer istifadəçidən buferi oxuma icazəsi istəyir. İstifadəçi rədd edərsə `null` qaytarır.
- Bufer əməliyyatlarını səhifə açılışında deyil, istifadəçinin kliklədiyi bir düymə kimi birbaşa qarşılıqlı əlaqə daxilində çağır.

## 3. Server və müştəri

- **İkonlar** serverdə birbaşa SVG HTML kodu olaraq yaradılır və hər iki tərəfdə də işləyir.
- **Bufer (`Clipboard`)** yalnız brauzerdə işləyir. Serverdə çağırılarsa xəbərdarlıq jurnalı yazılır; `copy` və `clear` üçün `false`, `paste` üçün `null` qaytarır.

## 4. Tez-tez edilən səhvlər

**`Clipboard.copy` və ya `paste` həmişə `false` / `null` qaytarır.**
Sayt `http://` üzərindən yerli olmayan bir domen adında açılmış ola bilər və ya istifadəçi bufer icazəsini rədd etmiş ola bilər. Yerlidə `http://localhost:8884`, yayımda `https://` istifadə et və çağırışı birbaşa klikləmə hadisəsinin daxilində et.

**İkon rəngi düymə və ya yazı ilə uyğunlaşmır.**
`color` parametrini əl ilə vermisənsə, üst blokun rəngini əzir. Üst blokun rənginə uyğunlaşması üçün `color` parametrini boş burax.

**`Icons` daxilində axtardığım ikonu tapa bilmirəm.**
Tutisella! Phosphor ikon dəstindən istifadə edir. İkon adları kiçik hərflə başlayan dəvə hörgücü (`magnifyingGlass`, `house`, `arrowRight`) formatındadır.

## Xülasə

| Ehtiyac | İstifadə et |
|---|---|
| Ekrana ikon qoymaq | `.icon(Icons.user, size: 24)` |
| İkon stilini seçmək | `weight: .bold`, `.fill`, `.duotone` |
| Mətni buferə kopyalamaq | `await Clipboard.copy('metin')` |
| Buferdən mətn oxumaq | `await Clipboard.paste()` |
| Buferi boşaltmaq | `await Clipboard.clear()` |
