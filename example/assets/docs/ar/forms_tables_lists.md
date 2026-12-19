# النماذج والجداول والقوائم

تعتمد معظم تطبيقات الويب على استقبال البيانات من المستخدم، وعرض هذه البيانات بشكل منظم، وسردها في قوائم مرتبة. توفر Tutisella! لهذا الغرض كتل `Form` و`Table` و`ListView` التي تقابل بنية HTML مباشرة.

| الفئة | الاختصارات | فيما تُستخدم؟ |
|---|---|---|
| `Form` | `.form`, `.fieldset`, `.legend`, `.formLabel`, `.output` | جمع البيانات من المستخدم، وتجميعها، والتحقق منها. |
| `Table` | `.table`, `.tableRow`, `.tableHeader`, `.tableCell` | جداول البيانات المكونة من صفوف وأعمدة. |
| `ListView` | `.unordered`, `.ordered`, `.item`, `.description` | القوائم غير المرتبة والمرتبة وقوائم الوصف. |

## 1. النماذج

لإنشاء نموذج يُستخدم `Block.form(...)` أو `.form(...)`. وتوضع داخله حقول الإدخال والتسميات وزر الإرسال.

### مكونات النموذج

| الكتلة | الوصف |
|---|---|
| `.form(...)` | حاوية النموذج (`method` الافتراضي هو `'post'`). |
| `.fieldset(...)` | تجمع الحقول المرتبطة معاً، ويمكن تعطيلها دفعة واحدة عبر `disabled`. |
| `.legend(...)` | تمنح عنواناً لمجموعة `fieldset`. |
| `.formLabel(...)` | تربط تسمية بحقل إدخال عبر `forId`. |
| `.output(...)` | تعرض نتيجة عملية حسابية أو معالجة. |
| `.submit(...)` | زر إرسال النموذج (`type="submit"`). |
| `.reset(...)` | زر إعادة تعيين النموذج (`type="reset"`). |

### مثال عملي: نموذج تسجيل

لمنع إعادة تحميل الصفحة في المتصفح، يتم استدعاء `details.preventDefault()` داخل `onSubmit`. وتُقرأ القيم عبر `State('id').getValue()` أو تُرسل إلى الخادم عبر `Client.send()`.

```dart
.form(
  onSubmit: (details) async {
    details.preventDefault();
    final name = State('full-name').getValue() ?? '';
    final email = State('user-email').getValue() ?? '';
    final role = State('user-role').getValue() ?? 'member';
    final accepted = State('terms').getChecked() ?? false;
    if (name.trim().isEmpty) {
      showWarningToast('لا يمكن ترك الاسم الكامل فارغاً.');
      State('full-name').focus();
      return;
    }
    if (!accepted) {
      showWarningToast('يجب الموافقة على الشروط.');
      return;
    }
    final result = await Client.send('/api/register', {
      'name': name.trim(),
      'email': email.trim(),
      'role': role,
    });
    if (result != null && result['ok'] == true) {
      showSuccessToast('تم التسجيل بنجاح.');
    } else {
      showErrorToast('حدث خطأ أثناء التسجيل.');
    }
  },
  contents: [
    .fieldset(
      contents: [
        .legend('معلومات الحساب'),
        .column(
          gap: .px(12),
          contents: [
            .formLabel('الاسم الكامل', forId: 'full-name'),
            .inputText(
              id: 'full-name',
              name: 'name',
              placeholder: 'اسمك الكامل',
              isRequired: true,
            ),
            .formLabel('البريد الإلكتروني', forId: 'user-email'),
            .email(
              id: 'user-email',
              name: 'email',
              placeholder: 'example@site.com',
              isRequired: true,
            ),
            .formLabel('الدور', forId: 'user-role'),
            .select(
              id: 'user-role',
              name: 'role',
              contents: [
                .option('عضو', value: 'member', selected: true),
                .option('كاتب', value: 'author'),
                .option('مدير', value: 'admin'),
              ],
            ),
            .row(
              gap: .px(8),
              crossAlignment: .center,
              contents: [
                .checkbox(id: 'terms', name: 'terms', isRequired: true),
                .formLabel('أوافق على شروط الاستخدام', forId: 'terms'),
              ],
            ),
            .row(
              gap: .px(8),
              contents: [
                .submit('تسجيل'),
                .reset('مسح'),
              ],
            ),
          ],
        ),
      ],
    ),
  ],
)
```

