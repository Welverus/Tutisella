# الأيقونات والحافظة

لا تحتاج إلى إضافة ملف خارجي أو حزمة خطوط لكل أيقونة في الواجهة. توفر Tutisella! داخلياً أكثر من 1500 أيقونة متجهية جاهزة وفئة `Clipboard` بسيطة للوصول إلى حافظة المتصفح.

| الأداة | ما فائدتها؟ |
|---|---|
| `Icons` و `.icon()` | تعرض الأيقونات المتجهية الجاهزة (`svg`). |
| `Clipboard` | تنسخ النصوص إلى الحافظة، وتقرأ النصوص منها، وتمسح محتواها. |

## 1. الأيقونات (Icons)

لعرض أيقونة يُستخدم `Block.icon(...)` أو باختصار `.icon(...)`.

```dart
.icon(
  Icons.user,
  size: 28,
  color: Colors.turquoise,
)
```

| المعامل | الافتراضي | الوصف |
|---|---|---|
| `icon` | إجباري | أيقونة `IconData` المختارة من فئة `Icons`. |
| `id` | `null` | معرّف الكتلة. |
| `weight` | `.regular` | سُمك الأيقونة ونمطها (`IconWeight`). |
| `size` | `24` | العرض والارتفاع (بالبكسل). |
| `color` | `null` | لون الأيقونة. إذا تُرك فارغاً يأخذ لون النص للكتلة الأب. |
| `label` | `null` | وصف إمكانية الوصول لقارئات الشاشة. |
| `decoration` | `null` | خصائص CSS إضافية. |
| `attributes` | `null` | سمات HTML والأحداث. |
| `onClick` | `null` | حدث النقر. |

> إذا لم تحدد `color` تستخدم الأيقونة `currentColor`. أي عند وضعها داخل زر أو نص، فإنها تأخذ لون المكان الموجودة فيه تلقائياً.

### أوزان الأيقونة (IconWeight)

تأتي كل أيقونة بستة أوزان ومظاهر مختلفة.

| القيمة | الوصف |
|---|---|
| `IconWeight.regular` | سُمك الخط القياسي (الافتراضي). |
| `IconWeight.thin` | خط رفيع. |
| `IconWeight.light` | خط خفيف. |
| `IconWeight.bold` | خط عريض. |
| `IconWeight.fill` | ممتلئ من الداخل. |
| `IconWeight.duotone` | ثنائي اللون (بتعبئة شبه شفافة). |

```dart
.row(
  gap: .px(12),
  contents: [
    .icon(Icons.heart, weight: .thin),
    .icon(Icons.heart, weight: .regular),
    .icon(Icons.heart, weight: .bold),
    .icon(Icons.heart, weight: .fill, color: Color(0xEF4444)),
    .icon(Icons.heart, weight: .duotone, color: Colors.turquoise),
  ],
)
```

### استخدام الأيقونة داخل الزر

يمكنك وضع أيقونة ونص داخل `.button(...)` باستخدام `contents`.

```dart
.button(
  contents: [
    .icon(Icons.trash, size: 18),
    .span('حذف'),
  ],
  onClick: (details) {
    print('تم الحذف.');
  },
)
```

### إمكانية الوصول

إذا كانت الأيقونة للزينة البصرية فقط يمكن ترك `label` فارغاً (تُخفى عن قارئات الشاشة). أما إذا كانت الأيقونة تحمل معنى بمفردها (مثل زر يتكون من أيقونة فقط) فيجب إعطاء `label`.

```dart
.icon(
  Icons.magnifyingGlass,
  size: 20,
  label: 'بحث',
)
```

## 2. الحافظة (Clipboard)

تتيح لك فئة `Clipboard` كتابة نص في حافظة نظام المستخدم، وقراءة النص الموجود في الحافظة، ومسحها.

