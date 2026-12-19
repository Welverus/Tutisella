# Dosya Yükleme

Bir kullanıcının cihazından görsel, belge veya başka bir dosya alıp sunucuda saklamak güvenlik açısından dikkat ister. Dosya boyutu, uzantısı, kimlerin yükleyebileceği ve kimlerin indirebileceği mutlaka kontrol edilmelidir.

Tutisella! dosya yükleme sürecini iki parçaya ayırır.

| Parça | Nerede çalışır? | Ne yapar? |
|---|---|---|
| `FileUpload` | Sunucu | Kuralları uygular, yetkileri denetler ve dosyaları diskte saklar. |
| `pickFile()` | İstemci (tarayıcı) | Kullanıcıya dosya seçtirir, sunucuya yükler ve dosya adresini döndürür. |

> Dosyayı sunucuya göndermeden yalnızca tarayıcı belleğinde okumak istersen [Seçiciler](/docs/pickers) bölümündeki `showFilePicker`, `showFilesPicker` ve `showImagePicker` fonksiyonlarını kullan.

## 1. Sunucuda FileUpload kurulumu

Dosya yüklemeyi etkinleştirmek için `Tutisella().init()` içine bir `FileUpload` nesnesi vermen gerekir.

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

Sunucu başladığında `uploads` otomatik olarak hazırlanır, `POST /_tutisella/upload` adresini yükleme için ve `GET /_tutisella/files/<id>` adresini indirme için açar.

> `FileUpload` yalnızca sunucu kodunda (`main`) bulunmalıdır. Sayfaların ve olayların yazıldığı istemci koduna konmamalıdır.

### FileUpload parametreleri

| Parametre | Varsayılan | Açıklama |
|---|---|---|
| `onAuthorize` | zorunlu | İstek gelir gelmez yüklemeye izin verilip verilmeyeceğini belirler. |
| `onApprove` | zorunlu | Dosya geçici olarak okunduktan sonra kalıcı kaydı onaylar veya reddeder. |
| `onAccess` | `null` | Koşullu (`conditional`) dosyalara indirme izni kontrolü. |
| `directory` | `'.uploads'` | Dosyaların saklanacağı klasör. |
| `origin` | `null` | Beklenen köken adresi (`https://ornek.com`). Boşsa istekteki köken kullanılır. |
| `maxFileSize` | 20 MB | Tek bir dosyanın azami bayt boyutu. |
| `maxTotalSize` | 1 GB | Tüm yüklenen dosyaların toplam bayt sınırı. |
| `maxFiles` | `10000` | En fazla saklanabilecek dosya sayısı. |
| `maxConcurrentUploads` | `4` | Aynı anda işlenebilecek en fazla yükleme sayısı. |
| `uploadTimeout` | 120 saniye | Yükleme isteği için zaman aşımı süresi. |
| `allowedExtensions` | `[]` | İzin verilen uzantılar. Boşsa engelli olmayan tüm uzantılar kabul edilir. |
| `blockedExtensions` | `FileRules.defaultBlocked` | Yasaklanan uzantılar listesi. |

`directory` yolu `assets` veya açık dosya klasörlerinin içinde veya üstünde olamaz. Çakışma varsa sunucu başlamaz.

## 2. Üç aşamalı güvenlik akışı

Her yükleme ve erişim üç kontrolden geçer.

### 1) onAuthorize

Tarayıcı yükleme isteğini gönderdiği anda, dosya gövdesi okunmadan önce çalışır. Oturum, çerez veya başlık kontrolünü burada yapabilirsin. `false` dönersen istek `403` ile hemen reddedilir.

```dart
onAuthorize: (request) {
  final token = request.headers['authorization'];
  return token != null && token.isNotEmpty;
},
```

### 2) onApprove

Dosya geçici alana alındıktan sonra çalışır. Sana bir `UploadCandidate` nesnesi gelir.

