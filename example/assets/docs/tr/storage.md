# Oturum ve Depolama

Değişkenlerde tutulan veriler, sayfa tamamen yenilendiğinde kaybolur. Kullanıcı giriş durumunu korumak, alışveriş sepetini saklamak veya tema tercihini hatırlamak için kalıcı depolamaya ihtiyacın vardır.

Tutisella!, bunun için iki ayrı sistem sunar.

| Sistem | Nerede çalışır? | Ne için kullanılır? |
|---|---|---|
| `Session` | Sunucu | Giriş bilgisi, oturum anahtarı ve kullanıcıya özel güvenli veriler. |
| `TutisellaDB` | İstemci (tarayıcı) | Tercihler, önbellek, taslaklar ve tarayıcıda kalması gereken veriler. |

## 1. Sunucu tarafında Session

`Session`, HTTP çerezleri (`Cookie`) üzerinden çalışır. Veriler `HttpOnly` ve `SameSite=Lax` korumalarıyla saklanır; yani tarayıcıdaki JavaScript kodu bu değerlere erişemez.

### Temel işlemler

```dart
Session.setSession('user', 'ali', duration: Duration(days: 7));
final user = Session.getSession('user');
Session.removeSession('user');
```

| Yöntem | Dönüş | Açıklama |
|---|---|---|
| `Session.isAvailable` | `bool` | Şu an geçerli bir sunucu isteği içinde miyiz? |
| `Session.getSession(key)` | `String?` | Oturum değerini okur. Yoksa `null` döner. |
| `Session.setSession(key, value, {duration})` | `bool` | Oturum değerini yazar. Başarılıysa `true` döner. |
| `Session.removeSession(key)` | `bool` | Oturum değerini siler. Başarılıysa `true` döner. |

`duration` verilmezse oturum, kullanıcı tarayıcıyı kapatana kadar geçerli olur. Verilirse en az 1 saniye olmalıdır.

### Önemli güvenlik kuralları

`Session` yanlış kullanımı engellemek için katı kurallar uygular.

- **Yazma ve silme yalnızca `POST`, `PUT`, `PATCH`, `DELETE` isteklerinde çalışır.** Sayfa açılışı gibi `GET` isteklerinde `setSession` veya `removeSession` çağırırsan işlem reddedilir ve `false` döner.
- **Okuma (`getSession`) tüm isteklerde çalışır.** Bir sayfa isteği sırasında `handle` içinde `getSession` çağırıp sonucu `Server.getPage(..., data: ...)` ile sayfaya aktarabilirsin.
- **Aynı köken kontrolü yapılır.** Başka bir siteden gelen isteklerin oturumu değiştirmesine izin verilmez.
- **Anahtar kuralları:** Anahtar yalnızca harf, rakam, `_` ve `-` içerebilir ve 1 ile 100 karakter arasında olmalıdır.
- **Boyut sınırı:** Oluşan çerez en fazla 4096 bayt olabilir. Büyük verileri çerezde değil sunucu veritabanında tut, çerezde yalnızca bir oturum anahtarı sakla.
- **Üretim ortamı:** `isDebugMode: false` iken çerezler `Secure` ve `__Host-tutisella-` ön ekiyle gönderilir (HTTPS bağlantısında geçerlidir). Geliştirme modunda (`isDebugMode: true`) yerel `http://localhost` üzerinde çalışabilmesi için `Secure` zorunluluğu kaldırılır.

### Örnek: Giriş akışı

Sunucuda `handle` içinde oturum açma, okuma ve kapatma örneği:

```dart
Tutisella().init(
  pages,
  handle: (request) async {
    final path = '/${request.url.path}';
    if (path == '/api/login') {
      final body = await Server.read(request);
      if (body == null) {
        return Server.reply({'ok': false}, statusCode: 400);
      }
      if (body['user'] == 'ali' && body['pass'] == '1234') {
        final saved = Session.setSession('user', 'ali', duration: Duration(days: 7));
        if (!saved) {
          return Server.reply({'ok': false}, statusCode: 403);
        }
        return Server.reply({'ok': true});
      }
      return Server.reply({'ok': false}, statusCode: 401);
    }
    if (path == '/api/logout') {
      if (request.method != 'POST') {
        return Server.reply({'ok': false}, statusCode: 405);
      }
      final removed = Session.removeSession('user');
      if (!removed) {
        return Server.reply({'ok': false}, statusCode: 403);
      }
      return Server.reply({'ok': true});
    }
    if (path == '/profile') {
      final user = Session.getSession('user');
      if (user == null) {
        return Server.getPage('/login');
      }
      return Server.getPage('/profile', data: {'user': user});
    }
    return null;
  },
);
```

`setSession` ve `removeSession` sonuçları kontrol edilir. İşlem reddedilirse `403` ve `ok: false` döner; başarı yanıtı yalnızca işlem `true` döndürdüğünde gönderilir.

İstemcide ise giriş butonundan sunucuya `Client.send` ile `POST` isteği gönderilir.

```dart
.button(
  text: 'Giriş Yap',
  onClick: (details) async {
    final result = await Client.send('/api/login', {
      'user': 'ali',
      'pass': '1234',
    });
    if (result != null && result['ok'] == true) {
      await Navigator.goPage('/profile');
    } else {
      showErrorToast('Giriş başarısız.');
    }
  },
)
```

> `Session` kullanılan yanıtların önbellek başlığı otomatik olarak `private, no-store` yapılır. Böylece bir kullanıcının özel sayfası başka birine önbellekten sunulmaz.

> Güvenlik doğrulamasını her zaman sunucuda yap. Çerez değerini yalnızca kimlik doğrulama mekanizmanla birlikte anlamlı tut.

