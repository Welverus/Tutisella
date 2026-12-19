# Təhlükəsizlik və İzolyasiya

Həm server, həm də müştəri kodunu eyni layihədə Dart ilə yazmağın ən böyük riski serverə aid gizli açarların, verilənlər bazası drayverlərinin və ya administrator məntiqinin müştərinin JavaScript faylına daxil olmasıdır.

Tutisella! bu sızmanı təsadüfə buraxmır. Tətbiq başlamazdan əvvəl bütün asılılıq ağacını statik olaraq təhlil edir və təhlükəli kəsişmə aşkar etdikdə kompilyasiyanı dayandırır.

## 1. Asılılıqların yoxlanması necə işləyir?

`Tutisella().init(...)` çağırıldıqda kompilyator iki ayrı asılılıq ağacı qurur:

1. **Server ağacı:** Əsas giriş faylından (`main`) başlayaraq `app.dart` xaricindəki bütün server importlarını yoxlayır.
2. **Müştəri ağacı:** Brauzer üçün kompilyasiya ediləcək `app.dart` faylından və onun bütün importlarından əlçatan olan faylları yoxlayır.

Bu iki ağacda ortaq fayl varsa və ya müştəri tərəfində qadağan edilmiş Dart kitabxanasından istifadə olunursa, konsolda `[SECURITY]` xətası görünür və server işə salınmır.

### Müştəri tərəfində qadağan edilmiş əsas kitabxanalar

Brauzer mühitində işləyə bilməyən və ya təhlükəsizlik sərhədini aşan SDK kitabxanaları bloklanır:

- `dart:io` (fayl sistemi, soketlər, mühit dəyişənləri)
- `dart:isolate` və `dart:ffi`
- `shelf`, `shelf_static` və yalnız server üçün yazılmış verilənlər bazası drayverləri

```text
SERVER: bin/my_app.dart -> bin/server/db.dart
CLIENT: bin/app.dart -> bin/server/db.dart
[SECURITY] Çakışan dosya: .../bin/server/db.dart
[SECURITY] Güvenlik denetimi başarısız. Derleme iptal edildi.
```

## 2. Toqquşan fayllar və `sharedFiles`

Bəzi hallarda həm server, həm də müştəri eyni sadə məlumat faylından (məsələn, dəstəklənən dil kodlarının siyahısı və ya sabit `enum` faylı) istifadə etməli ola bilər.

Belə bir fayl hər iki tərəfdə import edilərsə, təhlükəsizlik yoxlaması standart olaraq bunu rədd edir. Faylın həqiqətən təhlükəsiz ortaq resurs olduğunu bildirmək üçün `sharedFiles` parametrindən istifadə edə bilərsən.

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'constants/langs.dart',
  ],
);
```

`sharedFiles` daxilində yazılan fayl yolu giriş faylına nəzərən müəyyən edilir.

> `sharedFiles` siyahısına yalnız sadə sabitlər, modellər və ya köməkçi siniflər əlavə et. Tərkibində `dart:io` olan və ya gizli məlumat saxlayan heç bir faylı bu siyahıya daxil etmə.

Bundan əlavə, kompilyasiya zamanı təhlil edilmiş faylların diskdə dəyişdirilmədiyi `verifyUnchanged` addımı ilə yenidən yoxlanır; kompilyasiya zamanı fayl yolu və ya məzmunu dəyişərsə, əməliyyat ləğv edilir.

## 3. Fayl sistemi və yol təhlükəsizliyi

### `Assets.readFile` qoruması

`Assets.readFile` və `Assets.readJson` yalnız layihənin kök qovluğundakı `assets/` qovluğunun daxilindəki faylları oxuya bilər.

- `..`, `.`, `\` və ya `:` simvolları olan yollar dərhal rədd edilir.
- Serverdə simvolik keçidlər həll edildikdən sonra həqiqi fayl yolunun `assets/` qovluğunda qalıb-qalmadığı yenidən yoxlanır.

### `FileUpload` qoruması

İstifadəçidən fayl qəbul edərkən təhlükəli icra edilə bilən fayllar standart olaraq bloklanır (`apk`, `exe`, `sh`, `bat`, `dll`, `jar` və oxşar uzantılar).

Bundan əlavə, yükləmə qovluğunun `assets/`, `bin/` və ya `build/` kimi açıq və ya həssas qovluqlarla toqquşmasına icazə verilmir; toqquşma varsa, server başlamır.

## 4. Şəbəkə, sessiya və inyeksiya qorumaları

Tutisella! geniş yayılmış veb hücumlarına qarşı standart qoruma tədbirləri ilə gəlir:

| Qat | Tətbiq edilən qoruma |
|---|---|
| `Session` | `HttpOnly`, `SameSite=Lax`, istehsal mühitində `Secure` və `__Host-tutisella-` prefiksi. |
| `Client.send` və `Server.read` | `same-origin` tələbi, `X-Tutisella-Request: 1` yoxlaması, ölçü və vaxt məhdudiyyətləri. |
| HTML və `Import` | Xüsusi HTML simvollarının ekranlaşdırılması (`HtmlEscape`) və CSS mətninin təhlükəsiz kodlaşdırılması. |
| Jurnal yazılarının sürət məhdudiyyəti | `/_tutisella/log` son nöqtəsi hər brauzer üçün saniyədəki jurnal yazılarının sayını məhdudlaşdırır. |

## 5. Tez-tez edilən səhvlər

**`[SECURITY] İstemcide yasak kütüphane: dart:io` xətasını alıram.**
`app.dart` və ya onun import etdiyi səhifə/sxem faylı birbaşa və ya dolayı yolla `dart:io` istifadə edir. Konsolda göstərilən import zəncirini izləyərək server kodunu `server/` qovluğuna köçür.

**`[SECURITY] Çakışan dosya` xətasını aldım, amma faylda server kodu yoxdur.**
Hər iki tərəfin istifadə etdiyi sabitlər faylın varsa, onu `Tutisella().init(..., sharedFiles: ['dosya_yolu.dart'])` siyahısına əlavə et.

**Gizli API açarımı `app.dart` daxilində `if (!Page.info.isBrowser)` şərtinin içinə yazsam, gizlənərmi?**
Xeyr. `app.dart` daxilindəki bütün kodlar `main.js` faylına kompilyasiya edilir və brauzeri açan hər kəs tərəfindən oxuna bilər. Gizli açarları yalnız `my_app.dart` və `server/` qovluğunda saxla.

**Yükləmə qovluğu kimi `assets/uploads` verdim, amma server açılmadı.**
`assets/` xaricdən birbaşa əlçatan olan statik qovluqdur. Yüklənmiş istifadəçi fayllarını qorumaq üçün layihənin kökündə `uploads` kimi ayrı qovluq müəyyən et.

## Xülasə

| Ehtiyac | Həll |
|---|---|
| Server və müştəri kodunu ayırmaq | Server kodunu `server/`, interfeysi `app/` daxilində saxlamaq |
| Təhlükəsiz ortaq sabitləri paylaşmaq | `Tutisella().init(..., sharedFiles: ['...'])` |
| Gizli açarları qorumaq | Yalnız `handle` və ya server servislərində istifadə etmək |
| Yükləmə təhlükəsizliyini təmin etmək | `FileUpload` ilə ayrı yükləmə qovluğu və uzantı qaydaları təyin etmək |
| JSON son nöqtələrini qorumaq | `Client.send` və `Server.read` istifadə etmək |
