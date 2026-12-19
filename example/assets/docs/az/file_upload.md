# Fayl Yükləmə

Bir istifadəçinin cihazından şəkil, sənəd və ya başqa bir fayl alıb serverdə saxlamaq təhlükəsizlik baxımından diqqət tələb edir. Fayl ölçüsü, uzantısı, kimlərin yükləyə biləcəyi və kimlərin endirə biləcəyi mütləq yoxlanılmalıdır.

Tutisella! fayl yükləmə prosesini iki hissəyə ayırır.

| Hissə | Harada işləyir? | Nə edir? |
|---|---|---|
| `FileUpload` | Server | Qaydaları tətbiq edir, səlahiyyətləri yoxlayır və faylları diskdə saxlayır. |
| `pickFile()` | Müştəri (brauzer) | İstifadəçiyə fayl seçdirir, serverə yükləyir və fayl ünvanını qaytarır. |

> Faylı serverə göndərmədən yalnız brauzer yaddaşında oxumaq istəsən, [Seçicilər](/docs/pickers) bölməsindəki `showFilePicker`, `showFilesPicker` və `showImagePicker` funksiyalarından istifadə et.

## 1. Serverdə FileUpload quraşdırılması

Fayl yükləməni aktivləşdirmək üçün `Tutisella().init()` daxilinə bir `FileUpload` obyekti verməlisən.

```dart
import 'package:tutisella/tutisella.dart';

void main(List<String> arguments) {
  final uploads = FileUpload(
    directory: '.uploads',
    allowedExtensions: ['png', 'jpg', 'jpeg', 'webp'],
    maxFileSize: 5 * 1024 * 1024,
    onAuthorize: (request) {
      return true;
    },
    onApprove: (request, file) {
      return UploadApproval(
        access: .public,
        data: {'uploadedBy': 'guest'},
      );
    },
  );

  Tutisella().init(
    pages,
    fileUpload: uploads,
  );
}
```

Server işə düşdükdə `uploads` avtomatik olaraq hazırlanır, yükləmə üçün `POST /_tutisella/upload` ünvanını və endirmə üçün `GET /_tutisella/files/<id>` ünvanını açır.

> `FileUpload` yalnız server kodunda (`main`) olmalıdır. Səhifələrin və hadisələrin yazıldığı müştəri koduna qoyulmamalıdır.

### FileUpload parametrləri

| Parametr | Standart | İzah |
|---|---|---|
| `onAuthorize` | məcburi | Sorğu gələn kimi yükləməyə icazə verilib-verilməyəcəyini müəyyən edir. |
| `onApprove` | məcburi | Fayl müvəqqəti oxunduqdan sonra daimi qeydi təsdiqləyir və ya rədd edir. |
| `onAccess` | `null` | Şərti (`conditional`) fayllara endirmə icazəsi yoxlaması. |
| `directory` | `'.uploads'` | Faylların saxlanacağı qovluq. |
| `origin` | `null` | Gözlənilən mənbə ünvanı (`https://ornek.com`). Boşdursa, sorğudakı mənbə istifadə olunur. |
| `maxFileSize` | 20 MB | Tək bir faylın maksimum bayt ölçüsü. |
| `maxTotalSize` | 1 GB | Bütün yüklənən faylların ümumi bayt limiti. |
| `maxFiles` | `10000` | Saxlanıla biləcək maksimum fayl sayı. |
| `maxConcurrentUploads` | `4` | Eyni anda emal edilə biləcək maksimum yükləmə sayı. |
| `uploadTimeout` | 120 saniyə | Yükləmə sorğusu üçün vaxt aşımı müddəti. |
| `allowedExtensions` | `[]` | İcazə verilən uzantılar. Boşdursa, əngəllənməyən bütün uzantılar qəbul edilir. |
| `blockedExtensions` | `FileRules.defaultBlocked` | Qadağan edilmiş uzantılar siyahısı. |

`directory` yolu `assets` və ya açıq fayl qovluqlarının daxilində və ya üstündə ola bilməz. Toqquşma varsa, server işə düşmür.

## 2. Üç mərhələli təhlükəsizlik axını

Hər yükləmə və giriş üç yoxlamadan keçir.

### 1) onAuthorize

Brauzer yükləmə sorğusunu göndərdiyi anda, fayl gövdəsi oxunmazdan əvvəl işləyir. Sessiya, kuki və ya başlıq yoxlamasını burada edə bilərsən. `false` qaytarsan, sorğu `403` ilə dərhal rədd edilir.

```dart
onAuthorize: (request) {
  final token = request.headers['authorization'];
  return token != null && token.isNotEmpty;
},
```

### 2) onApprove

