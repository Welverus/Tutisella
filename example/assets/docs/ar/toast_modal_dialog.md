# Toast و Modal و Dialog

لعرض نتيجة إجراء للمستخدم، أو فتح قائمة خيارات من الأسفل، أو إظهار نافذة تأكيد في وسط الصفحة، لا حاجة لإفساد تخطيط الصفحة. توفر Tutisella! هذه العناصر كطبقات عائمة فوق الصفحة.

| الأداة | متى تُستخدم؟ |
|---|---|
| `showToast` | لعرض إشعار قصير للمعلومات أو النجاح أو الخطأ. |
| `showModal` | لعرض قائمة أزرار أو إجراءات تفتح من أسفل الشاشة. |
| `showDialog` | لفتح نافذة تأكيد أو معلومات بمحتوى مخصص في وسط الشاشة. |

لا تختفي هذه البنى الثلاث عند استدعاء `setState()` وتحافظ على موضعها في الصفحة الحالية. يمكنك أيضًا التحديث عبر `State` بإعطاء `id` للكتل الموجودة بالداخل.

## 1. إشعارات Toast

يمكنك استخدام الدوال المساعدة الجاهزة للرسائل السريعة.

```dart
.button(
  text: 'حفظ',
  onClick: (details) {
    showSuccessToast('تم حفظ التغييرات.');
  },
)
```

توجد أربعة أنواع جاهزة من الإشعارات. يظهر كل منها مع شريط ملون على حافته اليسرى.

| الدالة | اللون | الاستخدام |
|---|---|---|
| `showSuccessToast` | أخضر | عملية ناجحة |
| `showErrorToast` | أحمر | حالة خطأ |
| `showWarningToast` | برتقالي | تحذير |
| `showInfoToast` | أزرق | معلومات عامة |

تقبل جميعها المعاملين `position` و `duration`.

```dart
showErrorToast(
  'تعذر إنشاء الاتصال.',
  position: .topRight,
  duration: Duration(seconds: 3),
);
```

### Toast بمحتوى مخصص

استخدم `showToast` لعرض أي `Block` بدلًا من النص أو لإدارة جميع الإعدادات.

```dart
showToast(
  content: .row(
    gap: .px(8),
    contents: [
      .p('تم رفع الملف.'),
      .button(
        text: 'تراجع',
        onClick: (details) {
          print('تم التراجع.');
        },
      ),
    ],
  ),
  position: .bottomRight,
  duration: Duration(seconds: 6),
);
```

| المعامل | الافتراضي | الوصف |
|---|---|---|
| `content` | مطلوب | الكتلة التي ستظهر داخل الإشعار. |
| `position` | `bottomCenter` | الموضع على الشاشة. |
| `duration` | 5 ثوانٍ | مدة الإغلاق التلقائي. |
| `animationDuration` | 400 مللي ثانية | مدة الفتح والإغلاق. |
| `autoDismiss` | `true` | هل يُغلق تلقائيًا عند انتهاء المدة؟ |
| `swipeToDismiss` | `true` | هل يمكن إغلاقه بالسحب جانبًا؟ |
| `pauseOnHover` | `true` | هل تتوقف المدة مؤقتًا عند تمرير الفأرة فوقه؟ |
| `showCloseButton` | `true` | هل يظهر زر الإغلاق على اليمين؟ |
| `decoration` | `null` | خصائص CSS إضافية لصندوق الإشعار. |
| `onTap` | `null` | يعمل عند النقر على الإشعار. |
| `onClose` | `null` | يعمل عند إغلاق الإشعار بالكامل. |

### مواضع الإشعارات (ToastPosition)

| القيمة | الموضع |
|---|---|
| `ToastPosition.topLeft` | أعلى اليسار |
| `ToastPosition.topCenter` | أعلى الوسط |
| `ToastPosition.topRight` | أعلى اليمين |
| `ToastPosition.bottomLeft` | أسفل اليسار |
| `ToastPosition.bottomCenter` | أسفل الوسط |
| `ToastPosition.bottomRight` | أسفل اليمين |

### إغلاق الإشعار برمجيًا

تُرجع `showToast` والمساعدات الجاهزة معرّف الإشعار (`String?`). يمكنك إغلاق الإشعار في أي وقت باستخدام هذا المعرّف.

