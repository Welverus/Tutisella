# Tez-tez Edilən Xətalar

İnkişaf zamanı qarşılaşılan bir çox xətanın səbəbi Tutisella!-nın server və müştəri ayrımı ilə reaktiv işləmə qaydasıdır. Bu səhifədə ən çox görünən xəta mesajlarını və həllərini mövzu başlıqlarına görə tapa bilərsən.

## 1. Tərtib və təhlükəsizlik xətaları

### `Sayfalarınızı app.dart içerisinde tanımlamalısınız.`

Tərtibçi başlanğıc faylının (`bin/example.dart` kimi) yanında bir `app.dart` faylı və içində `pages()` funksiyası axtarır. `app.dart` faylını giriş faylınla eyni qovluğa qoy və `List<Page> pages()` funksiyasını xaricə aç.

### `[SECURITY] Çakışan dosya` və `Güvenlik denetimi başarısız`

Eyni fayl həm server (`main`), həm də müştəri (`app.dart`) tərəfindən idxal edilib deməkdir. Tutisella! gizli server məlumatlarının brauzerə sızmasının qarşısını almaq üçün tərtibi dayandırır.

- Fayl yalnız serverdə istifadə olunursa, `app.dart` və ya səhifələrdən idxalı sil.
- Fayl hər iki tərəfdə də istifadə olunacaq məlumat modeli və ya köməkçidirsə, `sharedFiles` siyahısına əlavə et.

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'app/shared/models.dart',
  ],
);
```

Yollar giriş faylının yerləşdiyi qovluğa görə həll olunur. Giriş faylı `bin/my_app.dart` olarsa, `bin/app/shared/models.dart` faylı üçün `app/shared/models.dart` yazılır.

### Müştəri tərəfində `dart:io` və ya `shelf` xətası

`app.dart` və səhifələr JavaScript-ə tərtib olunur. Bu fayllarda `dart:io`, `shelf`, `File` və ya `FileUpload` istifadə edilə bilməz. Server əməliyyatlarını `handle` içinə köçür və brauzerdən `Client.send(...)` ilə çağır.

## 2. Vəziyyət və interfeys xətaları

### Sayğac artmır və ya dəyişən yenilənmir

Vəziyyət dəyişənini `builder` funksiyasının içində təyin etmisən. Hər `setState()` çağırışında `builder` yenidən işləyir və dəyişən sıfırlanır. Dəyişəni `builder` xaricinə çıxar.

### Dəyişən dəyişdi, amma ekran dəyişmədi

Dəyişiklikdən sonra `setState()` çağırmağı unutmusan. Dəyişəni yeniləmək təkbaşına ekranı yeniləmir.

### `State('id')` heç nə etmir

- Bloka `id` parametri verməmiş ola bilərsən.
- Verdiyin `id` səhv yazılmış ola bilər və ya blok həmin anda səhifədə olmaya bilər. `State('id').exists()` ilə yoxla.

### `setState()` çağırdım, amma `State` ilə dəyişdirdiyim yazı əvvəlki halına qayıtmır

`State` üzərindən edilən dəyişikliklər daimidir və `builder` çıxışının önünə keçir. Bloku ilkin halına qaytarmaq üçün `State('id').reset()` çağır.

### Səhifə donur və ya brauzer kilidlənir

`builder` içində birbaşa `setState()` çağırmısan. Bu hal sonsuz yenidən çəkmə dövrəsi başladır. `setState()` yalnız düymə kliklənməsi, giriş hadisəsi və ya `pageStarted` içindəki asinxron əməliyyatlardan sonra çağırılmalıdır.

### Forma göndəriləndə səhifə tamamilə yenilənir

`.form` içindəki `onSubmit` işləyicisinin ilk sətrinə `details.preventDefault()` əlavə etməyi unutmusan.

## 3. Server, sorğu və naviqasiya xətaları

### `getPage yalnızca handle içerisinde kullanılabilir.`

`Server.getPage(...)` yalnız `Tutisella().init(..., handle: (request) { ... })` içindən çağırıla bilər.

### `İstek ve sayfa adresi uyuşmuyor.` (`400`)

`handle` içində `Server.getPage('/baska-yol')` çağırdığında, həmin yol gələn sorğunun ünvanı ilə uyğunlaşmalıdır. Başqa ünvana yönləndirmək üçün brauzerdə `Navigator.goPage('/baska-yol')` və ya HTTP yönləndirməsi (`Response.found(...)`) istifadə et.

### `[NAVIGATOR] Navigator yalnızca tarayıcıda kullanılabilir.`

`Navigator.goPage`, `Navigator.backPage` kimi metodları server kodunda və ya `builder` işləyərkən çağırmısan. Bunları yalnız klik hadisələri və ya `pageStarted` içində istifadə et.

### `Sayfa ve JavaScript sürümleri uyuşmuyor.`

Brauzerdə açıq qalan köhnə bir HTML səhifəsi yeni tərtib edilmiş `main.js` ilə toqquşur deməkdir. Brauzerdə səhifəni sərt yenilə (`Ctrl + Shift + R`).

## 4. Sessiya və saxlama xətaları

### `Session.setSession` brauzerə yazmır

`Session.setSession` və `Session.removeSession` təhlükəsizlik səbəbindən yalnız `POST`, `PUT`, `PATCH` və `DELETE` sorğularında işləyir. `GET` ilə səhifə açılarkən sessiya yazılmır. Müştəridən `Client.send(...)` ilə `POST` sorğusu göndərib `handle` içində yaz.

### Brauzerdə `Session.getSession` həmişə `null` qaytarır

`Session` kukiləri `HttpOnly` olaraq işarələnir; brauzerdəki kod bu kukini oxuya bilməz. Dəyəri serverdə `handle` içində oxuyub `Server.getPage(..., data: ...)` ilə səhifəyə göndər.

### `TutisellaDB` serverdə boş qaytarır və xəbərdarlıq verir

`TutisellaDB` brauzerin `IndexedDB` verilənlər bazasından istifadə edir və serverdə işləmir. Məlumatı `pageStarted` içində oxuyub `setState()` ilə ekrana əks etdir.

## 5. Fayl yükləmə və resurslar

### Yüklənən fayla keçdikdə `403` alıram

`UploadApproval()` standart olaraq `FileAccess.conditional` istifadə edir. Fayl hamıya açıq olacaqsa `UploadApproval(access: .public)` ver; şərtli olacaqsa `FileUpload` içinə `onAccess` funksiyasını əlavə et.

### `pickFile()` və ya `showFilePicker()` `null` qaytardı

- İstifadəçi pəncərəni ləğv etmiş ola bilər.
- Fayl uzantısı `allowedExtensions` xaricindədir və ya `FileRules.defaultBlocked` içindədir.
- Fayl ölçüsü `maxFileSize` həddini keçib.
- `FileUpload` serverdə təyin edilməyib və ya `onAuthorize` / `onApprove` rədd edib.

### `Yükleme dizini açık dosya dizinleriyle çakışıyor.`

`FileUpload.directory` olaraq `assets` və ya `assets` içindəki bir qovluğu vermisən. `.uploads` kimi ayrı bir qovluq adı istifadə et.

### `Assets.read` və ya şəkil faylı tapılmır

Layihədəki statik fayllar layihə kökündəki `assets/` qovluğunda yerləşməlidir. Səhifədə istifadə edərkən `Assets.get('images/logo.png')` şəklində `assets/` ön şəkilçisi olmadan və ya `/assets/...` ünvanını birbaşa ver.

## 6. SEO, statik ixrac və yayımlama

### `/sitemap.xml` `404` qaytarır

`isDebugMode: true` aktivdir və ya ümumi `Seo` içində etibarlı `siteUrl` (`https://...`) təyin edilməyib.

### `robots.txt` içində daim `Disallow: /` yazır

`isDebugMode: true` olduqda axtarış sistemlərini əngəlləmək üçün avtomatik olaraq bağlanır. İstehsal mühitində `isDebugMode: false` et.

### `build/static` yaranmadı

`isDebugMode: false` olmalı və ixrac ediləcək səhifələrdə `exportStatic: true` təyin edilməlidir. Dinamik yollar (`/docs/:id`) statik olaraq ixrac edilə bilməz.

### Serverə şəbəkədən və ya başqa cihazdan daxil olmaq olmur

`isDebugMode: true` olduqda server yalnız `127.0.0.1` üzərində dinləyir. Xarici giriş üçün `isDebugMode: false` istifadə et.

## Xülasə

| Əlamət | İlk baxılacaq yer |
|---|---|
| Tərtib dayandı (`SECURITY`) | Server faylının müştəriyə sızması və `sharedFiles` |
| İnterfeys yenilənmir | `builder` xaricində dəyişən və `setState()` |
| `Session` yazılmır | `POST` sorğusu və `Client.send()` |
| Faylda `403` | `FileAccess.public` və ya `onAccess` |
| Sitemap və yayımlama problemi | `isDebugMode: false` və `Seo.siteUrl` |
