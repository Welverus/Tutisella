# Güvenlik ve İzolasyon

Hem sunucu hem de istemci kodunu aynı proje içinde Dart ile yazmanın en büyük riski, sunucuya ait gizli anahtarların, veritabanı sürücülerinin veya yönetici mantığının istemci JavaScript dosyasına karışmasıdır.

Tutisella!, bu sızıntıyı şansa bırakmaz. Uygulama başlamadan önce tüm bağımlılık ağacını statik olarak analiz eder ve tehlikeli bir kesişim gördüğünde derlemeyi iptal eder.

## 1. Bağımlılık denetimi nasıl çalışır?

`Tutisella().init(...)` çalıştırıldığında derleyici iki ayrı bağımlılık ağacı çıkarır:

1. **Sunucu ağacı:** Ana giriş dosyasından (`main`) başlayıp `app.dart` dışındaki tüm sunucu içe aktarmalarını tarar.
2. **İstemci ağacı:** Tarayıcı için derlenecek `app.dart` dosyasından ve onun tüm içe aktarmalarından ulaşılabilen dosyaları tarar.

Bu iki ağaç arasında bir dosya kesişirse veya istemci tarafında yasak bir Dart kütüphanesi kullanılırsa konsolda `[SECURITY]` hatası görülür ve sunucu başlatılmaz.

### İstemcide yasaklanan başlıca kütüphaneler

Tarayıcı ortamında çalışamayacak veya güvenlik sınırı aşacak SDK kütüphaneleri engellenir:

- `dart:io` (dosya sistemi, soketler, ortam değişkenleri)
- `dart:isolate` ve `dart:ffi`
- `shelf`, `shelf_static` ve yalnızca sunucu için yazılmış veritabanı sürücüleri

```text
SERVER: bin/my_app.dart -> bin/server/db.dart
CLIENT: bin/app.dart -> bin/server/db.dart
[SECURITY] Çakışan dosya: .../bin/server/db.dart
[SECURITY] Güvenlik denetimi başarısız. Derleme iptal edildi.
```

## 2. Çakışan dosyalar ve `sharedFiles`

Bazı durumlarda hem sunucunun hem de istemcinin aynı saf veri dosyasını (örneğin desteklenen dil kodları listesi veya sabit bir `enum` dosyası) kullanması gerekebilir.

Böyle bir dosya iki tarafta da içe aktarılırsa güvenlik denetimi varsayılan olarak bunu reddeder. Dosyanın gerçekten güvenli bir ortak kaynak olduğunu bildirmek için `sharedFiles` parametresini kullanabilirsin.

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'constants/langs.dart',
  ],
);
```

`sharedFiles` içine yazılan dosya yolu giriş dosyasına göre çözümlenir.

> `sharedFiles` listesine yalnızca saf sabitler, modeller veya yardımcı sınıflar ekle. İçinde `dart:io` geçen veya gizli bilgi barındıran hiçbir dosyayı bu listeye koyma.

Ayrıca derleme sırasında analiz edilen dosyaların diskte değiştirilmediği `verifyUnchanged` adımıyla tekrar doğrulanır; derleme anında dosya yolu veya içeriği değişirse işlem iptal edilir.

## 3. Dosya sistemi ve yol güvenliği

### `Assets.readFile` koruması

`Assets.readFile` ve `Assets.readJson` yalnızca proje kökündeki `assets/` klasörü içindeki dosyaları okuyabilir.

- `..`, `.`, `\` veya `:` karakterleri içeren yollar anında reddedilir.
- Sunucuda sembolik bağlantılar çözümlendikten sonra gerçek dosya yolunun `assets/` dizini içinde kalıp kalmadığı tekrar doğrulanır.

### `FileUpload` koruması

Kullanıcıdan dosya kabul ederken tehlikeli çalıştırılabilir dosyalar varsayılan olarak engellenir (`apk`, `exe`, `sh`, `bat`, `dll`, `jar` ve benzeri uzantılar).

Buna ek olarak yükleme klasörünün `assets/`, `bin/` veya `build/` gibi açık ya da hassas dizinlerle çakışmasına izin verilmez; çakışma varsa sunucu başlamaz.

## 4. Ağ, oturum ve enjeksiyon korumaları

Tutisella!, yaygın web saldırılarına karşı varsayılan önlemlerle gelir:

| Katman | Uygulanan koruma |
|---|---|
| `Session` | `HttpOnly`, `SameSite=Lax`, üretimde `Secure` ve `__Host-tutisella-` ön eki. |
| `Client.send` ve `Server.read` | `same-origin` zorunluluğu, `X-Tutisella-Request: 1` doğrulaması, boyut ve süre sınırları. |
| HTML ve `Import` | Özel HTML kaçışları (`HtmlEscape`) ve CSS metin güvenli kodlama. |
| Günlük hızı sınırı | `/_tutisella/log` uç noktası tarayıcı başına saniyedeki günlük sayısını sınırlar. |

## 5. Sık yapılan hatalar

**`[SECURITY] İstemcide yasak kütüphane: dart:io` hatası alıyorum.**
`app.dart` veya onun içe aktardığı bir sayfa/şema dosyası doğrudan ya da dolaylı olarak `dart:io` kullanıyordur. Konsolda yazdırılan içe aktarma zincirini takip ederek sunucu kodunu `server/` klasörüne taşı.

**`[SECURITY] Çakışan dosya` hatası aldım ama dosyanın içinde sunucu kodu yok.**
İki tarafın da kullandığı bir sabit dosyan varsa `Tutisella().init(..., sharedFiles: ['dosya_yolu.dart'])` listesine ekle.

**Gizli API anahtarımı `app.dart` içinde `if (!Page.info.isBrowser)` içine yazsam gizlenir mi?**
Hayır. `app.dart` içindeki kodların tamamı `main.js` içine derlenir ve tarayıcıyı açan herkes tarafından okunabilir. Gizli anahtarları yalnızca `my_app.dart` ve `server/` klasörü içinde tut.

**Yükleme klasörü olarak `assets/uploads` verdim ama sunucu açılmadı.**
`assets/` dışarıya doğrudan açık bir statik klasördür. Yüklenen kullanıcı dosyalarını korumak için proje kökünde `uploads` gibi ayrı bir klasör belirle.

## Özet

| İhtiyaç | Çözüm |
|---|---|
| Sunucu ve istemci kodunu ayırmak | Sunucu kodunu `server/`, arayüzü `app/` içinde tutmak |
| Güvenli ortak sabit paylaşmak | `Tutisella().init(..., sharedFiles: ['...'])` |
| Gizli anahtarları korumak | Yalnızca `handle` veya sunucu servislerinde kullanmak |
| Yükleme güvenliği sağlamak | `FileUpload` ile ayrı yükleme dizini ve uzantı kuralları vermek |
| JSON uçlarını korumak | `Client.send` ve `Server.read` kullanmak |