## 2. Tarayıcı tarafında TutisellaDB

`TutisellaDB`, tarayıcının yerleşik `IndexedDB` veritabanı üzerinde çalışan kalıcı bir depolama aracıdır. Sayfa yenilense veya tarayıcı kapatılıp açılsa bile veriler kullanıcının cihazında kalır.

### Başlatma ve kutu mantığı

Veriler iki katmanda düzenlenir: `box` (kutu) ve `tag` (etiket).

```dart
final db = TutisellaDB('my_app');
```

Veritabanı adı verilmezse varsayılan olarak `'default'` kullanılır. Tüm işlemler zaman uyumsuz olduğu için `await` ile beklenir.

### Veri yazma ve okuma

```dart
await db.add(
  box: 'settings',
  tag: 'theme',
  value: 'dark',
);

final theme = await db.get(
  box: 'settings',
  tag: 'theme',
);
```

`value` olarak JSON'a dönüştürülebilen tüm temel türleri (`String`, `int`, `double`, `bool`, `List`, `Map`) saklayabilirsin. Aynı `box` ve `tag` ile yeniden `add` çağırırsan eski değerin üzerine yazılır.

### Tüm yöntemler

| Yöntem | Dönüş | Açıklama |
|---|---|---|
| `add(box:, tag:, value:)` | `Future<void>` | Kayıt ekler veya günceller. |
| `get(box:, tag:)` | `Future<dynamic>` | Tek bir kaydı okur. Yoksa `null` döner. |
| `getBox(box:)` | `Future<Map<String, dynamic>>` | Kutudaki tüm etiketleri ve değerleri döndürür. |
| `contains(box:, tag:)` | `Future<bool>` | Belirli bir etiket kutuda var mı kontrol eder. |
| `existsBox(box:)` | `Future<bool>` | Kutuda en az bir kayıt var mı kontrol eder. |
| `remove(box:, tag:)` | `Future<void>` | Kutudan tek bir kaydı siler. |
| `removeBox(box:)` | `Future<void>` | Bir kutunun tamamını siler. |
| `clear()` | `Future<void>` | Veritabanındaki tüm verileri temizler. |

### Örnek: Tema tercihini hatırlamak

```dart
final db = TutisellaDB('app');
String activeMode = 'dark';

Page(
  path: '/',
  pageStarted: () async {
    final saved = await db.get(box: 'prefs', tag: 'mode');
    if (saved is String) {
      activeMode = saved;
      setState();
    }
  },
  builder: (data) => [
    .column(
      gap: .px(12),
      contents: [
        .p('Etkin görünüm: $activeMode'),
        .button(
          text: 'Görünümü Değiştir',
          onClick: (details) async {
            activeMode = activeMode == 'dark' ? 'light' : 'dark';
            await db.add(box: 'prefs', tag: 'mode', value: activeMode);
            setState();
          },
        ),
      ],
    ),
  ],
)
```

## 3. Sunucu ve istemci ayrımı

İki sistem birbirinin tersi ortamlarda çalışır.

| Çağrı | Sunucuda | İstemcide |
|---|---|---|
| `Session` okuma | Çerezden okur. | `null` döner. |
| `Session` yazma veya silme | `POST/PUT/PATCH/DELETE` isteğinde yazar. | Uyarı günlüğü yazar, `false` döner. |
| `TutisellaDB` yöntemleri | Uyarı günlüğü yazar, boş değer döner. | Tarayıcı `IndexedDB` üzerinde çalışır. |

Bu yüzden `Session` çağrılarını `handle` (veya sunucuya özgü kod) içinde, `TutisellaDB` çağrılarını ise olay fonksiyonlarında veya `pageStarted` içinde kullan.

## 4. Sık yapılan hatalar

**`handle` içinde `Session.setSession` çağırdım ama tarayıcıya yazılmadı.**
Sayfa gezintisi gibi bir `GET` isteği içinde yazmaya çalışmış olabilirsin. Yazma ve silme yalnızca `POST`, `PUT`, `PATCH` veya `DELETE` isteklerinde izin alır. Tarayıcıdan `Client.send(...)` ile `POST` isteği gönderip sunucuda yaz.

**Tarayıcıda `Session.getSession` her zaman `null` dönüyor.**
`Session` çerezleri `HttpOnly` olarak işaretlenir ve tarayıcı koduna kapalıdır. Değeri sunucuda okuyup sayfa verisi (`data`) veya `Server.reply` üzerinden istemciye gönder.

**`TutisellaDB` ile bir değer kaydettim ama sayfa açılırken görünmüyor.**
`builder` ilk kez sunucuda çalışırken tarayıcı veritabanına erişemez. Kayıtlı veriyi `pageStarted` içinde okuyup ardından `setState()` ile arayüzü güncelle.

**`TutisellaDB` içine özel bir Dart sınıfı verdim, hata aldım.**
Değerler JSON olarak saklanır. Kendi sınıfını kaydetmeden önce `Map<String, dynamic>` biçimine çevir.

**`duration: Duration.zero` verdim, oturum silinmedi.**
`setSession` içinde süre en az 1 saniye olmalıdır. Oturumu silmek için `Session.removeSession('anahtar')` kullan.

## Özet

| İhtiyaç | Kullan |
|---|---|
| Sunucuda oturum okumak | `Session.getSession(key)` |
| Sunucuda `POST` isteğiyle oturum yazmak | `Session.setSession(key, value, duration: ...)` |
| Sunucuda oturumu kapatmak | `Session.removeSession(key)` |
| Tarayıcıda kalıcı veri saklamak | `TutisellaDB` içinde `add` ve `get` |
| Kutudaki tüm verileri almak veya silmek | `getBox`, `removeBox`, `clear` |