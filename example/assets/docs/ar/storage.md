# الجلسة والتخزين

تُفقد البيانات المحفوظة في المتغيرات عند إعادة تحميل الصفحة بالكامل. وللاحتفاظ بحالة تسجيل دخول المستخدم، أو حفظ سلة التسوق، أو تذكر تفضيل السمة، تحتاج إلى تخزين دائم.

توفّر Tutisella! نظامين منفصلين لهذا الغرض.

| النظام | أين يعمل؟ | فيمَ يُستخدم؟ |
|---|---|---|
| `Session` | الخادم | بيانات تسجيل الدخول، ومفتاح الجلسة، والبيانات الآمنة الخاصة بالمستخدم. |
| `TutisellaDB` | العميل (المتصفح) | التفضيلات، وذاكرة التخزين المؤقت، والمسودات، والبيانات التي يجب أن تبقى في المتصفح. |

## 1. Session على جانب الخادم

يعمل `Session` عبر ملفات تعريف الارتباط (`Cookie`) في HTTP. تُحفظ البيانات مع حمايتي `HttpOnly` و`SameSite=Lax`، أي أن شيفرة JavaScript في المتصفح لا يمكنها الوصول إلى هذه القيم.

### العمليات الأساسية

```dart
Session.setSession('user', 'ali', duration: Duration(days: 7));
final user = Session.getSession('user');
Session.removeSession('user');
```

| الدالة | القيمة المُعادة | الوصف |
|---|---|---|
| `Session.isAvailable` | `bool` | هل نحن حالياً ضمن طلب خادم صالح؟ |
| `Session.getSession(key)` | `String?` | يقرأ قيمة الجلسة. يُعيد `null` إذا لم تكن موجودة. |
| `Session.setSession(key, value, {duration})` | `bool` | يكتب قيمة الجلسة. يُعيد `true` عند النجاح. |
| `Session.removeSession(key)` | `bool` | يحذف قيمة الجلسة. يُعيد `true` عند النجاح. |

إذا لم تُحدَّد قيمة `duration`، تبقى الجلسة صالحة حتى يغلق المستخدم المتصفح. وإذا حُدِّدت، فيجب ألا تقل عن ثانية واحدة.

### قواعد أمان مهمة

يطبّق `Session` قواعد صارمة لمنع الاستخدام الخاطئ.

- **تعمل الكتابة والحذف في طلبات `POST` و`PUT` و`PATCH` و`DELETE` فقط.** إذا استدعيت `setSession` أو `removeSession` في طلبات `GET` مثل فتح الصفحة، يُرفض الإجراء وتعود القيمة `false`.
- **تعمل القراءة (`getSession`) في جميع الطلبات.** يمكنك استدعاء `getSession` داخل `handle` أثناء طلب الصفحة وتمرير النتيجة إلى الصفحة عبر `Server.getPage(..., data: ...)`.
- **يتم التحقق من نفس الأصل (Same-Origin).** لا يُسمح للطلبات القادمة من موقع آخر بتعديل الجلسة.
- **قواعد المفتاح:** يمكن أن يحتوي المفتاح على أحرف وأرقام و`_` و`-` فقط، ويجب أن يتراوح طوله بين 1 و100 حرف.
- **حد الحجم:** يمكن أن يصل حجم ملف تعريف الارتباط الناتج إلى 4096 بايت كحد أقصى. احتفظ بالبيانات الكبيرة في قاعدة بيانات الخادم لا في ملف تعريف الارتباط، وخزّن مفتاح جلسة فقط في ملف تعريف الارتباط.
- **بيئة الإنتاج:** عندما يكون `isDebugMode: false`، تُرسل ملفات تعريف الارتباط مع سمة `Secure` والبادئة `__Host-tutisella-` (تعمل عبر اتصال HTTPS). في وضع التطوير (`isDebugMode: true`)، يُزال شرط `Secure` لتتمكن من العمل محلياً على `http://localhost`.

### مثال: مسار تسجيل الدخول

مثال على فتح الجلسة وقراءتها وإغلاقها داخل `handle` على الخادم:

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

تُفحص نتائج `setSession` و`removeSession`. عند رفض العملية تُعاد الحالة `403` مع `ok: false`؛ ولا يُرسل رد نجاح إلا عندما تعيد العملية `true`.

أما في العميل، فيُرسل طلب `POST` إلى الخادم من زر تسجيل الدخول باستخدام `Client.send`.

```dart
.button(
  text: 'تسجيل الدخول',
  onClick: (details) async {
    final result = await Client.send('/api/login', {
      'user': 'ali',
      'pass': '1234',
    });
    if (result != null && result['ok'] == true) {
      await Navigator.goPage('/profile');
    } else {
      showErrorToast('فشل تسجيل الدخول.');
    }
  },
)
```

> يتم ضبط ترويسة التخزين المؤقت للاستجابات التي تستخدم `Session` تلقائياً إلى `private, no-store`. وبذلك لا تُقدَّم الصفحة الخاصة بمستخدم ما إلى مستخدم آخر من ذاكرة التخزين المؤقت.

> أجرِ التحقق الأمني على الخادم دائماً. واجعل قيمة ملف تعريف الارتباط ذات معنى فقط بالاقتران مع آلية المصادقة الخاصة بك.

## 2. TutisellaDB على جانب المتصفح

