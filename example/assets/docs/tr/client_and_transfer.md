# JSON İstekleri ve Hata Yönetimi

Her etkileşim için sayfayı yeniden yüklemek veya tamamen yeni bir `Page` döndürmek gerekmez. Bir formu arka planda göndermek, beğeni eklemek, arama sonuçlarını çekmek veya oturum açmak için istemciden sunucuya doğrudan JSON verisi gönderip yanıt alabilirsin.

Tutisella!, bunun için tarayıcıda `Client.send`, sunucuda ise `Server.read` ve `Server.reply` yapılarını sunar.

## 1. İstemciden istek göndermek (`Client.send`)

`Client.send`, tarayıcıdan kendi sunucuna güvenli biçimde JSON `POST` isteği gönderir ve sunucunun döndürdüğü JSON nesnesini çözer.

```dart
.button(
  text: 'Kaydet',
  onClick: (details) async {
    final res = await Client.send('/api/profile', {
      'name': 'Ada',
      'role': 'Geliştirici',
    });
    if (res != null && res['ok'] == true) {
      showSuccessToast('Profil güncellendi.');
    } else {
      showErrorToast('İşlem tamamlanamadı.');
    }
  },
)
```

### Parametreler

| Parametre | Tür | Varsayılan | Açıklama |
|---|---|---|---|
| `path` | `String` | Zorunlu | `/` ile başlayan aynı kökenli sunucu yolu. |
| `data` | `Map<String, dynamic>` | Zorunlu | JSON olarak gönderilecek veri haritası. |
| `timeout` | `Duration` | `20 saniye` | İstek belirtilen sürede bitmezse iptal edilir (`408`). |
| `maxBytes` | `int` | `1048576` (1 MB) | Gönderilen JSON gövdesinin en fazla bayt boyutu. |

> `Client.send` harici adreslere (`https://...` veya `//...`) istek atılmasına izin vermez ve gönderdiği isteğe otomatik olarak `X-Tutisella-Request: 1` başlığını ekler.

## 2. Sunucuda isteği okumak ve yanıtlamak

Sunucudaki `handle` içinde gelen JSON gövdesini okumak için `Server.read(request)`, JSON yanıtı döndürmek için ise `Server.reply(...)` kullanılır.

```dart
Tutisella().init(
  pages,
  handle: (request) async {
    final path = '/${request.url.path}';
    if (path == '/api/profile') {
      final body = await Server.read(request);
      if (body == null) {
        return null;
      }
      final name = body['name']?.toString().trim() ?? '';
      if (name.isEmpty) {
        return Server.reply({'error': 'İsim boş olamaz.'}, statusCode: 400);
      }
      return Server.reply({'ok': true, 'savedName': name});
    }
    return null;
  },
);
```

### `Server.read` neleri otomatik denetler?

`Server.read` çağrıldığında yalnızca gövdeyi okumakla kalmaz, temel güvenlik ve biçim kontrollerini de kendisi yapar:

- İstek yönteminin `POST` olmasını bekler (değilse `405`).
- `X-Tutisella-Request: 1` başlığını ve `same-origin` kökenini doğrular (uyuşmazsa `403`).
- `Content-Type` başlığının `application/json` olmasını ister (değilse `415`).
- Gövde boyutunun `maxBytes` sınırını ve okuma süresinin `timeout` sınırını aşmasını engeller (`413` ve `408`).
- JSON gövdesinin bir `Map<String, dynamic>` nesnesi olmasını zorunlu kılar (aksi durumda `400`).

Eğer bu kurallardan biri ihlal edilirse `Server.read` `null` döner ve `handle` çıkışı sırasında Tutisella! ilgili HTTP durum koduyla `{"error": "..."}` JSON yanıtını otomatik olarak gönderir.

### `Server.read` ve `Server.reply` parametreleri

| Yöntem | Parametre | Varsayılan | Açıklama |
|---|---|---|---|
| `Server.read` | `maxBytes` | `1048576` (1 MB) | Kabul edilen en büyük JSON gövdesi. |
| `Server.read` | `timeout` | `10 saniye` | Akış okuma zaman aşımı. |
| `Server.read` | `allowedOrigin` | `null` | İstenirse özel bir köken adresi doğrulaması. |
| `Server.reply` | `data` | Zorunlu | Yanıt gövdesine yazılacak JSON haritası. |
| `Server.reply` | `statusCode` | `200` | HTTP durum kodu. |

## 3. Hataları dönüş değerleriyle yönetmek

Servis fonksiyonu başarısızlıkta `null` dönebilir. Çağıran fonksiyon sonucu kontrol ederek hata mesajını ve HTTP durum kodunu `Server.reply` ile döndürür; `return` işlemin devam etmesini önler.

```dart
import 'package:tutisella/tutisella.dart';

Future<Map<String, dynamic>?> loadUser(String id) async {
  if (id.isEmpty) return null;
  return {'id': id, 'name': 'Ada'};
}

Future<Response?> handleUser(Request request) async {
  if (request.url.path != 'api/user') return null;
  final user = await loadUser(request.url.queryParameters['id'] ?? '');
  if (user == null) {
    return Server.reply({'error': 'Kullanıcı kimliği gerekli.'}, statusCode: 400);
  }
  return Server.reply(user);
}
```

Bu örnekte `handleUser`, `init()` çağrısına `handle: handleUser` olarak verilir. `/api/user` isteğinde `id` boşsa `400` durum koduyla hata mesajı döner. Diğer yollar için dönen `null`, normal yönlendirmeyi sürdürür. Böylece uygulama hatalarını istisna fırlatmadan açıkça ele alabilirsin.

## 4. `Client.send` hata döndürdüğünde ne olur?

Sunucu `2xx` dışında bir HTTP kodu döndürürse veya ağ bağlantısı kesilirse `Client.send` hata fırlatmaz, istemci konsoluna `[STATUS] mesaj` biçiminde hata günlüğü yazar ve `null` döner. Bu sayede `if (res == null)` kontrolüyle kullanıcıya güvenli bir bildirim gösterebilirsin.

## 5. Sunucu ve istemci

`Client.send` yalnızca tarayıcıda anlamlıdır; sunucuda çağrılırsa uyarı verir ve `null` döner. `Server.read` ve `Server.reply` ise yalnızca `handle` içinde sunucu tarafında kullanılabilir.

Eğer bir `X-Tutisella-Request: 1` isteği hiçbir `handle` dalı tarafından karşılanmaz ve `null` dönerse, sunucu otomatik olarak `404` durum koduyla `{"error": "İşlem bulunamadı."}` JSON yanıtı döner.

## Özet

| İhtiyaç | Kullan |
|---|---|
| Tarayıcıdan sunucuya JSON göndermek | `await Client.send('/api/yol', {...})` |
| Sunucuda JSON gövdesi okumak | `await Server.read(request)` |
| Sunucudan JSON yanıtı dönmek | `Server.reply({...}, statusCode: 200)` |
| İşlem içinden HTTP hatalı çıkış yapmak | `return Server.reply({'error': 'Kullanıcı kimliği gerekli.'}, statusCode: 400);` |
