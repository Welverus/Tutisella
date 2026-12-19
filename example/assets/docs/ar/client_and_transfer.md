# طلبات JSON وإدارة الأخطاء

ليس من الضروري إعادة تحميل الصفحة أو إرجاع `Page` جديدة بالكامل مع كل تفاعل. يمكنك إرسال بيانات JSON مباشرة من العميل إلى الخادم واستلام الرد لإرسال نموذج في الخلفية، أو إضافة إعجاب، أو جلب نتائج البحث، أو تسجيل الدخول.

توفر Tutisella! لهذا الغرض `Client.send` في المتصفح، و`Server.read` و`Server.reply` على الخادم.

## 1. إرسال طلب من العميل (`Client.send`)

تقوم `Client.send` بإرسال طلب JSON من نوع `POST` بأمان من المتصفح إلى خادمك الخاص وفك ترميز كائن JSON الذي يعيده الخادم.

```dart
.button(
  text: 'حفظ',
  onClick: (details) async {
    final res = await Client.send('/api/profile', {
      'name': 'Ada',
      'role': 'مطور',
    });
    if (res != null && res['ok'] == true) {
      showSuccessToast('تم تحديث الملف الشخصي.');
    } else {
      showErrorToast('تعذر إتمام العملية.');
    }
  },
)
```

### المعاملات

| المعامل | النوع | القيمة الافتراضية | الوصف |
|---|---|---|---|
| `path` | `String` | إجباري | مسار خادم من نفس الأصل يبدأ بـ `/`. |
| `data` | `Map<String, dynamic>` | إجباري | خريطة البيانات التي سيتم إرسالها بصيغة JSON. |
| `timeout` | `Duration` | `20 ثانية` | يُلغى الطلب إذا لم يكتمل خلال المدة المحددة (`408`). |
| `maxBytes` | `int` | `1048576` (1 MB) | الحد الأقصى لحجم جسم JSON المرسل بالبايت. |

> لا تسمح `Client.send` بإرسال طلبات إلى عناوين خارجية (`https://...` أو `//...`)، وتضيف تلقائياً الترويسة `X-Tutisella-Request: 1` إلى الطلب المرسل.

## 2. قراءة الطلب والرد عليه في الخادم

داخل `handle` على الخادم، يُستخدم `Server.read(request)` لقراءة جسم JSON الوارد، بينما يُستخدم `Server.reply(...)` لإرجاع رد JSON.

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
        return Server.reply({'error': 'لا يمكن أن يكون الاسم فارغاً.'}, statusCode: 400);
      }
      return Server.reply({'ok': true, 'savedName': name});
    }
    return null;
  },
);
```

### ما الذي تتحقق منه `Server.read` تلقائياً؟

عند استدعاء `Server.read`، لا تكتفي بقراءة الجسم فحسب، بل تجري أيضاً فحوصات الأمان والتنسيق الأساسية بنفسها:

- تتوقع أن تكون طريقة الطلب `POST` (وإلا `405`).
- تتحقق من الترويسة `X-Tutisella-Request: 1` وأصل `same-origin` (وإلا `403` عند عدم التطابق).
- تتطلب أن تكون الترويسة `Content-Type` هي `application/json` (وإلا `415`).
- تمنع تجاوز حجم الجسم للحد `maxBytes` وتجاوز مدة القراءة للحد `timeout` (`413` و `408`).
- تشترط أن يكون جسم JSON كائناً من النوع `Map<String, dynamic>` (وفي غير ذلك `400`).

إذا تم انتهاك أي من هذه القواعد، تعيد `Server.read` القيمة `null`، وعند الخروج من `handle` ترسل Tutisella! تلقائياً رد JSON بصيغة `{"error": "..."}` مع رمز حالة HTTP المناسب.

### معاملات `Server.read` و `Server.reply`

| الدالة | المعامل | القيمة الافتراضية | الوصف |
|---|---|---|---|
| `Server.read` | `maxBytes` | `1048576` (1 MB) | أكبر حجم مقبول لجسم JSON. |
| `Server.read` | `timeout` | `10 ثوانٍ` | مهلة قراءة التدفق. |
| `Server.read` | `allowedOrigin` | `null` | تحقق مخصص من عنوان الأصل عند الحاجة. |
| `Server.reply` | `data` | إجباري | خريطة JSON التي ستُكتب في جسم الرد. |
| `Server.reply` | `statusCode` | `200` | رمز حالة HTTP. |

## 3. معالجة الأخطاء بقيم الإرجاع

يمكن لدالة الخدمة إرجاع `null` عند الفشل. تتحقق الدالة المستدعية من النتيجة وتعيد رسالة الخطأ وحالة HTTP باستخدام `Server.reply`؛ ويوقف `return` متابعة العملية.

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
    return Server.reply({'error': 'مُعرّف المستخدم مطلوب.'}, statusCode: 400);
  }
  return Server.reply(user);
}
```

مرّر `handleUser` إلى `init()` عبر `handle: handleUser`. إذا كانت `id` فارغة في طلب إلى `/api/user`، يُعاد خطأ بالحالة `400`. أما إرجاع `null` للمسارات الأخرى فيسمح باستمرار التوجيه المعتاد. هكذا تُعالج أخطاء التطبيق بوضوح دون إطلاق استثناءات.

## 4. ماذا يحدث عندما تعيد `Client.send` خطأً؟

إذا أعاد الخادم رمز HTTP خارج نطاق `2xx` أو انقطع اتصال الشبكة، فإن `Client.send` لا تطلق استثناءً، بل تكتب سجل خطأ في وحدة تحكم العميل بصيغة `[STATUS] رسالة` وتعيد `null`. وبفضل ذلك يمكنك عرض إشعار آمن للمستخدم عبر التحقق `if (res == null)`.

## 5. الخادم والعميل

تكون `Client.send` ذات معنى في المتصفح فقط؛ وإذا استُدعيت على الخادم تصدر تحذيراً وتعيد `null`. أما `Server.read` و `Server.reply` فلا يمكن استخدامهما إلا على جانب الخادم داخل `handle`.

إذا لم يعالج أي فرع في `handle` طلباً يحمل `X-Tutisella-Request: 1` وأعاد `null`، فإن الخادم يعيد تلقائياً رد JSON بصيغة `{"error": "العملية غير موجودة."}` مع رمز الحالة `404`.

## الملخص

| الحاجة | استخدم |
|---|---|
| إرسال JSON من المتصفح إلى الخادم | `await Client.send('/api/yol', {...})` |
| قراءة جسم JSON على الخادم | `await Server.read(request)` |
| إرجاع رد JSON من الخادم | `Server.reply({...}, statusCode: 200)` |
| الخروج من العملية بخطأ HTTP | `return Server.reply({'error': 'مُعرّف المستخدم مطلوب.'}, statusCode: 400);` |