Fayl müvəqqəti sahəyə alındıqdan sonra işləyir. Sənə bir `UploadCandidate` obyekti gəlir.

| Üzv | Növ | İzah |
|---|---|---|
| `name` | `String` | Fayl adı. |
| `size` | `int` | Bayt ilə fayl ölçüsü. |
| `mimeType` | `String` | Fayl məzmunundan aşkarlanan növ. |
| `extension` | `String` | Kiçik hərfli uzantı. |
| `read()` | `Stream<List<int>>` | Faylın məzmununu axın kimi oxuyur. |

Təsdiqləmək üçün `UploadApproval`, rədd etmək üçün `null` qaytar.

```dart
onApprove: (request, file) {
  if (!file.mimeType.startsWith('image/')) {
    return null;
  }
  return UploadApproval(
    access: .conditional,
    data: {'originalName': file.name},
  );
},
```

`UploadApproval` daxilindəki `data` xəritəsi faylın yanında üst məlumat kimi saxlanılır.

### 3) onAccess

Bir fayl endirilərkən və ya göstərilərkən giriş yoxlaması aparır.

`UploadApproval` iki giriş rejimi təqdim edir:

| Giriş | Davranış |
|---|---|
| `FileAccess.public` | Fayl ünvanını bilən hər kəs fayla daxil ola bilər. |
| `FileAccess.conditional` | Standart rejimdir. Endirmə zamanı `onAccess` çağırılır. |

> `UploadApproval` standart olaraq `FileAccess.conditional` istifadə edir. Faylın birbaşa hər kəsə açıq olmasını istəyirsənsə `access: .public` qeyd et, əks halda mütləq `onAccess` təyin et. `onAccess` təyin edilməzsə, şərti fayllara giriş rədd edilir.

```dart
onAccess: (request, file) {
  return file.data['owner'] == 'ali';
},
```

## 3. Fayl qaydaları (FileRules)

`FileRules`, fayl adları və uzantıları üçün daxili qoruma təmin edir.

- `FileRules.defaultBlocked` siyahısı icra olunan və paket fayllarını (`exe`, `apk`, `msi`, `bat`, `sh`, `ps1`, `jar`, `dll` və s.) standart olaraq əngəlləyir.
- Fayl adı boş ola bilməz, 200 simvolu keçə bilməz, nöqtə ilə bitə bilməz və `/` və ya `\` daxil edə bilməz.
- Tutisella! fayl məzmununun ilk baytlarını yoxlayaraq gizlədilmiş icra olunan faylları da rədd edir.
- Şəkillərdə (`png`, `jpeg`, `gif`, `webp`) əsl məzmun növünü fayl baytlarından özü müəyyən edir.

## 4. Müştəridə pickFile() istifadəsi

İstifadəçinin brauzerdən fayl seçib serverə göndərməsi üçün `pickFile()` çağırılır.

```dart
String? uploadedUrl;