| الدالة | القيمة المُرجعة | الوصف |
|---|---|---|
| `Clipboard.copy(text)` | `Future<bool>` | تنسخ النص المُعطى إلى الحافظة. تُرجع `true` عند النجاح. |
| `Clipboard.paste()` | `Future<String?>` | تقرأ النص من الحافظة. تُرجع `null` عند الفشل. |
| `Clipboard.clear()` | `Future<bool>` | تمسح الحافظة بنص فارغ. |

### النسخ إلى الحافظة

```dart
bool copied = false;

Page(
  path: '/',
  builder: (data) => [
    .button(
      contents: [
        .icon(copied ? Icons.check : Icons.copy, size: 18),
        .span(copied ? 'تم النسخ' : 'نسخ الرابط'),
      ],
      onClick: (details) async {
        final ok = await Clipboard.copy('https://welverus.com');
        if (ok) {
          copied = true;
          setState();
          showSuccessToast('تم النسخ إلى الحافظة.');
        } else {
          showErrorToast('لم يتم منح إذن النسخ.');
        }
      },
    ),
  ],
)
```

### القراءة من الحافظة ومسحها

```dart
.row(
  gap: .px(8),
  contents: [
    .button(
      contents: [
        .icon(Icons.clipboard, size: 18),
        .span('لصق'),
      ],
      onClick: (details) async {
        final text = await Clipboard.paste();
        if (text != null) {
          State('code-input').setValue(text);
        }
      },
    ),
    .button(
      text: 'مسح الحافظة',
      onClick: (details) async {
        await Clipboard.clear();
        showInfoToast('تم مسح الحافظة.');
      },
    ),
  ],
)
```

### أذونات المتصفح وقواعد الأمان

تطبّق المتصفحات قاعدتين لحماية الحافظة:

- لا يعمل الوصول إلى الحافظة إلا عبر الاتصالات الآمنة (`https://` أو `http://localhost` للتطوير المحلي).
- عند استدعاء `Clipboard.paste()` يطلب المتصفح من المستخدم إذن قراءة الحافظة. إذا رفض المستخدم تُرجع `null`.
- استدعِ عمليات الحافظة داخل تفاعل مباشر مثل زر ينقر عليه المستخدم، وليس عند فتح الصفحة.

## 3. الخادم والعميل

- **الأيقونات** تُنشأ على الخادم مباشرة كشيفرة SVG HTML وتعمل في كلا الجانبين.
- **الحافظة (`Clipboard`)** تعمل في المتصفح فقط. إذا استُدعيت على الخادم يُسجَّل سجل تحذير؛ وتُرجع `false` لـ `copy` و `clear`، و `null` لـ `paste`.

## 4. الأخطاء الشائعة

**`Clipboard.copy` أو `paste` ترجعان دائماً `false` / `null`.**
قد يكون الموقع مفتوحاً عبر `http://` على نطاق غير محلي أو أن المستخدم رفض إذن الحافظة. استخدم `http://localhost:8884` محلياً و `https://` عند النشر، ونفّذ الاستدعاء مباشرة داخل حدث نقر.

**لون الأيقونة لا يتطابق مع الزر أو النص.**
إذا مرّرت المعامل `color` يدوياً فإنه يتجاوز لون الكتلة الأب. اترك المعامل `color` فارغاً ليتطابق مع لون الكتلة الأب.

**لا أجد الأيقونة التي أبحث عنها داخل `Icons`.**
تستخدم Tutisella! حزمة أيقونات Phosphor. تأتي أسماء الأيقونات بصيغة سنام الجمل تبدأ بحرف صغير (`magnifyingGlass`، `house`، `arrowRight`).

## الملخص

| الحاجة | استخدم |
|---|---|
| وضع أيقونة على الشاشة | `.icon(Icons.user, size: 24)` |
| اختيار نمط الأيقونة | `weight: .bold`, `.fill`, `.duotone` |
| نسخ نص إلى الحافظة | `await Clipboard.copy('النص')` |
| قراءة نص من الحافظة | `await Clipboard.paste()` |
| إفراغ الحافظة | `await Clipboard.clear()` |