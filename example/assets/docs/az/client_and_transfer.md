# JSON Sorğuları və Xəta İdarəetməsi

Hər qarşılıqlı əlaqə üçün səhifəni yenidən yükləmək və ya tamamilə yeni bir `Page` qaytarmaq lazım deyil. Bir formanı arxa planda göndərmək, bəyənmə əlavə etmək, axtarış nəticələrini çəkmək və ya hesab açmaq üçün müştəridən serverə birbaşa JSON məlumatı göndərib cavab ala bilərsən.

Tutisella!, bunun üçün brauzerdə `Client.send`, serverdə isə `Server.read` və `Server.reply` strukturlarını təqdim edir.

## 1. Müştəridən sorğu göndərmək (`Client.send`)

`Client.send`, brauzerdən öz serverinə təhlükəsiz şəkildə JSON `POST` sorğusu göndərir və serverin qaytardığı JSON obyektini oxuyur.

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

### Parametrlər

| Parametr | Növ | Standart | Təsvir |
|---|---|---|---|
| `path` | `String` | Məcburi | `/` ilə başlayan eyni mənşəli server yolu. |
| `data` | `Map<String, dynamic>` | Məcburi | JSON olaraq göndəriləcək məlumat xəritəsi. |
| `timeout` | `Duration` | `20 saniyə` | Sorğu göstərilən müddətdə bitməzsə ləğv edilir (`408`). |
| `maxBytes` | `int` | `1048576` (1 MB) | Göndərilən JSON gövdəsinin maksimum bayt ölçüsü. |

> `Client.send` xarici ünvanlara (`https://...` və ya `//...`) sorğu göndərilməsinə icazə vermir və göndərdiyi sorğuya avtomatik olaraq `X-Tutisella-Request: 1` başlığını əlavə edir.

## 2. Serverdə sorğunu oxumaq və cavablandırmaq

Serverdəki `handle` daxilində gələn JSON gövdəsini oxumaq üçün `Server.read(request)`, JSON cavabı qaytarmaq üçün isə `Server.reply(...)` istifadə olunur.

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

### `Server.read` nələri avtomatik yoxlayır?

`Server.read` çağırıldıqda yalnız gövdəni oxumaqla kifayətlənmir, əsas təhlükəsizlik və format yoxlamalarını da özü edir:

- Sorğu metodunun `POST` olmasını gözləyir (deyilsə `405`).
- `X-Tutisella-Request: 1` başlığını və `same-origin` mənşəyini təsdiqləyir (uyğun gəlməzsə `403`).
- `Content-Type` başlığının `application/json` olmasını tələb edir (deyilsə `415`).
- Gövdə ölçüsünün `maxBytes` həddini və oxuma müddətinin `timeout` həddini aşmasının qarşısını alır (`413` və `408`).
- JSON gövdəsinin `Map<String, dynamic>` obyekti olmasını məcburi edir (əks halda `400`).

Əgər bu qaydalardan biri pozularsa, `Server.read` `null` qaytarır və `handle` çıxışı zamanı Tutisella! müvafiq HTTP status kodu ilə `{"error": "..."}` JSON cavabını avtomatik olaraq göndərir.

### `Server.read` və `Server.reply` parametrləri

| Metod | Parametr | Standart | Təsvir |
|---|---|---|---|
| `Server.read` | `maxBytes` | `1048576` (1 MB) | Qəbul edilən ən böyük JSON gövdəsi. |
| `Server.read` | `timeout` | `10 saniyə` | Axın oxuma vaxt aşımı. |
| `Server.read` | `allowedOrigin` | `null` | İstənilərsə xüsusi bir mənşə ünvanı yoxlaması. |
| `Server.reply` | `data` | Məcburi | Cavab gövdəsinə yazılacaq JSON xəritəsi. |
| `Server.reply` | `statusCode` | `200` | HTTP status kodu. |

## 3. Xətaları dönüş dəyərləri ilə idarə etmək

Xidmət funksiyası uğursuzluq zamanı `null` qaytara bilər. Çağıran funksiya nəticəni yoxlayaraq xəta mesajını və HTTP status kodunu `Server.reply` ilə qaytarır; `return` əməliyyatın davam etməsinin qarşısını alır.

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

Bu nümunədə `handleUser`, `init()` çağırışına `handle: handleUser` olaraq verilir. `/api/user` sorğusunda `id` boşdursa `400` status kodu ilə xəta mesajı qayıdır. Digər yollar üçün qayıdan `null` normal yönləndirməni davam etdirir. Beləliklə, tətbiq xətalarını istisna atmadan açıq şəkildə idarə edə bilərsən.

## 4. `Client.send` xəta qaytardıqda nə baş verir?

Server `2xx` xaricində bir HTTP kodu qaytararsa və ya şəbəkə bağlantısı kəsilərsə, `Client.send` xəta atmır, müştəri konsoluna `[STATUS] mesaj` formatında xəta jurnalı yazır və `null` qaytarır. Bunun sayəsində `if (res == null)` yoxlaması ilə istifadəçiyə təhlükəsiz bir bildiriş göstərə bilərsən.

## 5. Server və müştəri

`Client.send` yalnız brauzerdə mənalıdır; serverdə çağırılarsa xəbərdarlıq verir və `null` qaytarır. `Server.read` və `Server.reply` isə yalnız `handle` daxilində server tərəfində istifadə edilə bilər.

Əgər bir `X-Tutisella-Request: 1` sorğusu heç bir `handle` budağı tərəfindən qarşılanmazsa və `null` qayıdarsa, server avtomatik olaraq `404` status kodu ilə `{"error": "İşlem bulunamadı."}` JSON cavabı qaytarır.

## Xülasə

| Ehtiyac | İstifadə et |
|---|---|
| Brauzerdən serverə JSON göndərmək | `await Client.send('/api/yol', {...})` |
| Serverdə JSON gövdəsi oxumaq | `await Server.read(request)` |
| Serverdən JSON cavabı qaytarmaq | `Server.reply({...}, statusCode: 200)` |
| Əməliyyat daxilindən HTTP xətalı çıxış etmək | `return Server.reply({'error': 'Kullanıcı kimliği gerekli.'}, statusCode: 400);` |
