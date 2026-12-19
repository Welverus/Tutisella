# Hata Ayıklama

Tarayıcıda çalışan kodun ne ürettiğini görmek, bir hata olduğunda hemen haberdar olmak ve kod değiştirdikçe sayfayı elle yenilememek geliştirme hızını doğrudan etkiler.

Tutisella!, tarayıcıdaki hataları ve `print()` çıktılarını doğrudan sunucu terminaline taşır; geliştirme modunda da dosyaları izleyip sayfayı otomatik yeniler.

| Araç | Görevi |
|---|---|
| `isDebugMode: true` | Dosyaları izler, otomatik yeniden derler ve tarayıcıyı yeniler. |
| `onClientLOG` | Tarayıcıdan gelen `print()` günlüklerini sunucuda yakalar. |
| `onClientError` | Tarayıcıda yakalanmamış hataları sunucuda yakalar. |
| `systemLanguage` | Çerçeve günlüklerinin dilini (`trTR` veya `enEN`) belirler. |

## 1. Geliştirme modu (isDebugMode)

Yerel geliştirme yaparken `Tutisella().init()` içine `isDebugMode: true` verebilirsin.

```dart
import 'package:tutisella/tutisella.dart';
import 'app.dart';

void main(List<String> arguments) {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
  );
}
```

`isDebugMode: true` açıkken şu özellikler devreye girer:

- **Dosya izleme:** Tutisella! her 500 milisaniyede bir projedeki `.dart` dosyalarını kontrol eder. Değişiklik algılandığında istemci kodunu yeniden derler.
- **Canlı yenileme:** Derleme başarılı olduğunda sürüm numarası artar. Açık tarayıcı sekmeleri `/_tutisella/version` üzerinden bunu algılar ve sayfayı otomatik olarak yeniler.
- **Hata koruması:** Normal bir derleme hatası yaparsan terminalde kırmızı hata gösterilir, ancak önceki çalışan `main.js` korunur. Bağımlılık denetimi başarısız olursa güvenlik gereği JavaScript sunumu durdurulur (`503`).
- **Arama motoru koruması:** Sayfalara `noindex` eklenir ve `robots.txt` tüm taramayı engeller.

> Yayına alırken `isDebugMode: false` yapmayı unutma. Ayrıca `TUTISELLA_CONTAINER=1` ortam değişkeni varsa `isDebugMode` otomatik olarak `false` olur.

## 2. İstemci günlükleri ve print()

Tarayıcı tarafında (olay fonksiyonları, `pageStarted` vb.) yazdığın her `print(...)` çağrısı ve çerçeve içi uyarılar, tarayıcı tarafından `navigator.sendBeacon('/_tutisella/log', ...)` ile otomatik olarak sunucuya gönderilir.

```dart
.button(
  text: 'Test Et',
  onClick: (details) {
    print('Butona tıklandı.');
  },
)
```

Bu satır çalıştığında hem tarayıcı geliştirici konsolunda hem de sunucu terminalinde `[CLIENT]` etiketiyle görünür.

### Günlük ön ekleri

İstemciden gönderilen günlükler ön ekine göre terminalde farklı renklerle gösterilir:

| Ön ek | Sunucu terminalindeki görünüm |
|---|---|
| `[ERROR] ` | Kırmızı hata (`[CLIENT]`) |
| `[WARNING] ` | Sarı uyarı (`[CLIENT]`) |
| `[INFO] ` | Mavi/turkuaz bilgi (`[CLIENT]`) |
| `[SUCCESS] ` | Yeşil başarı (`[CLIENT]`) |
| Ön eksiz düz metin | Mavi istemci günlüğü (`[CLIENT]`) |

### Günlük sınırları

Sunucu, günlük uç noktasını aşırı yüklenmeden korumak için üç sınır uygular:

- Tek bir günlük en fazla `8192` bayt olabilir. Aşarsa `413` döner.
- Saniyede en fazla `100` günlük kabul edilir. Sınır aşılırsa `429` döner.
- Yalnızca aynı kökenden (`same-origin`) gelen `POST` istekleri kabul edilir.

### Statik sayfalarda durum

Sayfa `exportStatic: true` ile statik olarak üretildiyse arkasında Tutisella! sunucusu yoktur. Bu yüzden tarayıcı `sendBeacon` isteği atmaz; yalnızca `[ERROR] ` ile başlayan hataları tarayıcının kendi hata konsoluna (`console.error`) yazar.

## 3. onClientLOG ve onClientError