```dart
final toastId = showInfoToast(
  'جارٍ التحميل...',
  duration: Duration(seconds: 30),
);

removeToast(toastId);
```

لإغلاق جميع الإشعارات في الصفحة دفعة واحدة، يُستخدم `removeAllToasts()`.

## 2. Modal (القائمة السفلية)

`showModal` هي قائمة خيارات تنزلق للأعلى من أسفل الشاشة. وهي مناسبة بشكل خاص لقوائم الإجراءات.

```dart
.button(
  text: 'الإجراءات',
  onClick: (details) async {
    final secim = await showModal(
      title: 'إجراءات الملف',
      buttons: [
        modalButton(
          'تعديل',
          result: 'edit',
        ),
        modalButton(
          'حذف',
          result: 'delete',
          decoration: Decoration(color: Color(0xEF4444)),
        ),
      ],
    );
    if (secim == 'delete') {
      showWarningToast('تم اختيار الحذف.');
    }
  },
)
```

تُرجع `showModal` كائن `Future`. عند الضغط على أي زر، تعود قيمة `result` الخاصة بذلك الزر. وإذا أغلقها المستخدم بالنقر خارجها أو بمفتاح `Esc`، تعود `null`.

### modalButton

تُنشئ `modalButton` زرًا جاهزًا متوافقًا داخل القائمة السفلية. عند النقر عليه، يغلق القائمة بقيمة `result` ويشغّل الدالة `onTap` إن وجدت.

| المعامل | النوع | الوصف |
|---|---|---|
| `text` | `String` | نص الزر. مطلوب. |
| `icon` | `Block?` | أيقونة أو كتلة تظهر على يسار النص. |
| `decoration` | `Decoration?` | إعدادات مظهر إضافية. |
| `onTap` | `Function?` | إجراء إضافي يعمل عند النقر. |
| `result` | `dynamic` | القيمة المُرجعة من `showModal`. |

### معاملات showModal

| المعامل | الافتراضي | الوصف |
|---|---|---|
| `title` | مطلوب | العنوان أعلى القائمة. |
| `buttons` | مطلوب | قائمة الكتل التي ستُرتب داخل القائمة. |
| `decoration` | `null` | خصائص CSS إضافية لجسم القائمة. |
| `titleDecoration` | `null` | خصائص CSS إضافية لنص العنوان. |
| `maxHeight` | `70` | الارتفاع الأقصى للقائمة (نسبة مئوية من الشاشة، بين 10 و 100). |
| `dismissible` | `true` | هل تُغلق عند النقر على الخلفية؟ |
| `closeOnEscape` | `true` | هل تُغلق بمفتاح `Esc`؟ |
| `animationDuration` | 300 مللي ثانية | مدة الفتح والإغلاق. |

إذا كنت تستخدم زرًا مخصصًا خاصًا بك، يمكنك استدعاء `closeModal(deger)` لإغلاق القائمة السفلية.

```dart
closeModal('موافق');
```

## 3. Dialog (النافذة الوسطى)

`showDialog` هي نافذة بمحتوى حر تفتح في وسط الصفحة. تُستخدم لطلب التأكيد أو عرض تحذير أو احتواء نموذج بداخلها.

```dart
.button(
  text: 'حذف الحساب',
  onClick: (details) async {
    final onay = await showDialog(
      label: 'تأكيد الحذف',
      content: .column(
        gap: .px(16),
        decoration: Decoration(
          width: .px(320),
        ),
        contents: [
          .h3('هل أنت متأكد؟'),
          .p('لا يمكن التراجع عن هذا الإجراء.'),
          .row(
            gap: .px(8),
            contents: [
              .button(
                text: 'إلغاء',
                onClick: (details) => closeDialog(false),
              ),
              .button(
                text: 'نعم، احذف',
                decoration: Decoration(backgroundColor: Color(0xEF4444)),
                onClick: (details) => closeDialog(true),
              ),
            ],
          ),
        ],
      ),
    );
    if (onay == true) {
      showSuccessToast('تم حذف الحساب.');
    }
  },
)
```

