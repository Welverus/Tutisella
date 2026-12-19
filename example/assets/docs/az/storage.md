# Sessiya və Saxlama

Dəyişənlərdə saxlanılan məlumatlar səhifə tam yeniləndikdə itir. İstifadəçi giriş vəziyyətini qorumaq, alış-veriş səbətini saxlamaq və ya tema seçimini yadda saxlamaq üçün daimi yaddaşa ehtiyacın var.

Tutisella! bunun üçün iki ayrı sistem təqdim edir.

| Sistem | Harada işləyir? | Nə üçün istifadə olunur? |
|---|---|---|
| `Session` | Server | Giriş məlumatı, sessiya açarı və istifadəçiyə məxsus təhlükəsiz məlumatlar. |
| `TutisellaDB` | Müştəri (brauzer) | Seçimlər, keş, qaralamalar və brauzerdə qalmalı olan məlumatlar. |

## 1. Server tərəfində Session

`Session` HTTP kukiləri (`Cookie`) üzərindən işləyir. Məlumatlar `HttpOnly` və `SameSite=Lax` qorumaları ilə saxlanılır; yəni brauzerdəki JavaScript kodu bu dəyərlərə daxil ola bilmir.

### Əsas əməliyyatlar

```dart
Session.setSession('user', 'ali', duration: Duration(days: 7));
final user = Session.getSession('user');
Session.removeSession('user');
```

| Metod | Qaytarılan dəyər | İzah |
|---|---|---|
| `Session.isAvailable` | `bool` | Hazırda etibarlı bir server sorğusu içindəyikmi? |
| `Session.getSession(key)` | `String?` | Sessiya dəyərini oxuyur. Yoxdursa `null` qaytarır. |
| `Session.setSession(key, value, {duration})` | `bool` | Sessiya dəyərini yazır. Uğurludursa `true` qaytarır. |
| `Session.removeSession(key)` | `bool` | Sessiya dəyərini silir. Uğurludursa `true` qaytarır. |

`duration` verilməzsə, sessiya istifadəçi brauzeri bağlayana qədər etibarlı olur. Verilərsə, ən azı 1 saniyə olmalıdır.

### Vacib təhlükəsizlik qaydaları

`Session` yanlış istifadənin qarşısını almaq üçün sərt qaydalar tətbiq edir.

- **Yazma və silmə yalnız `POST`, `PUT`, `PATCH`, `DELETE` sorğularında işləyir.** Səhifə açılışı kimi `GET` sorğularında `setSession` və ya `removeSession` çağırsan, əməliyyat rədd edilir və `false` qaytarır.
- **Oxuma (`getSession`) bütün sorğularda işləyir.** Bir səhifə sorğusu zamanı `handle` daxilində `getSession` çağırıb nəticəni `Server.getPage(..., data: ...)` ilə səhifəyə ötürə bilərsən.
- **Eyni mənbə yoxlaması aparılır.** Başqa bir saytdan gələn sorğuların sessiyanı dəyişdirməsinə icazə verilmir.
- **Açar qaydaları:** Açar yalnız hərf, rəqəm, `_` və `-` simvollarından ibarət ola bilər və uzunluğu 1 ilə 100 simvol arasında olmalıdır.
- **Ölçü limiti:** Yaranan kuki ən çox 4096 bayt ola bilər. Böyük məlumatları kukidə deyil, server verilənlər bazasında saxla, kukidə yalnız bir sessiya açarı saxla.
- **İstehsal mühiti:** `isDebugMode: false` olduqda kukilər `Secure` və `__Host-tutisella-` ön şəkilçisi ilə göndərilir (HTTPS bağlantısında etibarlıdır). İnkişaf rejimində (`isDebugMode: true`) yerli `http://localhost` üzərində işləyə bilməsi üçün `Secure` tələbi ləğv edilir.

### Nümunə: Giriş axını

Serverdə `handle` daxilində sessiya açma, oxuma və bağlama nümunəsi:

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

`setSession` və `removeSession` nəticələri yoxlanılır. Əməliyyat rədd edilərsə `403` və `ok: false` qaytarılır; uğurlu cavab yalnız əməliyyat `true` qaytardıqda göndərilir.

Müştəridə isə giriş düyməsindən serverə `Client.send` ilə `POST` sorğusu göndərilir.

```dart
.button(
  text: 'Daxil Ol',
  onClick: (details) async {
    final result = await Client.send('/api/login', {
      'user': 'ali',
      'pass': '1234',
    });
    if (result != null && result['ok'] == true) {
      await Navigator.goPage('/profile');
    } else {
      showErrorToast('Giriş uğursuz oldu.');
    }
  },
)
```

> `Session` istifadə edilən cavabların keş başlığı avtomatik olaraq `private, no-store` edilir. Beləliklə, bir istifadəçinin şəxsi səhifəsi başqa birinə keşdən təqdim edilmir.

> Təhlükəsizlik yoxlamasını həmişə serverdə apar. Kuki dəyərini yalnız kimlik doğrulama mexanizminlə birlikdə mənalı saxla.

## 2. Brauzer tərəfində TutisellaDB

