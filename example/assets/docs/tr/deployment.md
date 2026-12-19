# Yayına Alma

Geliştirme sırasında sayfalarını hızlıca test etmek istersin; yayına alırken ise hız, güvenlik, sıkıştırma, yoğunluk koruması ve taşınabilirlik öne çıkar.

Tutisella!, `Tutisella().init()` parametreleriyle geliştirme ve üretim modlarını birbirinden ayırır; derlemeyi, statik dışa aktarmayı, sıkıştırmayı, istek kuyruğunu ve Docker dosyalarını kendisi hazırlar.

## 1. Geliştirme ve üretim modu (isDebugMode)

`isDebugMode` varsayılan olarak `false` değerindedir. İki mod arasındaki temel farklar şunlardır:

| Özellik | `isDebugMode: true` | `isDebugMode: false` |
|---|---|---|
| Dinlediği adres | `127.0.0.1:8884` | `0.0.0.0:8884` |
| İstemci derlemesi | Değişiklikleri izler, canlı yeniler | Tam optimize JS (`build/main.js`) üretir |
| `robots.txt` | Tüm taramayı kapatır (`Disallow: /`) | `Seo` kurallarına göre üretilir |
| `/sitemap.xml` | `404` döner | `siteUrl` varsa sunulur |
| `Session` çerezleri | HTTP üzerinde çalışır | `Secure` ve `__Host-` korumalıdır |
| Docker üretimi | Yapılmaz | `generateDocker: true` ise yapılır |
| Statik dışa aktarma | Yapılmaz | `exportStatic: true` sayfalar üretilir |

> Ortam değişkeni olarak `TUTISELLA_CONTAINER=1` tanımlıysa Tutisella!, kodda `isDebugMode: true` yazılı olsa bile otomatik olarak üretim moduna geçer.

## 2. Üretim başlatma örneği

```dart
import 'package:tutisella/tutisella.dart';
import 'app.dart';

void main(List<String> arguments) {
  Tutisella().init(
    pages,
    isDebugMode: false,
    seo: const Seo(
      siteUrl: 'https://ornek.com',
      siteName: 'Uygulamam',
      language: 'tr',
    ),
    maxConcurrentRequests: 100,
    maxQueuedRequests: 1000,
    requestQueueTimeout: Duration(seconds: 5),
    gzipEnabled: true,
    gzipLevel: 6,
    gzipMinSize: 1024,
    generateDocker: true,
  );
}
```

Sunucu her iki modda da `8884` portundan yayın yapar ve kuyruktan bağımsız bir sağlık kontrolü adresi sunar: `GET /_tutisella/health` (yanıt: `200 OK`).

## 3. Derleme ve sharedFiles

Üretim modunda `Tutisella().init()` başladığında `app.dart` içindeki kodlar JavaScript'e derlenip `build/main.js` dosyasına yazılır.

Derleme öncesinde Tutisella! bağımlılık denetimi yapar. Sunucuya özel bir paketi (`dart:io`, `shelf`, veritabanı sürücüsü gibi) istemci tarafındaki sayfalara bağlarsan derleme güvenlik nedeniyle durdurulur.