`TutisellaDB` هي أداة تخزين دائم تعمل فوق قاعدة بيانات `IndexedDB` المدمجة في المتصفح. حتى لو أُعيد تحميل الصفحة أو أُغلق المتصفح وفُتح مجدداً، تبقى البيانات محفوظة على جهاز المستخدم.

### التهيئة ومنطق الصناديق

تُنظَّم البيانات في طبقتين: `box` (صندوق) و`tag` (وسم).

```dart
final db = TutisellaDB('my_app');
```

إذا لم يُمرَّر اسم قاعدة البيانات، تُستخدم القيمة الافتراضية `'default'`. وبما أن جميع العمليات غير متزامنة، يتم انتظارها باستخدام `await`.

### كتابة البيانات وقراءتها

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

يمكنك تخزين جميع الأنواع الأساسية القابلة للتحويل إلى JSON في `value` (`String`، `int`، `double`، `bool`، `List`، `Map`). إذا استدعيت `add` مجدداً بنفس `box` و`tag`، فسيتم استبدال القيمة القديمة.

### جميع الدوال

| الدالة | القيمة المُعادة | الوصف |
|---|---|---|
| `add(box:, tag:, value:)` | `Future<void>` | يضيف سجلاً أو يحدّثه. |
| `get(box:, tag:)` | `Future<dynamic>` | يقرأ سجلاً واحداً. يُعيد `null` إذا لم يكن موجوداً. |
| `getBox(box:)` | `Future<Map<String, dynamic>>` | يُعيد جميع الوسوم والقيم الموجودة في الصندوق. |
| `contains(box:, tag:)` | `Future<bool>` | يتحقق مما إذا كان وسم معيّن موجوداً في الصندوق. |
| `existsBox(box:)` | `Future<bool>` | يتحقق مما إذا كان الصندوق يحتوي على سجل واحد على الأقل. |
| `remove(box:, tag:)` | `Future<void>` | يحذف سجلاً واحداً من الصندوق. |
| `removeBox(box:)` | `Future<void>` | يحذف صندوقاً بالكامل. |
| `clear()` | `Future<void>` | يمسح جميع البيانات في قاعدة البيانات. |

### مثال: تذكر تفضيل السمة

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
        .p('المظهر النشط: $activeMode'),
        .button(
          text: 'تبديل المظهر',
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

## 3. الفصل بين الخادم والعميل

يعمل النظامان في بيئتين متعاكستين.

| الاستدعاء | على الخادم | على العميل |
|---|---|---|
| قراءة `Session` | يقرأ من ملف تعريف الارتباط. | يُعيد `null`. |
| كتابة أو حذف `Session` | يكتب في طلبات `POST/PUT/PATCH/DELETE`. | يسجّل تنبيهاً في السجل ويُعيد `false`. |
| دوال `TutisellaDB` | يسجّل تنبيهاً في السجل ويُعيد قيمة فارغة. | يعمل على `IndexedDB` في المتصفح. |

لذلك، استخدم استدعاءات `Session` داخل `handle` (أو الشيفرة الخاصة بالخادم)، واستخدم استدعاءات `TutisellaDB` داخل دوال الأحداث أو `pageStarted`.

## 4. الأخطاء الشائعة

**استدعيت `Session.setSession` داخل `handle` لكنه لم يُكتب في المتصفح.**
قد تكون حاولت الكتابة داخل طلب `GET` مثل التنقل بين الصفحات. لا يُسمح بالكتابة والحذف إلا في طلبات `POST` أو `PUT` أو `PATCH` أو `DELETE`. أرسل طلب `POST` من المتصفح عبر `Client.send(...)` واكتب القيمة على الخادم.

**تُعيد `Session.getSession` القيمة `null` دائماً في المتصفح.**
تُوسم ملفات تعريف الارتباط الخاصة بـ `Session` بالسمة `HttpOnly` وتكون مغلقة أمام شيفرة المتصفح. اقرأ القيمة على الخادم وأرسلها إلى العميل عبر بيانات الصفحة (`data`) أو `Server.reply`.

**حفظت قيمة باستخدام `TutisellaDB` لكنها لا تظهر عند فتح الصفحة.**
عندما يعمل `builder` لأول مرة على الخادم، لا يمكنه الوصول إلى قاعدة بيانات المتصفح. اقرأ البيانات المحفوظة داخل `pageStarted` ثم حدّث الواجهة باستخدام `setState()`.

**مرّرت صنف Dart مخصصاً إلى `TutisellaDB` وحصلت على خطأ.**
تُحفظ القيم بصيغة JSON. حوّل صنفك الخاص إلى `Map<String, dynamic>` قبل حفظه.

**مرّرت `duration: Duration.zero` ولم تُحذف الجلسة.**
يجب ألا تقل المدة في `setSession` عن ثانية واحدة. لحذف الجلسة استخدم `Session.removeSession('key')`.

## الملخص

| الحاجة | ما يُستخدم |
|---|---|
| قراءة الجلسة على الخادم | `Session.getSession(key)` |
| كتابة الجلسة على الخادم بطلب `POST` | `Session.setSession(key, value, duration: ...)` |
| إنهاء الجلسة على الخادم | `Session.removeSession(key)` |
| حفظ بيانات دائمة في المتصفح | `add` و`get` في `TutisellaDB` |
| جلب جميع البيانات في صندوق أو حذفها | `getBox`، `removeBox`، `clear` |