| Üye | Tür | Açıklama |
|---|---|---|
| `name` | `String` | Dosya adı. |
| `size` | `int` | Bayt cinsinden dosya boyutu. |
| `mimeType` | `String` | Dosya içeriğinden algılanan tür. |
| `extension` | `String` | Küçük harfli uzantı. |
| `read()` | `Stream<List<int>>` | Dosyanın içeriğini akış olarak okur. |

Onaylamak için `UploadApproval`, reddetmek için `null` döndür.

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

`UploadApproval` içindeki `data` haritası, dosyanın yanında üst veri olarak saklanır.

### 3) onAccess

Bir dosya indirilirken veya görüntülenirken erişim kontrolü yapar.

`UploadApproval` iki erişim modu sunar:

| Erişim | Davranış |
|---|---|
| `FileAccess.public` | Dosya adresini bilen herkes dosyaya erişebilir. |
| `FileAccess.conditional` | Varsayılan moddur. İndirme sırasında `onAccess` çağrılır. |

> `UploadApproval` varsayılan olarak `FileAccess.conditional` kullanır. Dosyanın doğrudan herkese açık olmasını istiyorsan `access: .public` belirt, değilse mutlaka `onAccess` tanımla. `onAccess` tanımlanmazsa koşullu dosyalara erişim reddedilir.

```dart
onAccess: (request, file) {
  return file.data['owner'] == 'ali';
},
```

## 3. Dosya kuralları (FileRules)

`FileRules`, dosya adları ve uzantıları için yerleşik koruma sağlar.

