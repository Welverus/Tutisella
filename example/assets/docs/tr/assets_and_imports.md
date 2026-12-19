# Varlıklar ve İçe Aktarma

Bir sitede yalnızca Dart kodu bulunmaz; görseller, JSON belgeleri, Markdown dosyaları, yazı tipleri ve harici CSS/JS dosyaları da uygulamanın parçasıdır.

Tutisella!, proje dosyalarını okumak ve yayınlamak için `Assets`, harici veya yerel kaynakları sayfanın `head` bölümüne eklemek için ise `Import` sınıfını sunar.

## 1. Statik dosyaları yayınlamak (Assets.get)

Proje kökündeki `assets/` klasörü, sunucu başladığında otomatik olarak `/assets/...` adresi üzerinden dışarıya açılır.

```dart
Block.image(
  '/assets/images/logo.png',
  alt: 'Logo',
)
```

Dosya adında boşluk veya özel karakter varsa adresin güvenli biçimde kodlanması için `Assets.get` yardımcısını kullanabilirsin.

```dart
final url = Assets.get('images/kapak görseli.png');
```

Bu çağrı `/assets/images/kapak%20g%C3%B6rseli.png` adresini üretir.

## 2. Dosya ve JSON okumak (`readFile` ve `readJson`)

`Assets`, `assets/` klasöründeki metin ve JSON dosyalarını okumak için iki zaman uyumsuz metot sunar.

```dart
final markdown = await Assets.readFile('docs/quick_started.md');
final items = await Assets.readJson('docs.json') as List;
```

| Yöntem | Dönüş | Açıklama |
|---|---|---|
| `Assets.get(path)` | `String` | Verilen dosya yolu için güvenli `/assets/...` adresi üretir. |
| `Assets.readFile(path)` | `Future<String>` | Dosyayı metin olarak okur. |
| `Assets.readJson(path)` | `Future<dynamic>` | Dosyayı okuyup `jsonDecode` ile çözümler. |

> Güvenlik nedeniyle `..`, `.`, `\` veya `:` içeren yollara izin verilmez; geçersiz bir yol verildiğinde `ArgumentError` fırlatılır.

### Sunucu ve istemcide `Assets` farkı

`Assets.readFile` ve `Assets.readJson` her iki ortamda da çalışır, ancak arka planda farklı yöntemler kullanır:

- **Sunucuda:** Doğrudan `assets/` klasöründen dosya sistemini okuyarak yanıt verir. Sayfa çizilmeden önce `handle` içinde veriyi okuyup `Server.getPage(..., data: ...)` ile aktarmak hem daha hızlıdır hem de arama motorları için ilk HTML'de hazır içerik sunar.
- **İstemcide (tarayıcıda):** `/assets/...` adresine `GET` isteği (`fetch`) atarak dosyayı indirir.

İstemci tarafında sayfa her çizildiğinde tekrar `fetch` yapmamak için okuma işlemini `initState` içinde yapıp `setState()` çağırmalı ya da veriyi doğrudan sunucudaki `handle` üzerinden `data` ile göndermelisin.

## 3. Yerleşik paket varlıkları (`getTutisellaAsset`)

Tutisella! paketinin kendi içinde gelen logo veya yerleşik varlıklara sunucudan erişmek için `getTutisellaAsset` kullanılır.

```dart
final path = await getTutisellaAsset('images/logo/tutisella-logo-4096x4096.svg');
```

Tarayıcı tarafında bu yerleşik dosyalar `/_tutisella/assets/...` ön ekiyle sunulur. Örneğin varsayılan logo adresine `/_tutisella/assets/images/logo/tutisella-logo-4096x4096.svg` üzerinden erişilebilir.

## 4. Sayfaya kaynak eklemek (`Import`)

Bir sayfaya özel Google Font, yerel yazı tipi, harici CSS, JavaScript veya simge eklemek için `Page` içindeki `imports` listesini kullanabilirsin.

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
    .h1('Özel Kaynaklar'),
  ],
)
```

| Kurucu | Açıklama |
|---|---|
| `Import.googleFont(name, {weights})` | Google Fonts üzerinden `display=swap` ile yazı tipi yükler. |
| `Import.localFont(name, path, {weight, italic})` | `assets/` içindeki yerel yazı tipi dosyası için `@font-face` üretir. |
| `Import.css(url)` | Sayfaya harici veya yerel CSS stil dosyası bağlar. |
| `Import.js(url, {defer = true})` | JavaScript dosyası bağlar. Varsayılan olarak `defer` ekler. |
| `Import.favicon(url)` | Sayfaya özel sekme simgesi ekler. |

`Import.localFont` ikinci parametre olarak `assets/` klasörüne göre dosya yolu alır (`fonts/ozel.woff2` gibi) ve adresi `Assets.get` ile otomatik oluşturur.

## 5. Sık yapılan hatalar

**`Assets.readFile('/assets/docs/a.md')` yazdım ama bulunamadı.**
`Assets.readFile` ve `Assets.readJson` zaten `assets/` klasörünün içinden başlar. Başa `/assets/` eklemeden `'docs/a.md'` veya `'docs.json'` şeklinde yazmalısın.

**`Assets.readJson` çağrısı tarayıcıda her tıklamada tekrar çalışıyor.**
Okumayı doğrudan `builder` gövdesine yazarsan her `setState()` sırasında yeniden ağ isteği yapılır. Okumayı `handle` içinde sunucuda yapıp `data` ile ver veya `initState` içinde bir kez yükle.

**`Import.localFont` ekledim ama yazı tipi görünmüyor.**
`Import.localFont` dosyayı yalnızca sayfaya tanıtır. Yazının bu fontu kullanması için `TutisellaTheme` veya `Decoration` içinde `fontFamily: .named('OzelFont')` tanımını da eklemelisin.

**`assets/` klasörüne yeni görsel koydum ama sunucu 404 döndürüyor.**
Sunucu başladığında `assets/` klasörünün var olması gerekir. Yeni eklediğin klasörlerin tanındığından emin ol ve yolu `assets/` sonrasında büyük-küçük harf duyarlı olarak doğru yaz.

## Özet

| İhtiyaç | Kullan |
|---|---|
| Görsel veya medya adresi üretmek | `Assets.get('images/a.png')` |
| Metin veya Markdown dosyası okumak | `await Assets.readFile('docs/giris.md')` |
| JSON verisi okumak | `await Assets.readJson('data.json')` |
| Paket içi yerleşik varlık yolu bulmak | `await getTutisellaAsset('...')` |
| Google Fonts yüklemek | `Import.googleFont('...')` |
| Yerel yazı tipi yüklemek | `Import.localFont('Ad', 'fonts/a.woff2')` |
| Özel CSS veya JS eklemek | `Import.css(...)` / `Import.js(...)` |
