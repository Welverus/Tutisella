# رفع الملفات

يتطلب أخذ صورة أو مستند أو أي ملف آخر من جهاز المستخدم وحفظه على الخادم عناية أمنية. يجب دائماً التحقق من حجم الملف وامتداده ومن يحق له الرفع ومن يحق له التنزيل.

تقسم Tutisella! عملية رفع الملفات إلى جزأين.

| الجزء | أين يعمل؟ | ماذا يفعل؟ |
|---|---|---|
| `FileUpload` | الخادم | يطبّق القواعد ويتحقق من الصلاحيات ويحفظ الملفات على القرص. |
| `pickFile()` | العميل (المتصفح) | يتيح للمستخدم اختيار ملف، ويرفعه إلى الخادم، ويعيد عنوان الملف. |

> إذا أردت قراءة الملف في ذاكرة المتصفح فقط دون إرساله إلى الخادم، فاستخدم الدوال `showFilePicker` و `showFilesPicker` و `showImagePicker` في قسم [المنتقيات](/docs/pickers).

## 1. إعداد FileUpload على الخادم

لتفعيل رفع الملفات، يجب تمرير كائن `FileUpload` داخل `Tutisella().init()`.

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

عند بدء تشغيل الخادم، يتم تجهيز `uploads` تلقائياً، ويتم فتح المسار `POST /_tutisella/upload` للرفع والمسار `GET /_tutisella/files/<id>` للتنزيل.

> يجب أن يقتصر وجود `FileUpload` على شيفرة الخادم (`main`) فقط. ولا ينبغي وضعه في شيفرة العميل حيث تُكتب الصفحات والأحداث.

### معاملات FileUpload

| المعامل | القيمة الافتراضية | الوصف |
|---|---|---|
| `onAuthorize` | إلزامي | يحدد فور وصول الطلب ما إذا كان يُسمح بالرفع أم لا. |
| `onApprove` | إلزامي | يعتمد الحفظ الدائم أو يرفضه بعد قراءة الملف مؤقتاً. |
| `onAccess` | `null` | التحقق من إذن التنزيل للملفات المشروطة (`conditional`). |
| `directory` | `'.uploads'` | المجلد الذي ستُحفظ فيه الملفات. |
| `origin` | `null` | عنوان المصدر المتوقع (`https://ornek.com`). إذا كان فارغاً يُستخدم المصدر الوارد في الطلب. |
| `maxFileSize` | 20 MB | الحد الأقصى لحجم الملف الواحد بالبايت. |
| `maxTotalSize` | 1 GB | الحد الأقصى لإجمالي حجم جميع الملفات المرفوعة بالبايت. |
| `maxFiles` | `10000` | أقصى عدد من الملفات يمكن حفظه. |
| `maxConcurrentUploads` | `4` | أقصى عدد من عمليات الرفع التي يمكن معالجتها في وقت واحد. |
| `uploadTimeout` | 120 ثانية | مهلة انتهاء الوقت لطلب الرفع. |
| `allowedExtensions` | `[]` | الامتدادات المسموح بها. إذا كانت فارغة تُقبل جميع الامتدادات غير المحظورة. |
| `blockedExtensions` | `FileRules.defaultBlocked` | قائمة الامتدادات المحظورة. |

لا يمكن أن يكون مسار `directory` داخل مجلد `assets` أو مجلدات الملفات المفتوحة أو فوقها. في حال وجود تعارض لن يبدأ الخادم.

## 2. مسار الأمان ثلاثي المراحل

يمر كل طلب رفع ووصول بثلاث عمليات تحقق.

### 1) onAuthorize

يعمل بمجرد أن يرسل المتصفح طلب الرفع، قبل قراءة جسم الملف. يمكنك هنا التحقق من الجلسة أو ملفات تعريف الارتباط أو الترويسات. إذا أعدت `false` فسيُرفض الطلب فوراً بالرمز `403`.

```dart
onAuthorize: (request) {
  final token = request.headers['authorization'];
  return token != null && token.isNotEmpty;
},
```

### 2) onApprove

يعمل بعد نقل الملف إلى المنطقة المؤقتة. يصلك كائن `UploadCandidate`.