تُرجع `showDialog` كائن `Future` أيضًا. القيمة التي ترسلها عبر `closeDialog(deger)` تصل كنتيجة لتعبير `await showDialog(...)`. وإذا أغلق المستخدم النافذة بنفسه، تعود `null`.

### معاملات showDialog

| المعامل | الافتراضي | الوصف |
|---|---|---|
| `content` | مطلوب | الكتلة التي ستظهر داخل النافذة. |
| `dismissible` | `true` | هل تُغلق عند النقر على الخلفية؟ |
| `closeOnEscape` | `true` | هل تُغلق بمفتاح `Esc`؟ |
| `animationDuration` | 200 مللي ثانية | مدة الفتح والإغلاق. |
| `label` | `'Dialog'` | تسمية إمكانية الوصول لقارئات الشاشة. |

> أثناء فتح Modal أو Dialog، يتم قفل تمرير الصفحة الخلفية تلقائيًا. وعند إغلاق النافذة، يُرفع القفل.

## 4. التنسيق المشترك عبر السمة

يمكنك تحديد النمط الافتراضي لجميع الإشعارات والقوائم السفلية والنوافذ الحوارية من مكان واحد عبر `TutisellaTheme`.

```dart
final theme = TutisellaTheme(
  toast: Decoration(
    borderRadius: .px(14),
  ),
  modal: Decoration(
    backgroundColor: Color(0x141414),
  ),
  dialog: Decoration(
    borderRadius: .px(16),
    padding: .px(24),
  ),
);
```

## 5. تقليل الحركة والانتقال بين الصفحات

- إذا كان إعداد تقليل الحركة مفعّلًا في نظام تشغيل المستخدم، تتم حركات فتح Modal و Dialog في زمن صفري.
- عند الانتقال إلى صفحة أخرى باستخدام `Navigator`، تُغلق تلقائيًا جميع نوافذ Toast و Modal و Dialog المفتوحة.

## 6. الخادم والعميل

تعمل هذه النوافذ والإشعارات في المتصفح فقط.

- إذا تم استدعاء `showToast` و `showModal` و `showDialog` على جانب الخادم، يُسجّل تنبيه تحذيري وتُرجع `null`.
- لا تفعل `removeToast` و `removeAllToasts` و `closeModal` و `closeDialog` أي شيء على الخادم.

لذلك، استخدم هذه الدوال فقط في أحداث جانب المتصفح مثل النقر أو إرسال النموذج أو `pageStarted`.

## 7. أخطاء شائعة

**استدعيت `showDialog` أو `showModal` لكن السطر التالي نُفّذ قبل إغلاق النافذة.**
لانتظار النتيجة، يجب إضافة `await` قبل الاستدعاء وإضافة `async` قبل دالة الحدث.

**بدلًا من زر الإغلاق داخل `showToast`، تم تشغيل حدث النقر على الإشعار بالكامل أيضًا.**
زر الإغلاق المدمج يوقف انتشار الحدث بنفسه. إذا وضعت زرًا خاصًا بك داخل `content` وكان `onTap` معرفًا، فاستدعِ `details.stopPropagation()` داخل الزر.

**لا أريد أن تُغلق النافذة عند نقر المستخدم خارجها.**
في نافذة تأكيد إلزامية، مرّر `dismissible: false` و `closeOnEscape: false`. وأدر الإغلاق فقط عبر أزرارك باستخدام `closeDialog(...)` أو `closeModal(...)`.

**استدعيتها داخل `builder` لكن لم يظهر شيء.**
تعمل `builder` على الخادم وأثناء الرسم. لعرض إشعار أو نافذة، استخدم دوال الأحداث أو دورة حياة `pageStarted`.

## الملخص

| الحاجة | استخدم |
|---|---|
| إشعار حالة سريع | `showSuccessToast`, `showErrorToast`, `showWarningToast`, `showInfoToast` |
| إشعار قابل للتخصيص | `showToast`, `removeToast`, `removeAllToasts` |
| قائمة خيارات تفتح من الأسفل | `showModal`, `modalButton`, `closeModal` |
| نافذة مخصصة تفتح في الوسط | `showDialog`, `closeDialog` |
| إعطاء نمط عام عبر السمة | `TutisellaTheme(toast: ..., modal: ..., dialog: ...)` |