### تجميع قائمة الاختيار (.optionGroup)

لتقسيم قوائم `.select(...)` الطويلة إلى موضوعات، يمكنك استخدام `.optionGroup`.

```dart
.select(
  id: 'city',
  contents: [
    .optionGroup(
      label: 'مرمرة',
      contents: [
        .option('إسطنبول', value: '34'),
        .option('بورصة', value: '16'),
      ],
    ),
    .optionGroup(
      label: 'وسط الأناضول',
      contents: [
        .option('أنقرة', value: '06'),
        .option('قونية', value: '42'),
      ],
    ),
  ],
)
```

### الحساب الفوري و .output()

```dart
.row(
  gap: .px(8),
  crossAlignment: .center,
  contents: [
    .number(
      id: 'price',
      value: 100,
      min: 0,
      onInput: (details) {
        final raw = num.tryParse(details.value) ?? 0;
        State('total-out').setText('شامل الضريبة: ${(raw * 1.2).toStringAsFixed(2)} ليرة');
      },
    ),
    .output(
      id: 'total-out',
      forId: 'price',
      value: 'شامل الضريبة: 120.00 ليرة',
    ),
  ],
)
```

## 2. الجداول

تُبنى الجداول عبر `Table.create` (`.table`). يمكنك تمرير المعاملات `headers` و`rows` و`footer` و`caption` من مكان واحد.

### مكونات الجدول

| الكتلة | مقابل HTML | الوصف |
|---|---|---|
| `.table(...)` | `table` | المعامل `rows` إلزامي. أما `headers` و`footer` و`caption` فهي اختيارية. |
| `.tableRow(...)` | `tr` | صف في الجدول. يدعم `onClick`. |
| `.tableHeader(...)` | `th` | خلية عنوان (`scope`, `colSpan`, `rowSpan`). |
| `.tableCell(...)` | `td` | خلية بيانات (`colSpan`, `rowSpan`, `onClick`). |
| `.tableHead(...)` | `thead` | عندما تريد تغليف `thead` يدوياً. |
| `.tableBody(...)` | `tbody` | عندما تريد تغليف `tbody` يدوياً. |
| `.tableFoot(...)` | `tfoot` | عندما تريد تغليف `tfoot` يدوياً. |

### مثال عملي: جدول المنتجات

```dart
.table(
  caption: 'ملخص المبيعات الشهري',
  headers: [
    .tableRow(
      contents: [
        .tableHeader('المنتج', scope: 'col'),
        .tableHeader('الكمية', scope: 'col'),
        .tableHeader('المبلغ', scope: 'col'),
      ],
    ),
  ],
  rows: [
    .tableRow(
      onClick: (details) => showInfoToast('تم تحديد صف الدفتر.'),
      contents: [
        .tableCell(text: 'دفتر'),
        .tableCell(text: '12'),
        .tableCell(text: '600 ليرة'),
      ],
    ),
    .tableRow(
      contents: [
        .tableCell(text: 'قلم'),
        .tableCell(text: '30'),
        .tableCell(text: '450 ليرة'),
      ],
    ),
  ],
  footer: [
    .tableRow(
      contents: [
        .tableHeader('الإجمالي', scope: 'row', colSpan: 2),
        .tableCell(text: '1050 ليرة'),
      ],
    ),
  ],
)
```

لا يقتصر ما يمكنك وضعه داخل `.tableCell` على `text` فحسب، بل يمكنك وضع أزرار أو أيقونات أو كتل أخرى عبر المعامل `contents`.

```dart
.tableCell(
  contents: [
    .button(
      text: 'تعديل',
      onClick: (details) {
        details.stopPropagation();
        print('تم النقر على تعديل.');
      },
    ),
  ],
)
```

إذا كان للصف نفسه حدث `onClick` أيضاً، فاستدعِ `details.stopPropagation()` حتى لا يؤدي النقر على الزر داخل الخلية إلى تشغيل حدث النقر الخاص بالصف.

