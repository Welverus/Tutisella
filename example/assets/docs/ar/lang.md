# تعدد اللغات (Lang)

عندما ترغب في تقديم تطبيقك بأكثر من لغة، فإن نسخ النصوص يدويا داخل الصفحات يجعل الصيانة أمرا صعبا. كما يلزم إنشاء مسارات منفصلة لكل لغة، وإجراء التوجيه حسب لغة المتصفح، وتحديث خريطة الموقع (`sitemap.xml`).

تجمع Tutisella! هذه العملية بالكامل في نظام واحد يعتمد على قواميس JSON تحت `assets/lang/`، ومسارات مسبوقة ببادئة اللغة تلقائيا، وفئة `Lang`.

## 1. إعداد ملفات اللغة

أنشئ ملف JSON لكل رمز لغة تدعمه داخل مجلد `assets/lang/` في جذر المشروع.

على سبيل المثال `assets/lang/tr.json`:

```json
{
  "nav_home": "Ana Sayfa",
  "nav_docs": "Dökümanlar",
  "welcome_user": "Hoş geldin, {name}!"
}
```

و `assets/lang/en.json`:

```json
{
  "nav_home": "Home",
  "nav_docs": "Documentation",
  "welcome_user": "Welcome, {name}!"
}
```

يجب أن تتطابق أسماء الملفات مع رموز اللغات بأحرف صغيرة (`tr.json`، `en.json`، `de.json`).

## 2. تفعيل اللغات داخل `init()`

لتفعيل اللغات، مرّر المعاملين `languages` و `defaultLanguage` إلى `Tutisella().init`.

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