`TutisellaDB` brauzerin daxili `IndexedDB` verilənlər bazası üzərində işləyən daimi saxlama alətidir. Səhifə yenilənsə və ya brauzer bağlanıb açılsa belə, məlumatlar istifadəçinin cihazında qalır.

### Başlatma və qutu məntiqi

Məlumatlar iki qatda təşkil olunur: `box` (qutu) və `tag` (etiket).

```dart
final db = TutisellaDB('my_app');
```

Verilənlər bazası adı verilməzsə, susmaya görə `'default'` istifadə olunur. Bütün əməliyyatlar asinxron olduğu üçün `await` ilə gözlənilir.

### Məlumat yazma və oxuma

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

`value` olaraq JSON-a çevrilə bilən bütün əsas tipləri (`String`, `int`, `double`, `bool`, `List`, `Map`) saxlaya bilərsən. Eyni `box` və `tag` ilə yenidən `add` çağırsan, köhnə dəyərin üzərinə yazılacaq.

### Bütün metodlar

| Metod | Qaytarılan dəyər | İzah |
|---|---|---|
| `add(box:, tag:, value:)` | `Future<void>` | Qeyd əlavə edir və ya yeniləyir. |
| `get(box:, tag:)` | `Future<dynamic>` | Tək bir qeydi oxuyur. Yoxdursa `null` qaytarır. |
| `getBox(box:)` | `Future<Map<String, dynamic>>` | Qutudakı bütün etiketləri və dəyərləri qaytarır. |
| `contains(box:, tag:)` | `Future<bool>` | Müəyyən bir etiketin qutuda olub-olmadığını yoxlayır. |
| `existsBox(box:)` | `Future<bool>` | Qutuda ən azı bir qeydin olub-olmadığını yoxlayır. |
| `remove(box:, tag:)` | `Future<void>` | Qutudan tək bir qeydi silir. |
| `removeBox(box:)` | `Future<void>` | Bir qutunun hamısını silir. |
| `clear()` | `Future<void>` | Verilənlər bazasındakı bütün məlumatları təmizləyir. |

### Nümunə: Tema seçimini yadda saxlamaq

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
        .p('Aktiv görünüş: $activeMode'),
        .button(
          text: 'Görünüşü Dəyişdir',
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

## 3. Server və müştəri ayrımı

İki sistem bir-birinin əksi olan mühitlərdə işləyir.

| Çağırış | Serverdə | Müştəridə |
|---|---|---|
| `Session` oxuma | Kukidən oxuyur. | `null` qaytarır. |
| `Session` yazma və ya silmə | `POST/PUT/PATCH/DELETE` sorğusunda yazır. | Xəbərdarlıq jurnalı yazır, `false` qaytarır. |
| `TutisellaDB` metodları | Xəbərdarlıq jurnalı yazır, boş dəyər qaytarır. | Brauzer `IndexedDB` üzərində işləyir. |

Buna görə `Session` çağırışlarını `handle` (və ya serverə məxsus kod) daxilində, `TutisellaDB` çağırışlarını isə hadisə funksiyalarında və ya `pageStarted` daxilində istifadə et.

## 4. Tez-tez edilən səhvlər

**`handle` daxilində `Session.setSession` çağırdım, amma brauzerə yazılmadı.**
Səhifə gəzintisi kimi bir `GET` sorğusu daxilində yazmağa çalışmış ola bilərsən. Yazma və silməyə yalnız `POST`, `PUT`, `PATCH` və ya `DELETE` sorğularında icazə verilir. Brauzerdən `Client.send(...)` ilə `POST` sorğusu göndərib serverdə yaz.

**Brauzerdə `Session.getSession` həmişə `null` qaytarır.**
`Session` kukiləri `HttpOnly` olaraq işarələnir və brauzer koduna qapalıdır. Dəyəri serverdə oxuyub səhifə məlumatı (`data`) və ya `Server.reply` vasitəsilə müştəriyə göndər.

**`TutisellaDB` ilə bir dəyər saxladım, amma səhifə açılarkən görünmür.**
`builder` ilk dəfə serverdə işləyərkən brauzer verilənlər bazasına daxil ola bilmir. Saxlanılmış məlumatı `pageStarted` daxilində oxuyub ardınca `setState()` ilə interfeysi yenilə.

**`TutisellaDB` daxilinə xüsusi bir Dart sinfi verdim, xəta aldım.**
Dəyərlər JSON olaraq saxlanılır. Öz sinfini saxlamazdan əvvəl `Map<String, dynamic>` formatına çevir.

**`duration: Duration.zero` verdim, sessiya silinmədi.**
`setSession` daxilində müddət ən azı 1 saniyə olmalıdır. Sessiyanı silmək üçün `Session.removeSession('açar')` istifadə et.

## Xülasə

| Ehtiyac | İstifadə et |
|---|---|
| Serverdə sessiya oxumaq | `Session.getSession(key)` |
| Serverdə `POST` sorğusu ilə sessiya yazmaq | `Session.setSession(key, value, duration: ...)` |
| Serverdə sessiyanı bağlamaq | `Session.removeSession(key)` |
| Brauzerdə daimi məlumat saxlamaq | `TutisellaDB` daxilində `add` və `get` |
| Qutudakı bütün məlumatları almaq və ya silmək | `getBox`, `removeBox`, `clear` |