| العضو | النوع | الوصف |
|---|---|---|
| `name` | `String` | اسم الملف. |
| `size` | `int` | حجم الملف بالبايت. |
| `mimeType` | `String` | النوع المكتشف من محتوى الملف. |
| `extension` | `String` | الامتداد بأحرف صغيرة. |
| `read()` | `Stream<List<int>>` | يقرأ محتوى الملف كتدفق بيانات. |

أعد `UploadApproval` للموافقة، أو `null` للرفض.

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

تُحفظ خريطة `data` الموجودة داخل `UploadApproval` كبيانات وصفية بجانب الملف.

### 3) onAccess

يتحقق من صلاحية الوصول عند تنزيل ملف أو عرضه.

يوفر `UploadApproval` وضعين للوصول:

| الوصول | السلوك |
|---|---|
| `FileAccess.public` | يمكن لأي شخص يعرف عنوان الملف الوصول إليه. |
| `FileAccess.conditional` | الوضع الافتراضي. يتم استدعاء `onAccess` أثناء التنزيل. |

> يستخدم `UploadApproval` القيمة `FileAccess.conditional` افتراضياً. إذا أردت أن يكون الملف متاحاً للجميع مباشرةً فحدد `access: .public`، وإلا فعرّف `onAccess` حتماً. إذا لم يتم تعريف `onAccess` فسيُرفض الوصول إلى الملفات المشروطة.

```dart
onAccess: (request, file) {
  return file.data['owner'] == 'ali';
},
```

## 3. قواعد الملفات (FileRules)

توفر `FileRules` حماية مدمجة لأسماء الملفات وامتداداتها.

- تحظر قائمة `FileRules.defaultBlocked` الملفات التنفيذية وملفات الحزم (`exe`، `apk`، `msi`، `bat`، `sh`، `ps1`، `jar`، `dll` وغيرها) افتراضياً.
- لا يمكن أن يكون اسم الملف فارغاً، ولا يتجاوز 200 حرف، ولا ينتهي بنقطة، ولا يحتوي على `/` أو `\`.
- تفحص Tutisella! أيضاً البايتات الأولى من محتوى الملف لرفض الملفات التنفيذية المموهة.
- بالنسبة للصور (`png`، `jpeg`، `gif`، `webp`) تحدد نوع المحتوى الفعلي بنفسها من بايتات الملف.

## 4. استخدام pickFile() في العميل

يُستدعى `pickFile()` لكي يختار المستخدم ملفاً من المتصفح ويرسله إلى الخادم.

```dart
String? uploadedUrl;

