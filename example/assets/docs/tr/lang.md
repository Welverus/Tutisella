# Çoklu Dil (Lang)

Uygulamanı birden fazla dilde sunmak istediğinde metinleri sayfaların içine tek tek kopyalamak bakımını zorlaştırır. Ayrıca her dil için ayrı sayfa yolları kurmak, tarayıcı diline göre yönlendirme yapmak ve site haritasını (`sitemap.xml`) güncellemek gerekir.

Tutisella!, tüm bu süreci `assets/lang/` altındaki JSON sözlükleri, otomatik dil ön ekli rotalar ve `Lang` sınıfıyla tek bir sistemde birleştirir.

## 1. Dil dosyalarını hazırlamak

Proje kökündeki `assets/lang/` klasörünün içine desteklediğin her dil kodu için bir JSON dosyası oluştur.

Örneğin `assets/lang/tr.json`:

```json
{
  "nav_home": "Ana Sayfa",
  "nav_docs": "Dökümanlar",
  "welcome_user": "Hoş geldin, {name}!"
}
```

Ve `assets/lang/en.json`:

```json
{
  "nav_home": "Home",
  "nav_docs": "Documentation",
  "welcome_user": "Welcome, {name}!"
}
```

Dosya adları küçük harfli dil kodlarıyla (`tr.json`, `en.json`, `de.json`) eşleşmelidir.

## 2. `init()` içinde dilleri etkinleştirmek

Dilleri aktif hale getirmek için `Tutisella().init` içine `languages` ve `defaultLanguage` parametrelerini ver.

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

| Parametre | Tür | Açıklama |
|---|---|---|
| `languages` | `List<String>` | Desteklenen dil kodları listesi. Boşsa çoklu dil kapalıdır. |
| `defaultLanguage` | `String?` | Varsayılan yedek dil kodu. Verilmezse listenin ilk elemanı seçilir. |
| `systemLanguage` | `PrintLang` | Tutisella! sunucu ve derleyici konsol günlüklerinin dilini belirler. |

### `systemLanguage` (`PrintLang`) seçenekleri

Geliştirici konsol çıktıları için şu diller yerleşik olarak desteklenir: `.trTR`, `.enEN`, `.deDE`, `.frFR`, `.zhCN`, `.ptPT`, `.arSA`, `.hiIN`, `.azAZ`, `.koKR`, `.jaJP`.

## 3. Metinleri okumak ve dil değiştirmek (`Lang`)

Sayfalar ve şemalar içinde metin okurken sabit string yerine `Lang.get` kullan.

```dart
.h1(Lang.get('nav_home'))
.p(Lang.get('welcome_user', {'name': 'Ada'}))
```

Eğer aktif dil dosyasında istenen anahtar bulunamazsa Tutisella! önce `defaultLanguage` sözlüğüne bakar, orada da yoksa anahtarın kendisini döner. Böylece eksik çeviri yüzünden boş ekran oluşmaz.

### Kullanılabilir `Lang` üyeleri

| Üye | Tür | Açıklama |
|---|---|---|
| `Lang.current` | `String` | O anki aktif dil kodu (`"tr"`, `"en"` gibi). |
| `Lang.defaultCode` | `String` | Yedek olarak tanımlanan varsayılan dil kodu. |
| `Lang.supported` | `List<String>` | Tanımlanan destekli dil kodları listesi. |
| `Lang.get(key, [params])` | `String` | Sözlükten çeviriyi okur ve `{param}` alanlarını doldurur. |
| `Lang.set(code)` | `Future<bool>` | Tarayıcıda aktif dili değiştirir ve ilgili dil adresine gider. |

Tarayıcı içinde bir buton veya seçiciyle dili değiştirmek için `Lang.set` çağırman yeterlidir:

```dart
.button(
  text: 'English',
  onClick: (details) async {
    await Lang.set('en');
  },
)
```

`Lang.set` mevcut sayfanın yolunu koruyarak yalnızca baştaki dil ön ekini günceller (örneğin `/tr/docs` adresinden `/en/docs` adresine geçer).

## 4. Adres yönlendirmesi, `handle` ve SEO

`languages` listesi tanımlandığında Tutisella! şu işlemleri otomatik yapar:

- **Otomatik yönlendirme:** Kullanıcı dil ön eki olmadan `/` veya `/docs` adresine geldiğinde tarayıcının `Accept-Language` başlığına bakılır; eşleşen ilk dil (yoksa `defaultLanguage`) seçilerek `/tr` veya `/en/docs` adresine yönlendirilir.
- **`handle` uyumluluğu:** Sunucu tarafında `handle` çağrılmadan önce baştaki dil ön eki adresten temizlenir. Yani `/tr/docs/theme` isteğinde `handle` içindeki `request.url.pathSegments` değeri doğrudan `['docs', 'theme']` olarak gelir; her dil için ayrı `if/switch` yazman gerekmez.
- **SEO ve `sitemap.xml`:** HTML belgesinin `lang` niteliği aktif dile ayarlanır ve `sitemap.xml` çıktısı her sayfa için tüm dillerle otomatik üretilir.

## 5. Sunucu ve istemci

`Lang.get`, `Lang.current`, `Lang.defaultCode` ve `Lang.supported` hem sunucuda hem de tarayıcıda aynı şekilde çalışır. Aktif dil sözlüğü sunucu tarafından sayfaya güvenli biçimde aktarılır.

`Lang.set` ise yalnızca tarayıcıda çalışır. Sunucuda çağrılırsa uyarı günlüğü yazar ve `false` döner.

## 6. Sık yapılan hatalar

**`assets/lang/en.json` oluşturduğum halde çeviriler görünmüyor.**
`Tutisella().init` içinde `languages: ['tr', 'en']` listesine `'en'` kodunu eklediğinden ve JSON dosyasının geçerli bir JSON nesnesi (`{...}`) olduğundan emin ol.

**`Lang.get('merhaba')` ekranda sadece `'merhaba'` yazıyor.**
Anahtar hem aktif dil dosyasında hem de varsayılan dil dosyasında bulunamamış demektir. JSON dosyasındaki anahtar yazımını kontrol et.

**`handle` içinde `/tr/docs` yakalamaya çalıştım ama çalışmadı.**
Tutisella!, dil ön ekini `handle` öncesi otomatik çıkarır. Yönlendirmeyi dil kodu olmadan `/docs` üzerinden kontrol etmelisin.

**Parametreli metinde `{name}` değişmedi.**
`Lang.get('welcome_user', {'name': 'Ada'})` içinde verdiğin anahtarın JSON dosyasındaki süslü parantez içindeki adla birebir aynı olduğundan emin ol.

## Özet

| İhtiyaç | Kullan |
|---|---|
| Sözlük dosyalarını tutmak | `assets/lang/<code>.json` |
| Çoklu dili etkinleştirmek | `Tutisella().init(..., languages:, defaultLanguage:)` |
| Konsol günlük dilini seçmek | `systemLanguage: .trTR` |
| Çeviri metni okumak | `Lang.get('anahtar', {'param': deger})` |
| Aktif dili değiştirmek | `await Lang.set('en')` |
| Aktif ve destekli dilleri öğrenmek | `Lang.current`, `Lang.supported` |
