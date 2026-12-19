# Sık Yapılan Hatalar

Geliştirme sırasında karşılaşılan pek çok hatanın sebebi, Tutisella!'nın sunucu ve istemci ayrımı ile tepkisel çalışma düzenidir. Bu sayfada en sık görülen hata mesajlarını ve çözümlerini konu başlıklarına göre bulabilirsin.

## 1. Derleme ve güvenlik hataları

### `Sayfalarınızı app.dart içerisinde tanımlamalısınız.`

Derleyici, başlangıç dosyanın (`bin/example.dart` gibi) yanında bir `app.dart` dosyası ve içinde `pages()` fonksiyonu arar. `app.dart` dosyasını giriş dosyanla aynı klasöre koy ve `List<Page> pages()` fonksiyonunu dışa aç.

### `[SECURITY] Çakışan dosya` ve `Güvenlik denetimi başarısız`

Aynı dosya hem sunucu (`main`) hem istemci (`app.dart`) tarafından içe aktarılmış demektir. Tutisella!, gizli sunucu bilgilerinin tarayıcıya sızmasını önlemek için derlemeyi durdurur.

- Dosya yalnızca sunucuda kullanılıyorsa `app.dart` veya sayfalardan içe aktarmayı kaldır.
- Dosya her iki tarafta da kullanılacak bir veri modeli veya yardımcıysa `sharedFiles` listesine ekle.

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'app/shared/models.dart',
  ],
);
```

Yollar giriş dosyasının bulunduğu dizine göre çözülür. Giriş dosyası `bin/my_app.dart` ise `bin/app/shared/models.dart` dosyası için `app/shared/models.dart` yazılır.

### İstemci tarafında `dart:io` veya `shelf` hatası

`app.dart` ve sayfalar JavaScript'e derlenir. Bu dosyalarda `dart:io`, `shelf`, `File` veya `FileUpload` kullanılamaz. Sunucu işlemlerini `handle` içine taşı ve tarayıcıdan `Client.send(...)` ile çağır.

## 2. Durum ve arayüz hataları

### Sayaç artmıyor veya değişken güncellenmiyor

Durum değişkenini `builder` fonksiyonunun içinde tanımlamışsındır. Her `setState()` çağrısında `builder` baştan çalışır ve değişken sıfırlanır. Değişkeni `builder` dışına taşı.

### Değişken değişti ama ekran değişmedi

Değişiklikten sonra `setState()` çağırmayı unutmuşsundur. Değişkeni güncellemek tek başına ekranı yenilemez.

### `State('id')` hiçbir şey yapmıyor

- Bloğa `id` parametresi vermemiş olabilirsin.
- Verdiğin `id` yanlış yazılmış olabilir veya blok o anda sayfada olmayabilir. `State('id').exists()` ile kontrol et.

### `setState()` çağırdım ama `State` ile değiştirdiğim yazı eskiye dönmüyor

`State` üzerinden yapılan değişiklikler kalıcıdır ve `builder` çıktısının önüne geçer. Bloğu ilk haline döndürmek için `State('id').reset()` çağır.

### Sayfa donuyor veya tarayıcı kilitleniyor

`builder` içinde doğrudan `setState()` çağırmışsındır. Bu durum sonsuz yeniden çizim döngüsü başlatır. `setState()` yalnızca buton tıklaması, girdi olayı veya `pageStarted` içindeki zaman uyumsuz işlemlerden sonra çağrılmalıdır.

### Form gönderilince sayfa tamamen yenileniyor

`.form` içindeki `onSubmit` işleyicisinin ilk satırına `details.preventDefault()` eklemeyi unutmuşsundur.

## 3. Sunucu, istek ve gezinme hataları

### `getPage yalnızca handle içerisinde kullanılabilir.`

`Server.getPage(...)` yalnızca `Tutisella().init(..., handle: (request) { ... })` içinden çağrılabilir.

### `İstek ve sayfa adresi uyuşmuyor.` (`400`)

`handle` içinde `Server.getPage('/baska-yol')` çağırdığında, o yol gelen isteğin adresiyle uyuşmalıdır. Farklı bir adrese yönlendirmek için tarayıcıda `Navigator.goPage('/baska-yol')` veya HTTP yönlendirmesi (`Response.found(...)`) kullan.

### `[NAVIGATOR] Navigator yalnızca tarayıcıda kullanılabilir.`

`Navigator.goPage`, `Navigator.backPage` gibi yöntemleri sunucu kodunda veya `builder` çalışırken çağırmışsındır. Bunları yalnızca tıklama olayları veya `pageStarted` içinde kullan.

### `Sayfa ve JavaScript sürümleri uyuşmuyor.`

Tarayıcıda açık kalan eski bir HTML sayfası, yeni derlenmiş `main.js` ile çakışıyor demektir. Tarayıcıda sayfayı sert yenile (`Ctrl + Shift + R`).

## 4. Oturum ve depolama hataları

### `Session.setSession` tarayıcıya yazmıyor

`Session.setSession` ve `Session.removeSession` güvenlik gereği yalnızca `POST`, `PUT`, `PATCH` ve `DELETE` isteklerinde çalışır. `GET` ile sayfa açılırken oturum yazılmaz. İstemciden `Client.send(...)` ile `POST` isteği gönderip `handle` içinde yaz.

### Tarayıcıda `Session.getSession` hep `null` dönüyor

`Session` çerezleri `HttpOnly` olarak işaretlenir; tarayıcıdaki kod bu çerezi okuyamaz. Değeri sunucuda `handle` içinde okuyup `Server.getPage(..., data: ...)` ile sayfaya gönder.

### `TutisellaDB` sunucuda boş dönüyor ve uyarı veriyor

`TutisellaDB`, tarayıcının `IndexedDB` veritabanını kullanır ve sunucuda çalışmaz. Veriyi `pageStarted` içinde okuyup `setState()` ile ekrana yansıt.

## 5. Dosya yükleme ve varlıklar

### Yüklenen dosyaya gidince `403` alıyorum

`UploadApproval()` varsayılan olarak `FileAccess.conditional` kullanır. Dosya herkese açık olacaksa `UploadApproval(access: .public)` ver; koşullu olacaksa `FileUpload` içine `onAccess` fonksiyonunu ekle.

### `pickFile()` veya `showFilePicker()` `null` döndürdü

- Kullanıcı pencereyi iptal etmiş olabilir.
- Dosya uzantısı `allowedExtensions` dışında veya `FileRules.defaultBlocked` içindedir.
- Dosya boyutu `maxFileSize` sınırını geçmiştir.
- `FileUpload` sunucuda tanımlı değildir veya `onAuthorize` / `onApprove` reddetmiştir.

### `Yükleme dizini açık dosya dizinleriyle çakışıyor.`

`FileUpload.directory` olarak `assets` veya `assets` içindeki bir klasörü vermişsindir. `.uploads` gibi ayrı bir klasör adı kullan.

### `Assets.read` veya görsel dosyası bulunamıyor

Projedeki statik dosyalar proje kökündeki `assets/` klasöründe durmalıdır. Sayfada kullanırken `Assets.get('images/logo.png')` biçiminde `assets/` ön eki olmadan veya `/assets/...` adresini doğrudan ver.

## 6. SEO, statik dışa aktarma ve yayına alma

### `/sitemap.xml` `404` dönüyor

`isDebugMode: true` açıktır veya genel `Seo` içinde geçerli `siteUrl` (`https://...`) tanımlanmamıştır.

### `robots.txt` içinde sürekli `Disallow: /` yazıyor

`isDebugMode: true` iken arama motorlarını engellemek için otomatik olarak kapatılır. Üretimde `isDebugMode: false` yap.

### `build/static` oluşmadı

`isDebugMode: false` olmalı ve dışa aktarılacak sayfalarda `exportStatic: true` tanımlanmalıdır. Dinamik yollar (`/docs/:id`) statik olarak dışa aktarılamaz.

### Sunucuya ağdan veya başka cihazdan erişilemiyor

`isDebugMode: true` olduğunda sunucu yalnızca `127.0.0.1` üzerinde dinler. Dış erişim için `isDebugMode: false` kullan.

## Özet

| Belirti | İlk bakılacak yer |
|---|---|
| Derleme durdu (`SECURITY`) | Sunucu dosyasının istemciye sızması ve `sharedFiles` |
| Arayüz güncellenmiyor | `builder` dışı değişken ve `setState()` |
| `Session` yazılmıyor | `POST` isteği ve `Client.send()` |
| Dosyada `403` | `FileAccess.public` veya `onAccess` |
| Sitemap ve yayına alma sorunu | `isDebugMode: false` ve `Seo.siteUrl` |