Page(
  path: '/',
  builder: (data) => [
    .column(
      gap: .px(12),
      contents: [
        .button(
          text: 'Görsel Yükle',
          onClick: (details) async {
            final url = await pickFile(
              allowedExtensions: ['png', 'jpg', 'webp'],
              maxFileSize: 5 * 1024 * 1024,
            );
            if (url == null) {
              showErrorToast('Dosya yüklenemedi.');
              return;
            }
            uploadedUrl = url;
            setState();
          },
        ),
        if (uploadedUrl != null)
          .image(uploadedUrl!, width: 240),
      ],
    ),
  ],
)
```

Yükləmə uğurlu olduqda `pickFile()`, `/_tutisella/files/<32-karakter-kimlik>` formatında bir ünvan qaytarır. İstifadəçi seçimi ləğv edərsə, qaydaya uyğun gəlməzsə və ya server rədd edərsə `null` qayıdır.

### pickFile parametrləri

| Parametr | Standart | İzah |
|---|---|---|
| `allowedExtensions` | `[]` | Fayl seçicidə icazə verilən uzantılar. |
| `blockedExtensions` | `FileRules.defaultBlocked` | Seçilə bilməyəcək uzantılar. |
| `maxFileSize` | `null` | Müştəri tərəfi maksimum bayt limiti. |
| `timeout` | 150 saniyə | Yükləmə sorğusu vaxt aşımı müddəti. |

Müştəri tərəfindəki `allowedExtensions` və `maxFileSize` yoxlamaları istifadəçiyə sürətli əks-əlaqə təmin edir. Əsl təhlükəsizlik sərhədi həmişə serverdəki `FileUpload` ayarlarıdır.

## 5. Serverdə yüklənmiş faylları idarə etmək

`FileUpload` obyekti vasitəsilə serverdə qeydiyyata alınmış faylları oxuya, yarada və ya silə bilərsən.

```dart
final file = uploads.get(url);
if (file != null) {
  print('${file.name} - ${file.size} bayt');
}
```

### UploadedFile xüsusiyyətləri

| Üzv | Növ | İzah |
|---|---|---|
| `id` | `String` | 32 simvollu unikal identifikator. |
| `url` | `String` | `/_tutisella/files/<id>` giriş ünvanı. |
| `name` | `String` | Orijinal fayl adı. |
| `extension` | `String` | Kiçik hərfli uzantı. |
| `size` | `int` | Bayt ilə ölçü. |
| `mimeType` | `String` | Təsdiqlənmiş məzmun növü. |
| `createdAt` | `DateTime` | Yüklənmə vaxtı. |
| `access` | `FileAccess` | Giriş növü (`public` və ya `conditional`). |
| `data` | `Map<String, dynamic>` | `onApprove` daxilində saxlanılan üst məlumatlar. |

### İdarəetmə metodları

Bir çox metod həm tək `id`, həm də tam `url` (`/ _tutisella/files/<id>`) qəbul edir.

| Metod | İzah |
|---|---|
| `get(idOrUrl)` | Qeydiyyatlı `UploadedFile` məlumatını qaytarır. |
| `getAll()` | Bütün faylların siyahısını qaytarır. |
| `exists(idOrUrl)` | Faylın mövcud olub-olmadığını yoxlayır. |
| `getSize(idOrUrl)` | Tək faylın bayt ölçüsünü verir. |
| `getTotalSize()` | Ümumi istifadə olunan sahəni bayt ilə verir. |
| `getCount()` | Qeydiyyatlı fayl sayını verir. |
| `openRead(idOrUrl)` | Fayl məzmununu `Stream<List<int>>` kimi açır. |
| `create(name:, bytes:, approval:)` | Server daxilindən birbaşa yeni fayl saxlayır. |
| `remove(idOrUrl)` | Faylı diskdən və qeydlərdən silir. |
| `removeWhere(condition)` | Şərtə uyğun faylları silir, silinən sayı qaytarır. |
| `removeAll()` | Bütün yüklənmiş faylları silir. |

Məsələn, 30 gündən köhnə faylları təmizləmək üçün:

```dart
final sinir = DateTime.now().subtract(Duration(days: 30));
await uploads.removeWhere((file) => file.createdAt.isBefore(sinir));
```

## 6. Tez-tez edilən səhvlər

**Fayl yükləndi, amma şəklə və ya ünvana keçdikdə `403` alıram.**
`UploadApproval()` standart olaraq `access: .conditional` istifadə edir. Faylın hər kəsə açıq olmasını istəyirsənsə `access: .public` ver, məhdud olacaqsa `FileUpload` daxilinə `onAccess` təyin et.

**`pickFile()` ilə fayl seçdim, amma `null` qayıtdı.**
Səbəblərindən biri ola bilər:
- İstifadəçi fayl pəncərəsini ləğv edib.
- Uzantı `allowedExtensions` xaricindədir və ya `blockedExtensions` daxilindədir.
- Ölçü `maxFileSize` limitini keçib.
- Serverdə `fileUpload` təyin edilməyib və ya `onAuthorize` / `onApprove` rədd edib.

**Eyni anda həm `allowedExtensions`, həm `blockedExtensions` verdim, seçici açılmadı.**
İcazə verdiyin bütün uzantılar eyni zamanda əngəllənmiş siyahıdadırsa, seçiləcək növ qalmır və `pickFile()` dərhal `null` qaytarır.

**`.uploads` qovluğunu `assets/` daxilinə qoydum, server işə düşmədi.**
Təhlükəsizlik səbəbilə yükləmə qovluğu hər kəsə açıq `assets` qovluğu ilə toqquşa bilməz. `.uploads` kimi ayrı bir qovluq adı istifadə et.

## Xülasə

| Ehtiyac | İstifadə et |
|---|---|
| Serverdə yükləmə sistemini açmaq | `Tutisella().init(pages, fileUpload: FileUpload(...))` |
| Kimlərin yükləyə biləcəyini müəyyən etmək | `onAuthorize` |
| Faylı yoxlayıb giriş növünü seçmək | `onApprove` və `UploadApproval` |
| Şərti endirmə səlahiyyəti vermək | `onAccess` |
| Brauzerdən fayl seçib yükləmək | `pickFile()` |
| Yalnız brauzerdə fayl oxumaq | `showFilePicker()`, `showImagePicker()` |
| Qeydiyyatlı faylları oxumaq və ya silmək | `get`, `openRead`, `remove`, `removeWhere` |