Page(
  path: '/',
  builder: (data) => [
    .column(
      gap: .px(12),
      contents: [
        .button(
          text: 'رفع صورة',
          onClick: (details) async {
            final url = await pickFile(
              allowedExtensions: ['png', 'jpg', 'webp'],
              maxFileSize: 5 * 1024 * 1024,
            );
            if (url == null) {
              showErrorToast('تعذر رفع الملف.');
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

عند نجاح الرفع، تعيد `pickFile()` عنواناً بالصيغة `/_tutisella/files/<32-karakter-kimlik>`. وإذا ألغى المستخدم الاختيار أو خالف القواعد أو رفضه الخادم، فتعود القيمة `null`.

### معاملات pickFile

| المعامل | القيمة الافتراضية | الوصف |
|---|---|---|
| `allowedExtensions` | `[]` | الامتدادات المسموح بها في منتقي الملفات. |
| `blockedExtensions` | `FileRules.defaultBlocked` | الامتدادات التي لا يمكن اختيارها. |
| `maxFileSize` | `null` | الحد الأقصى للحجم بالبايت من جهة العميل. |
| `timeout` | 150 ثانية | مهلة انتهاء الوقت لطلب الرفع. |

توفر عمليات التحقق من `allowedExtensions` و `maxFileSize` في جهة العميل استجابة سريعة للمستخدم. أما حد الأمان الفعلي فهو دائماً إعدادات `FileUpload` على الخادم.

## 5. إدارة الملفات المرفوعة على الخادم

يمكنك قراءة الملفات المحفوظة على الخادم أو إنشاؤها أو حذفها عبر كائن `FileUpload`.

```dart
final file = uploads.get(url);
if (file != null) {
  print('${file.name} - ${file.size} بايت');
}
```

### خصائص UploadedFile

| العضو | النوع | الوصف |
|---|---|---|
| `id` | `String` | معرّف فريد من 32 حرفاً. |
| `url` | `String` | عنوان الوصول `/_tutisella/files/<id>`. |
| `name` | `String` | اسم الملف الأصلي. |
| `extension` | `String` | الامتداد بأحرف صغيرة. |
| `size` | `int` | الحجم بالبايت. |
| `mimeType` | `String` | نوع المحتوى الذي تم التحقق منه. |
| `createdAt` | `DateTime` | وقت الرفع. |
| `access` | `FileAccess` | نوع الوصول (`public` أو `conditional`). |
| `data` | `Map<String, dynamic>` | البيانات الوصفية المحفوظة داخل `onApprove`. |

### دوال الإدارة

تقبل العديد من الدوال كلاً من `id` وحده أو عنوان `url` الكامل (`/ _tutisella/files/<id>`).

| الدالة | الوصف |
|---|---|
| `get(idOrUrl)` | تعيد معلومات `UploadedFile` المحفوظة. |
| `getAll()` | تعيد قائمة بجميع الملفات. |
| `exists(idOrUrl)` | تتحقق مما إذا كان الملف موجوداً. |
| `getSize(idOrUrl)` | تعيد حجم ملف واحد بالبايت. |
| `getTotalSize()` | تعيد إجمالي المساحة المستخدمة بالبايت. |
| `getCount()` | تعيد عدد الملفات المحفوظة. |
| `openRead(idOrUrl)` | تفتح محتوى الملف على شكل `Stream<List<int>>`. |
| `create(name:, bytes:, approval:)` | تحفظ ملفاً جديداً مباشرة من داخل الخادم. |
| `remove(idOrUrl)` | تحذف الملف من القرص ومن السجلات. |
| `removeWhere(condition)` | تحذف الملفات المطابقة للشرط وتعيد عدد المحذوف منها. |
| `removeAll()` | تحذف جميع الملفات المرفوعة. |

على سبيل المثال، لتنظيف الملفات الأقدم من 30 يوماً:

```dart
final sinir = DateTime.now().subtract(Duration(days: 30));
await uploads.removeWhere((file) => file.createdAt.isBefore(sinir));
```

## 6. الأخطاء الشائعة

**تم رفع الملف ولكن عند فتح الصورة أو العنوان أحصل على `403`.**
يستخدم `UploadApproval()` القيمة `access: .conditional` افتراضياً. إذا أردت أن يكون الملف متاحاً للجميع فمرّر `access: .public`، وإذا كان مقيّداً فعرّف `onAccess` داخل `FileUpload`.

**اخترت ملفاً باستخدام `pickFile()` ولكن عادت القيمة `null`.**
قد يكون ذلك لأحد الأسباب التالية:
- ألغى المستخدم نافذة اختيار الملف.
- الامتداد خارج `allowedExtensions` أو ضمن `blockedExtensions`.
- تجاوز الحجم حد `maxFileSize`.
- لم يتم تعريف `fileUpload` على الخادم أو رفضه `onAuthorize` أو `onApprove`.

**مررت كلاً من `allowedExtensions` و `blockedExtensions` في الوقت نفسه، فلم يُفتح المنتقي.**
إذا كانت جميع الامتدادات التي سمحت بها موجودة أيضاً في قائمة الحظر، فلن يتبقى أي نوع للاختيار وتعيد `pickFile()` القيمة `null` فوراً.

**وضعت مجلد `.uploads` داخل `assets/`، فلم يبدأ الخادم.**
لدواعٍ أمنية، لا يمكن أن يتعارض مجلد الرفع مع مجلد `assets` المتاح للعامة. استخدم اسم مجلد منفصل مثل `.uploads`.

## الملخص

| الحاجة | استخدم |
|---|---|
| تفعيل نظام الرفع على الخادم | `Tutisella().init(pages, fileUpload: FileUpload(...))` |
| تحديد من يحق له الرفع | `onAuthorize` |
| فحص الملف واختيار نوع الوصول | `onApprove` و `UploadApproval` |
| منح صلاحية التنزيل المشروط | `onAccess` |
| اختيار ملف من المتصفح ورفعه | `pickFile()` |
| قراءة الملف في المتصفح فقط | `showFilePicker()`، `showImagePicker()` |
| قراءة الملفات المحفوظة أو حذفها | `get`، `openRead`، `remove`، `removeWhere` |