void main() {
  Tutisella().init(
    pages,
    systemLanguage: .trTR,
    defaultLanguage: 'tr',
    languages: ['tr', 'en', 'de'],
  );
}
```

| المعامل | النوع | الوصف |
|---|---|---|
| `languages` | `List<String>` | قائمة رموز اللغات المدعومة. إذا كانت فارغة يتم تعطيل تعدد اللغات. |
| `defaultLanguage` | `String?` | رمز اللغة الافتراضية الاحتياطية. إذا لم يُحدد، يتم اختيار أول عنصر في القائمة. |
| `systemLanguage` | `PrintLang` | يحدد لغة سجلات وحدة التحكم الخاصة بخادم Tutisella! ومترجمه. |

### خيارات `systemLanguage` (`PrintLang`)

لمخرجات وحدة تحكم المطور، يتم دعم اللغات التالية بشكل مدمج: `.trTR`، `.enEN`، `.deDE`، `.frFR`، `.zhCN`، `.ptPT`، `.arSA`، `.hiIN`، `.azAZ`، `.koKR`، `.jaJP`.

## 3. قراءة النصوص وتبديل اللغة (`Lang`)

استخدم `Lang.get` بدلا من النصوص الثابتة عند قراءة النصوص داخل الصفحات والمخططات.

```dart
.h1(Lang.get('nav_home'))
.p(Lang.get('welcome_user', {'name': 'Ada'}))
```

إذا لم يتم العثور على المفتاح المطلوب في ملف اللغة النشطة، تبحث Tutisella! أولا في قاموس `defaultLanguage`، وإذا لم تجده هناك أيضا فإنها تعيد المفتاح نفسه. وبذلك لا تظهر شاشة فارغة بسبب ترجمة ناقصة.

### أعضاء `Lang` المتاحون

| العضو | النوع | الوصف |
|---|---|---|
| `Lang.current` | `String` | رمز اللغة النشطة حاليا (مثل `"tr"` أو `"en"`). |
| `Lang.defaultCode` | `String` | رمز اللغة الافتراضية المحدد كخيار احتياطي. |
| `Lang.supported` | `List<String>` | قائمة رموز اللغات المدعومة المعرّفة. |
| `Lang.get(key, [params])` | `String` | يقرأ الترجمة من القاموس ويملأ حقول `{param}`. |
| `Lang.set(code)` | `Future<bool>` | يغير اللغة النشطة في المتصفح وينتقل إلى عنوان اللغة المقابل. |

لتغيير اللغة داخل المتصفح عبر زر أو منتقي لغة، يكفي استدعاء `Lang.set`:

```dart
.button(
  text: 'English',
  onClick: (details) async {
    await Lang.set('en');
  },
)
```

يحافظ `Lang.set` على مسار الصفحة الحالية ويحدّث بادئة اللغة في البداية فقط (على سبيل المثال ينتقل من `/tr/docs` إلى `/en/docs`).

## 4. توجيه العناوين و `handle` وتحسين محركات البحث (SEO)

عند تعريف قائمة `languages`، تقوم Tutisella! بالعمليات التالية تلقائيا:

- **التوجيه التلقائي:** عندما يدخل المستخدم إلى `/` أو `/docs` دون بادئة لغة، يتم فحص ترويسة `Accept-Language` في المتصفح؛ ثم اختيار أول لغة مطابقة (أو `defaultLanguage` عند عدم التطابق) والتوجيه إلى `/tr` أو `/en/docs`.
- **توافق `handle`:** على جهة الخادم، تتم إزالة بادئة اللغة من بداية العنوان قبل استدعاء `handle`. أي أن قيمة `request.url.pathSegments` داخل `handle` للطلب `/tr/docs/theme` تصل مباشرة كـ `['docs', 'theme']`، فلا تحتاج إلى كتابة `if/switch` منفصل لكل لغة.
- **SEO و `sitemap.xml`:** يتم ضبط سمة `lang` في مستند HTML على اللغة النشطة، ويُنشأ مخرج `sitemap.xml` تلقائيا لكل صفحة بجميع اللغات.

## 5. الخادم والعميل

تعمل كل من `Lang.get` و `Lang.current` و `Lang.defaultCode` و `Lang.supported` بالطريقة نفسها على كل من الخادم والمتصفح. يتم نقل قاموس اللغة النشطة من الخادم إلى الصفحة بشكل آمن.

أما `Lang.set` فتعمل في المتصفح فقط. وإذا تم استدعاؤها على الخادم، فإنها تكتب سجل تحذير وتعيد `false`.

## 6. أخطاء شائعة

**أنشأت `assets/lang/en.json` ومع ذلك لا تظهر الترجمات.**
تأكد من إضافة الرمز `'en'` إلى قائمة `languages: ['tr', 'en']` داخل `Tutisella().init`، ومن أن ملف JSON يمثل كائن JSON صالحا (`{...}`).

**يعرض `Lang.get('merhaba')` على الشاشة كلمة `'merhaba'` فقط.**
هذا يعني أن المفتاح غير موجود في كل من ملف اللغة النشطة وملف اللغة الافتراضية. تحقق من كتابة المفتاح داخل ملف JSON.

**حاولت التقاط `/tr/docs` داخل `handle` لكنه لم يعمل.**
تحذف Tutisella! بادئة اللغة تلقائيا قبل `handle`. يجب فحص التوجيه عبر `/docs` دون رمز اللغة.

**لم يتم استبدال `{name}` في النص ذي المعاملات.**
تأكد من أن المفتاح الذي مرّرته في `Lang.get('welcome_user', {'name': 'Ada'})` مطابق تماما للاسم الموجود بين القوسين المعقوفين داخل ملف JSON.

## الملخص

| الحاجة | الاستخدام |
|---|---|
| حفظ ملفات القواميس | `assets/lang/<code>.json` |
| تفعيل تعدد اللغات | `Tutisella().init(..., languages:, defaultLanguage:)` |
| اختيار لغة سجلات وحدة التحكم | `systemLanguage: .trTR` |
| قراءة نص الترجمة | `Lang.get('anahtar', {'param': deger})` |
| تغيير اللغة النشطة | `await Lang.set('en')` |
| معرفة اللغات النشطة والمدعومة | `Lang.current`, `Lang.supported` |