Hem sunucunun hem istemcinin ortak kullanması gereken yardımcı dosyaların varsa bunları `sharedFiles` ile bildirmen gerekir.

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'app/shared/models.dart',
  ],
);
```

Yollar giriş dosyasının bulunduğu dizine göre çözülür. Giriş dosyası `bin/my_app.dart` ise `bin/app/shared/models.dart` dosyası için `app/shared/models.dart` yazılır.

## 4. Statik dışa aktarma (build/static)

Sunucusuz barındırma ortamları (CDN veya statik dosya sunucuları) için sayfalarını önceden HTML olarak üretebilirsin. Bunun için ilgili sayfalarda `exportStatic: true` vermen yeterlidir.

```dart
Page(
  path: '/about',
  exportStatic: true,
  seo: const Seo(
    title: 'Hakkımızda',
    includeInSitemap: true,
  ),
  builder: (_) => [
    .h1('Hakkımızda'),
  ],
)
```

Üretim modunda (`isDebugMode: false`) sunucu başlarken `build/static/` klasörü otomatik oluşturulur ve içine şunlar yerleştirilir:

- Seçili her sayfa için `index.html` (örneğin `/about/index.html`)
- `main.js`, `manifest.json`, `robots.txt`, `sitemap.xml`
- `assets/` ve `/_tutisella/assets/` klasörleri

### Kısıtlamalar

- `/docs/:id` gibi dinamik rotalar statik olarak dışa aktarılamaz.
- `/assets` veya `/_tutisella` ile başlayan sayfa adresleri statik olarak dışa aktarılamaz.
- Statik sayfalarda sunucu tabanlı `handle`, `Session`, `Client.send()` ve `FileUpload` çalışmaz; ancak tarayıcı içi etkileşimler (`setState`, `State`, animasyonlar, `Navigator`) çalışmaya devam eder.

Oluşan `build/static` klasörünü doğrudan herhangi bir statik barındırma servisine yükleyebilirsin.

## 5. Docker ile yayına alma

`isDebugMode: false` ve `generateDocker: true` (varsayılan) olduğunda Tutisella!, proje kökünde şu üç dosyayı otomatik oluşturur:

- `.dockerignore`
- `Dockerfile`
- `docker-compose.yml`

> Bu dosyalar zaten mevcutsa Tutisella! üzerine yazmaz; kendi düzenlemelerin korunur.

Otomatik oluşturulan `Dockerfile`:
- Varsayılan olarak sistemdeki Dart SDK sürümüne uygun `dart:<sdk>-sdk` imajını kullanır (istersen `dockerImage` ile değiştirebilirsin).
- `TUTISELLA_CONTAINER=1` ortam değişkenini ayarlar.
- Uygulamayı root olmayan `tutisella` kullanıcısıyla çalıştırır ve `8884` portunu açar.

Otomatik oluşturulan `docker-compose.yml`:
- `8884` portunu dışarı açmaya hazır biçimde (`expose`) tanımlar.
- `FileUpload` kullandıysan yükleme klasörünü kalıcı `uploads` birimine (`volume`) bağlar.
- `/_tutisella/health` adresi üzerinden otomatik sağlık kontrolü yapar.

```bash
docker compose up -d --build
```

Kendi ters vekil sunucun (Nginx, Caddy vb.) varsa `8884` portuna yönlendirebilir veya `docker-compose.yml` içinde `ports: ["8884:8884"]` satırını ekleyerek doğrudan açabilirsin.

### Özel imaj ve yükleme dizini kuralları

```dart
Tutisella().init(
  pages,
  generateDocker: true,
  dockerImage: 'dart:3.14.2-sdk',
);
```

Otomatik Docker üretimi için başlangıç dosyan proje klasörünün içinde olmalıdır. Ayrıca `FileUpload.directory` yolu `bin`, `lib`, `assets`, `build` gibi sistem klasörlerinin içinde olmamalıdır.

## 6. Sıkıştırma (Gzip)

Tutisella!, ağ trafiğini azaltmak ve sayfaların daha hızlı açılmasını sağlamak için yanıtları otomatik sıkıştırır.

| Parametre | Varsayılan | Açıklama |
|---|---|---|
| `gzipEnabled` | `true` | Sıkıştırmayı açar veya kapatır. |
| `gzipLevel` | `6` | Sıkıştırma düzeyi. |
| `gzipMinSize` | `1024` | Bu bayt boyutundan küçük yanıtlar sıkıştırılmaz. |

Güvenlik ve uyumluluk nedeniyle `cookie`, `set-cookie`, `authorization` veya `range` başlığı içeren yanıtlar ile `HEAD` istekleri sıkıştırılmaz.

## 7. İstek kuyruğu

Ani trafik artışlarında sunucunun çökmesini önlemek için gelen istekler kuyruk katmanından geçer.

| Parametre | Varsayılan | Açıklama |
|---|---|---|
| `maxConcurrentRequests` | `100` | Aynı anda işlenen en fazla istek sayısı. |
| `maxQueuedRequests` | `1000` | Sırada bekleyebilecek en fazla istek sayısı. |
| `requestQueueTimeout` | `5 saniye` | Bir isteğin kuyrukta bekleyeceği en fazla süre. |

Kuyruk dolarsa veya bekleme süresi aşılırsa istemciye `503` durum kodu ve `Retry-After: 1` başlığı gönderilir. Bu üç değerden biri geçersiz verilirse (`maxConcurrentRequests < 1` gibi) sunucu başlamaz.

## 8. Yayına almadan önce kontrol listesi

- `isDebugMode` değerini `false` yap (veya `TUTISELLA_CONTAINER=1` kullan).
- Genel `Seo` içinde geçerli `siteUrl` tanımla.
- `FileUpload` kullanıyorsan `origin` ve erişim denetimlerini (`onAuthorize`, `onApprove`, `onAccess`) gözden geçir.
- Uygulamayı HTTPS sağlayan bir ters vekil arkasına al (özellikle `Session` ve `__Host-` çerezleri için).

## 9. Sık yapılan hatalar

**Sunucuyu başlattım ama dışarıdan erişemiyorum.**
`isDebugMode: true` açık kalmış olabilir. Geliştirme modunda sunucu yalnızca `127.0.0.1` üzerinde dinler. Üretim için `isDebugMode: false` yap.

**Docker dosyalarında değişiklik yaptım, yeniden başlatınca sıfırlanır mı?**
Hayır. `DeploymentFiles`, yalnızca dosya mevcut değilse oluşturur. Mevcut `.dockerignore`, `Dockerfile` veya `docker-compose.yml` dosyalarına dokunmaz.

**`build/static` klasörü oluşmadı.**
`isDebugMode: false` olduğundan ve en az bir sayfada `exportStatic: true` verdiğinden emin ol.

**`app.dart` derlenirken bağımlılık hatası alıyorum.**
İstemci tarafına sunucuya ait bir dosya veya paket sızmıştır. Sunucuya özel kodları ayrı bir dosyada tut; ortak veri modellerini ise `sharedFiles` listesine ekle.

## Özet

| İhtiyaç | Kullan |
|---|---|
| Üretim moduna geçmek | `isDebugMode: false` |
| Ortak dosyaları derlemeye dahil etmek | `sharedFiles: [...]` |
| Statik HTML çıktısı üretmek | Sayfada `exportStatic: true` |
| Docker dosyaları üretmek | `generateDocker: true`, `dockerImage` |
| Yanıt sıkıştırma | `gzipEnabled`, `gzipLevel`, `gzipMinSize` |
| Trafik ve yük koruması | `maxConcurrentRequests`, `maxQueuedRequests`, `requestQueueTimeout` |