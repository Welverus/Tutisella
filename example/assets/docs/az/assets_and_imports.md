# Resurslar və İdxal

Bir saytda yalnız Dart kodu olmur; şəkillər, JSON sənədləri, Markdown faylları, şriftlər və xarici CSS/JS faylları da tətbiqin hissəsidir.

Tutisella!, layihə fayllarını oxumaq və yayımlamaq üçün `Assets`, xarici və ya yerli resursları səhifənin `head` bölməsinə əlavə etmək üçün isə `Import` sinfini təqdim edir.

## 1. Statik faylları yayımlamaq (Assets.get)

Layihə kökündəki `assets/` qovluğu server işə düşdükdə avtomatik olaraq `/assets/...` ünvanı üzərindən xaricə açılır.

```dart
Block.image(
  '/assets/images/logo.png',
  alt: 'Logo',
)
```

Fayl adında boşluq və ya xüsusi simvol varsa, ünvanın təhlükəsiz şəkildə kodlanması üçün `Assets.get` köməkçisindən istifadə edə bilərsən.

```dart
final url = Assets.get('images/kapak görseli.png');
```

Bu çağırış `/assets/images/kapak%20g%C3%B6rseli.png` ünvanını yaradır.

## 2. Fayl və JSON oxumaq (`readFile` və `readJson`)

`Assets`, `assets/` qovluğundakı mətn və JSON fayllarını oxumaq üçün iki asinxron metod təqdim edir.

```dart
final markdown = await Assets.readFile('docs/quick_started.md');
final items = await Assets.readJson('docs.json') as List;
```

| Metod | Qaytarır | Açıqlama |
|---|---|---|
| `Assets.get(path)` | `String` | Verilən fayl yolu üçün təhlükəsiz `/assets/...` ünvanı yaradır. |
| `Assets.readFile(path)` | `Future<String>` | Faylı mətn kimi oxuyur. |
| `Assets.readJson(path)` | `Future<dynamic>` | Faylı oxuyub `jsonDecode` ilə təhlil edir. |

> Təhlükəsizlik səbəbindən `..`, `.`, `\` və ya `:` ehtiva edən yollara icazə verilmir; etibarsız yol verildikdə `ArgumentError` atılır.

### Server və müştəridə `Assets` fərqi

`Assets.readFile` və `Assets.readJson` hər iki mühitdə işləyir, lakin arxa planda fərqli üsullardan istifadə edir:

- **Serverdə:** Birbaşa `assets/` qovluğundan fayl sistemini oxuyaraq cavab verir. Səhifə çəkilməzdən əvvəl `handle` daxilində məlumatı oxuyub `Server.getPage(..., data: ...)` ilə ötürmək həm daha sürətlidir, həm də axtarış sistemləri üçün ilk HTML-də hazır məzmun təqdim edir.
- **Müştəridə (brauzerdə):** `/assets/...` ünvanına `GET` sorğusu (`fetch`) göndərərək faylı endirir.

Müştəri tərəfində səhifə hər çəkildikdə təkrar `fetch` etməmək üçün oxuma əməliyyatını `initState` daxilində aparıb `setState()` çağırmalı və ya məlumatı birbaşa serverdəki `handle` üzərindən `data` ilə göndərməlisən.

## 3. Daxili paket resursları (`getTutisellaAsset`)

Tutisella! paketinin öz daxilində gələn loqo və ya daxili resurslara serverdən çatmaq üçün `getTutisellaAsset` istifadə olunur.

```dart
final path = await getTutisellaAsset('images/logo/tutisella-logo-4096x4096.svg');
```

Brauzer tərəfində bu daxili fayllar `/_tutisella/assets/...` ön şəkilçisi ilə təqdim olunur. Məsələn, standart loqo ünvanına `/_tutisella/assets/images/logo/tutisella-logo-4096x4096.svg` üzərindən çatmaq mümkündür.

## 4. Səhifəyə resurs əlavə etmək (`Import`)

Bir səhifəyə xüsusi Google Font, yerli şrift, xarici CSS, JavaScript və ya nişan əlavə etmək üçün `Page` daxilindəki `imports` siyahısından istifadə edə bilərsən.

```dart
Page(
  path: '/',
  imports: [
    Import.googleFont('Ubuntu Mono', weights: [400, 700]),
    Import.localFont('OzelFont', 'fonts/ozel.woff2', weight: 600),
    Import.css('/assets/styles/custom.css'),
    Import.js('/assets/scripts/analytics.js'),
    Import.favicon('/assets/favicon.ico'),
  ],
  builder: (_) => [
    .h1('Xüsusi Resurslar'),
  ],
)
```

| Qurucu | Açıqlama |
|---|---|
| `Import.googleFont(name, {weights})` | Google Fonts üzərindən `display=swap` ilə şrift yükləyir. |
| `Import.localFont(name, path, {weight, italic})` | `assets/` daxilindəki yerli şrift faylı üçün `@font-face` yaradır. |
| `Import.css(url)` | Səhifəyə xarici və ya yerli CSS stil faylı bağlayır. |
| `Import.js(url, {defer = true})` | JavaScript faylı bağlayır. Standart olaraq `defer` əlavə edir. |
| `Import.favicon(url)` | Səhifəyə xüsusi tab nişanı əlavə edir. |

`Import.localFont` ikinci parametr kimi `assets/` qovluğuna nəzərən fayl yolu alır (`fonts/ozel.woff2` kimi) və ünvanı `Assets.get` ilə avtomatik yaradır.

## 5. Tez-tez edilən səhvlər

**`Assets.readFile('/assets/docs/a.md')` yazdım, amma tapılmadı.**
`Assets.readFile` və `Assets.readJson` zatən `assets/` qovluğunun içindən başlayır. Əvvəlinə `/assets/` əlavə etmədən `'docs/a.md'` və ya `'docs.json'` şəklində yazmalısan.

**`Assets.readJson` çağırışı brauzerdə hər klikləmədə təkrar işləyir.**
Oxumanı birbaşa `builder` gövdəsinə yazsan, hər `setState()` zamanı yenidən şəbəkə sorğusu göndərilir. Oxumanı `handle` daxilində serverdə aparıb `data` ilə ver və ya `initState` daxilində bir dəfə yüklə.

**`Import.localFont` əlavə etdim, amma şrift görünmür.**
`Import.localFont` faylı yalnız səhifəyə tanıdır. Yazının bu şriftdən istifadə etməsi üçün `TutisellaTheme` və ya `Decoration` daxilində `fontFamily: .named('OzelFont')` tərifini də əlavə etməlisən.

**`assets/` qovluğuna yeni şəkil qoydum, amma server 404 qaytarır.**
Server işə düşdükdə `assets/` qovluğunun mövcud olması tələb olunur. Yeni əlavə etdiyin qovluqların tanındığından əmin ol və yolu `assets/` sonrasında böyük-kiçik hərfə həssas olaraq düzgün yaz.

## Xülasə

| Ehtiyac | İstifadə et |
|---|---|
| Şəkil və ya media ünvanı yaratmaq | `Assets.get('images/a.png')` |
| Mətn və ya Markdown faylı oxumaq | `await Assets.readFile('docs/giris.md')` |
| JSON məlumatı oxumaq | `await Assets.readJson('data.json')` |
| Paket daxili resurs yolu tapmaq | `await getTutisellaAsset('...')` |
| Google Fonts yükləmək | `Import.googleFont('...')` |
| Yerli şrift yükləmək | `Import.localFont('Ad', 'fonts/a.woff2')` |
| Xüsusi CSS və ya JS əlavə etmək | `Import.css(...)` / `Import.js(...)` |