- `FileRules.defaultBlocked` listesi çalıştırılabilir ve paket dosyalarını (`exe`, `apk`, `msi`, `bat`, `sh`, `ps1`, `jar`, `dll` vb.) varsayılan olarak engeller.
- Dosya adı boş olamaz, 200 karakteri geçemez, nokta ile bitemez ve `/` veya `\` içeremez.
- Tutisella! dosya içeriğinin ilk baytlarını kontrol ederek gizlenmiş çalıştırılabilir dosyaları da reddeder.
- Görsellerde (`png`, `jpeg`, `gif`, `webp`) gerçek içerik türünü dosya baytlarından kendisi belirler.

## 4. İstemcide pickFile() kullanımı

Kullanıcının tarayıcıdan dosya seçip sunucuya göndermesi için `pickFile()` çağrılır.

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

Yükleme başarılı olduğunda `pickFile()`, `/_tutisella/files/<32-karakter-kimlik>` biçiminde bir adres döndürür. Kullanıcı seçimi iptal ederse, kurala uymazsa veya sunucu reddederse `null` döner.

### pickFile parametreleri

| Parametre | Varsayılan | Açıklama |
|---|---|---|
| `allowedExtensions` | `[]` | Dosya seçicide izin verilen uzantılar. |
| `blockedExtensions` | `FileRules.defaultBlocked` | Seçilemeyecek uzantılar. |
| `maxFileSize` | `null` | İstemci tarafı azami bayt sınırı. |
| `timeout` | 150 saniye | Yükleme isteği zaman aşımı süresi. |

İstemci tarafındaki `allowedExtensions` ve `maxFileSize` kontrolleri kullanıcıya hızlı geri bildirim sağlar. Asıl güvenlik sınırı her zaman sunucudaki `FileUpload` ayarlarıdır.

## 5. Sunucuda yüklü dosyaları yönetmek

`FileUpload` nesnesi üzerinden sunucuda kayıtlı dosyaları okuyabilir, oluşturabilir veya silebilirsin.

```dart
final file = uploads.get(url);
if (file != null) {
  print('${file.name} - ${file.size} bayt');
}
```

### UploadedFile özellikleri

| Üye | Tür | Açıklama |
|---|---|---|
| `id` | `String` | 32 karakterli benzersiz kimlik. |
| `url` | `String` | `/_tutisella/files/<id>` erişim adresi. |
| `name` | `String` | Orijinal dosya adı. |
| `extension` | `String` | Küçük harfli uzantı. |
| `size` | `int` | Bayt cinsinden boyut. |
| `mimeType` | `String` | Doğrulanmış içerik türü. |
| `createdAt` | `DateTime` | Yüklenme zamanı. |
| `access` | `FileAccess` | Erişim türü (`public` veya `conditional`). |
| `data` | `Map<String, dynamic>` | `onApprove` içinde kaydedilen üst veriler. |

### Yönetim yöntemleri

Birçok yöntem hem tek başına `id` hem de tam `url` (`/ _tutisella/files/<id>`) kabul eder.

| Yöntem | Açıklama |
|---|---|
| `get(idOrUrl)` | Kayıtlı `UploadedFile` bilgisini döndürür. |
| `getAll()` | Tüm dosyaların listesini döndürür. |
| `exists(idOrUrl)` | Dosya var mı kontrol eder. |
| `getSize(idOrUrl)` | Tek dosyanın bayt boyutunu verir. |
| `getTotalSize()` | Toplam kullanılan alanı bayt olarak verir. |
| `getCount()` | Kayıtlı dosya sayısını verir. |
| `openRead(idOrUrl)` | Dosya içeriğini `Stream<List<int>>` olarak açar. |
| `create(name:, bytes:, approval:)` | Sunucu içinden doğrudan yeni dosya kaydeder. |
| `remove(idOrUrl)` | Dosyayı diskten ve kayıtlardan siler. |
| `removeWhere(condition)` | Koşula uyan dosyaları siler, silinen sayıyı döndürür. |
| `removeAll()` | Tüm yüklenen dosyaları siler. |

Örneğin 30 günden eski dosyaları temizlemek için:

```dart
final sinir = DateTime.now().subtract(Duration(days: 30));
await uploads.removeWhere((file) => file.createdAt.isBefore(sinir));
```

## 6. Sık yapılan hatalar

**Dosya yüklendi ama resme veya adrese gidince `403` alıyorum.**
`UploadApproval()` varsayılan olarak `access: .conditional` kullanır. Dosyanın herkese açık olmasını istiyorsan `access: .public` ver, kısıtlı olacaksa `FileUpload` içine `onAccess` tanımla.

**`pickFile()` ile dosya seçtim ama `null` döndü.**
Sebeplerinden biri olabilir:
- Kullanıcı dosya penceresini iptal etmiştir.
- Uzantı `allowedExtensions` dışında veya `blockedExtensions` içindedir.
- Boyut `maxFileSize` sınırını geçmiştir.
- Sunucuda `fileUpload` tanımlanmamıştır veya `onAuthorize` / `onApprove` reddetmiştir.

**Aynı anda hem `allowedExtensions` hem `blockedExtensions` verdim, seçici açılmadı.**
İzin verdiğin tüm uzantılar aynı zamanda engelli listesindeyse seçilecek tür kalmaz ve `pickFile()` hemen `null` döndürür.

**`.uploads` klasörünü `assets/` içine koydum, sunucu başlamadı.**
Güvenlik gereği yükleme dizini herkese açık `assets` klasörüyle çakışamaz. `.uploads` gibi ayrı bir klasör adı kullan.

## Özet

| İhtiyaç | Kullan |
|---|---|
| Sunucuda yükleme sistemini açmak | `Tutisella().init(pages, fileUpload: FileUpload(...))` |
| Kimlerin yükleyebileceğini belirlemek | `onAuthorize` |
| Dosyayı inceleyip erişim türünü seçmek | `onApprove` ve `UploadApproval` |
| Koşullu indirme yetkisi vermek | `onAccess` |
| Tarayıcıdan dosya seçip yüklemek | `pickFile()` |
| Yalnızca tarayıcıda dosya okumak | `showFilePicker()`, `showImagePicker()` |
| Kayıtlı dosyaları okumak veya silmek | `get`, `openRead`, `remove`, `removeWhere` |