## 3. القوائم (ListView)

تقدم Tutisella! ثلاثة أنواع من القوائم: غير مرتبة (`ul`)، ومرتبة (`ol`)، وقائمة تعريفات (`dl`).

### القائمة غير المرتبة (.unordered)

```dart
.unordered(
  contents: [
    .item(text: 'Dart SDK'),
    .item(text: 'حزمة Tutisella'),
    .item(
      contents: [
        .link('/docs/quick-started', text: 'البدء السريع'),
      ],
    ),
  ],
)
```

### القائمة المرتبة (.ordered)

يحدد `start` رقم البداية، ويحدد `type` نمط الترقيم (`'1'`, `'a'`, `'A'`, `'i'`, `'I'`)، بينما يحدد `reversed` الترتيب العكسي.

```dart
.ordered(
  start: 1,
  type: '1',
  contents: [
    .item(text: 'أنشئ المشروع'),
    .item(text: 'أضف الصفحات داخل app.dart'),
    .item(text: 'شغّل الخادم'),
  ],
)
```

### عنصر قائمة قابل للنقر

يمكن لكل `.item(...)` استقبال حدث `onClick` خاص به.

```dart
String selectedItem = 'لم يتم الاختيار بعد';

.column(
  gap: .px(8),
  contents: [
    .p('الاختيار: $selectedItem'),
    .unordered(
      contents: [
        for (final name in ['تفاح', 'كمثرى', 'موز'])
          .item(
            id: 'fruit-$name',
            text: name,
            decoration: Decoration(cursor: .pointer),
            onClick: (details) {
              selectedItem = name;
              setState();
            },
          ),
      ],
    ),
  ],
)
```

### قائمة الوصف (.description)

لعرض أزواج المصطلح والوصف، تُستخدم `.description` و`.term` و`.definition`.

```dart
.description(
  contents: [
    .term('Page'),
    .definition('يمثل مساراً واحداً في التطبيق ومحتواه.'),
    .term('Block'),
    .definition('هو اللبنة الأساسية لكل جزء من واجهة المستخدم يظهر في الصفحة.'),
  ],
)
```

## 4. الخادم والعميل

تُنشأ جميع كتل النماذج والجداول والقوائم على الخادم كوسوم HTML صالحة. أما الأحداث مثل `onSubmit` و`onInput` و`onChange` و`onClick` فتعمل في المتصفح.

## 5. الأخطاء الشائعة

**تُعاد تحميل الصفحة بالكامل عند الضغط على زر الإرسال.**
لا بد أنك نسيت استدعاء `details.preventDefault()` في السطر الأول عند تعريف `onSubmit` داخل `.form`. يقوم المتصفح افتراضياً بإرسال النموذج عبر طلب صفحة جديد.

**لا ينتقل التركيز إلى حقل الإدخال عند النقر على نص `.formLabel`.**
تأكد من أن قيمة `forId` داخل `.formLabel` مطابقة تماماً لقيمة `id` في حقل الإدخال المعني.

**عند النقر على الزر داخل خلية الجدول يعمل حدث `onClick` الخاص بالصف أيضاً.**
استدعِ `details.stopPropagation()` داخل معالج `onClick` الخاص بالزر الموجود في الخلية.

**عناوين الجدول غير محاذية للأعمدة.**
تأكد من تساوي عدد الخلايا في صفوف `headers` مع عدد الخلايا في `rows` (أو مجموع قيم `colSpan`).

## الخلاصة

| الحاجة | ما يُستخدم |
|---|---|
| إنشاء نموذج وإدارة الإرسال | `.form`, `onSubmit` + `details.preventDefault()` |
| تسمية الحقول وتجميعها | `.formLabel`, `.fieldset`, `.legend`, `.output` |
| إنشاء قائمة اختيار ومجموعة | `.select`, `.option`, `.optionGroup` |
| إنشاء جدول | `.table`, `.tableRow`, `.tableHeader`, `.tableCell` |
| بناء قائمة مرتبة أو غير مرتبة | `.ordered`, `.unordered`, `.item` |
| سرد المصطلحات والأوصاف | `.description`, `.term`, `.definition` |