Tarayıcıdan gelen günlükleri ve hataları yalnızca terminale yazdırmakla kalmayıp bir dosyaya kaydetmek, bildirim göndermek veya veritabanına yazmak isteyebilirsin. Bunun için `onClientLOG` ve `onClientError` geri çağırmalarını kullan.

```dart
import 'dart:io';
import 'package:tutisella/tutisella.dart';
import 'app.dart';

void main(List<String> arguments) {
  Tutisella().init(
    pages,
    isDebugMode: true,
    onClientLOG: (log) {
      File('client.log').writeAsStringSync(
        '${DateTime.now()} $log\n',
        mode: FileMode.append,
      );
    },
    onClientError: (error) {
      File('client_errors.log').writeAsStringSync(
        '${DateTime.now()} HATA: $error\n',
        mode: FileMode.append,
      );
    },
  );
}
```

### Yakalanmamış hatalar

İstemci tarafı `runZonedGuarded` içinde çalışır. Yani bir buton tıklamasında veya zaman uyumsuz işlemde yakalanmamış bir hata fırlatılırsa uygulama sessizce susmaz; hata `[ERROR] ...` ön ekiyle sunucuya iletilir ve `onClientError` tetiklenir.

`onClientError` içine gelen metinde başındaki `[ERROR] ` kısmı otomatik olarak temizlenir.

## 4. Çerçeve çıktı dili (PrintLang)

Tutisella!'nın terminal çıktıları ve hata mesajları Türkçe veya İngilizce olabilir. Varsayılan dil `PrintLang.enEN` değeridir. Türkçe çıktılar için `systemLanguage: .trTR` ver.

```dart
Tutisella().init(
  pages,
  systemLanguage: .trTR,
);
```

## 5. Adım adım hata bulma

1. **Tarayıcı sayfası boş veya eski görünüyor:** Sunucu terminalinde kırmızı bir derleme hatası olup olmadığını kontrol et. Derleme başarısız olduğunda `DebugCompiler` yeni çıktıyı üretmez.
2. **Sayfa değişiklikleri yansımıyor:** `isDebugMode: true` açık mı kontrol et. Ayrıca düzenlediğin dosyanın `app.dart` tarafından gerçekten kullanıldığından emin ol.
3. **Sürüm uyuşmazlığı hatası:** Tarayıcı konsolunda `Sayfa ve JavaScript sürümleri uyuşmuyor` görürsen sayfayı sert yenile (`Ctrl + Shift + R`). HTML ile önbellekteki `main.js` farklı derlemelere ait olabilir.
4. **Butona basınca hiçbir şey olmuyor:** Terminalde `[CLIENT]` kırmızı hata satırı çıkıp çıkmadığına bak ve tarayıcı geliştirici araçlarından Ağ (`Network`) sekmesini kontrol et.

## 6. Sık yapılan hatalar

**`onClientLOG` çalıştı ama `onClientError` tetiklenmedi.**
`print('Hata: ...')` yazmak hata sayılmaz, `onClientLOG` içine gider. `onClientError` yalnızca gerçek bir fırlatılmış hata (veya `[ERROR] ` ön ekli günlük) geldiğinde tetiklenir.

**`print` çıktılarını terminalde görüyorum ama tarayıcıda görünmüyor.**
`print` iki farklı yerde çalışır: `builder` ilk kez sunucuda çalışırken yalnızca sunucu terminalinde görünür. Olay fonksiyonları içinde çalışan `print` hem tarayıcı konsolunda hem sunucu terminalinde görünür.

**Değişiklik yaptım ama `DebugCompiler` görmedi.**
`DebugCompiler` yalnızca `.dart` uzantılı dosyaları izler (`build`, `assets`, `.` ile başlayan klasörler hariç). HTML, JSON veya varlık (`assets`) dosyaları değiştiğinde sunucuda yeniden başlatma gerekebilir.

**`onClientLOG` ve `onClientError` içine sunucu dışı kod yazdım, sorun olur mu?**
Bu iki geri çağırma `Tutisella().init()` içinde olduğu için yalnızca sunucuda çalışır. Dosya yazma ve veritabanı işlemlerini burada güvenle yapabilirsin.

## Özet

| İhtiyaç | Kullan |
|---|---|
| Otomatik derleme ve canlı yenileme | `isDebugMode: true` |
| Çerçeve mesajlarını Türkçe yapmak | `systemLanguage: .trTR` |
| İstemci günlüklerini işlemek | `onClientLOG: (log) { ... }` |
| İstemci hatalarını yakalamak | `onClientError: (error) { ... }` |
| Tarayıcıdan sunucuya günlük göndermek | İstemci olaylarında `print(...)` |