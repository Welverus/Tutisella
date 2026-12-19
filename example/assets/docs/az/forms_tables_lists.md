# Forma, Cədvəl və Siyahı

Veb tətbiqlərinin böyük hissəsi istifadəçidən məlumat almaq, bu məlumatları nizamlı şəkildə göstərmək və maddələr halında siyahılamaq üzərində qurulur. Tutisella! bunun üçün birbaşa HTML strukturuna uyğun gələn `Form`, `Table` və `ListView` bloklarını təqdim edir.

| Sinif | Qısayollar | Nə üçün istifadə olunur? |
|---|---|---|
| `Form` | `.form`, `.fieldset`, `.legend`, `.formLabel`, `.output` | İstifadəçidən məlumat toplamaq, qruplaşdırmaq və yoxlamaq. |
| `Table` | `.table`, `.tableRow`, `.tableHeader`, `.tableCell` | Sətir və sütunlardan ibarət məlumat cədvəlləri. |
| `ListView` | `.unordered`, `.ordered`, `.item`, `.description` | Sırasız, sıralı və izahlı siyahılar. |

## 1. Formalar

Forma yaratmaq üçün `Block.form(...)` və ya `.form(...)` istifadə olunur. İçərisinə daxiletmə sahələri, etiketlər və göndərmə düyməsi yerləşdirilir.

### Forma komponentləri

| Blok | İzah |
|---|---|
| `.form(...)` | Forma konteyneri (`method` standart olaraq `'post'`). |
| `.fieldset(...)` | Əlaqəli sahələri qruplaşdırır, `disabled` ilə toplu şəkildə bağlana bilər. |
| `.legend(...)` | `fieldset` qrupuna başlıq verir. |
| `.formLabel(...)` | `forId` ilə bir daxiletmə sahəsinə etiket bağlayır. |
| `.output(...)` | Hesablama və ya əməliyyat nəticəsini göstərir. |
| `.submit(...)` | Formanı göndərən düymə (`type="submit"`). |
| `.reset(...)` | Formanı sıfırlayan düymə (`type="reset"`). |

### Tətbiqi nümunə: Qeydiyyat forması

Brauzerdə səhifənin yenidən yüklənməsinin qarşısını almaq üçün `onSubmit` daxilində `details.preventDefault()` çağırılır. Dəyərlər `State('id').getValue()` ilə oxunur və ya `Client.send()` ilə serverə göndərilir.

```dart
.form(
  onSubmit: (details) async {
    details.preventDefault();
    final name = State('full-name').getValue() ?? '';
    final email = State('user-email').getValue() ?? '';
    final role = State('user-role').getValue() ?? 'member';
    final accepted = State('terms').getChecked() ?? false;
    if (name.trim().isEmpty) {
      showWarningToast('Ad və soyad boş buraxıla bilməz.');
      State('full-name').focus();
      return;
    }
    if (!accepted) {
      showWarningToast('Şərtləri təsdiqləməlisən.');
      return;
    }
    final result = await Client.send('/api/register', {
      'name': name.trim(),
      'email': email.trim(),
      'role': role,
    });
    if (result != null && result['ok'] == true) {
      showSuccessToast('Qeydiyyat tamamlandı.');
    } else {
      showErrorToast('Qeydiyyat zamanı xəta baş verdi.');
    }
  },
  contents: [
    .fieldset(
      contents: [
        .legend('Hesab Məlumatları'),
        .column(
          gap: .px(12),
          contents: [
            .formLabel('Ad Soyad', forId: 'full-name'),
            .inputText(
              id: 'full-name',
              name: 'name',
              placeholder: 'Adın və soyadın',
              isRequired: true,
            ),
            .formLabel('E-poçt', forId: 'user-email'),
            .email(
              id: 'user-email',
              name: 'email',
              placeholder: 'numune@sayt.az',
              isRequired: true,
            ),
            .formLabel('Rol', forId: 'user-role'),
            .select(
              id: 'user-role',
              name: 'role',
              contents: [
                .option('Üzv', value: 'member', selected: true),
                .option('Müəllif', value: 'author'),
                .option('İdarəçi', value: 'admin'),
              ],
            ),
            .row(
              gap: .px(8),
              crossAlignment: .center,
              contents: [
                .checkbox(id: 'terms', name: 'terms', isRequired: true),
                .formLabel('İstifadə şərtlərini qəbul edirəm', forId: 'terms'),
              ],
            ),
            .row(
              gap: .px(8),
              contents: [
                .submit('Qeydiyyatdan keç'),
                .reset('Təmizlə'),
              ],
            ),
          ],
        ),
      ],
    ),
  ],
)
```

### Seçim siyahısını qruplaşdırma (.optionGroup)

Uzun `.select(...)` siyahılarını mövzulara ayırmaq üçün `.optionGroup` istifadə edə bilərsən.

```dart
.select(
  id: 'city',
  contents: [
    .optionGroup(
      label: 'Mərmərə',
      contents: [
        .option('İstanbul', value: '34'),
        .option('Bursa', value: '16'),
      ],
    ),
    .optionGroup(
      label: 'Mərkəzi Anadolu',
      contents: [
        .option('Ankara', value: '06'),
        .option('Konya', value: '42'),
      ],
    ),
  ],
)
```

### Anlıq hesablama və .output()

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
        State('total-out').setText('ƏDV daxil: ${(raw * 1.2).toStringAsFixed(2)} AZN');
      },
    ),
    .output(
      id: 'total-out',
      forId: 'price',
      value: 'ƏDV daxil: 120.00 AZN',
    ),
  ],
)
```

## 2. Cədvəllər

Cədvəllər `Table.create` (`.table`) vasitəsilə qurulur. `headers`, `rows`, `footer` və `caption` parametrlərini bir yerdən verə bilərsən.

### Cədvəl komponentləri

| Blok | HTML qarşılığı | İzah |
|---|---|---|
| `.table(...)` | `table` | `rows` məcburidir. `headers`, `footer`, `caption` istəyə bağlıdır. |
| `.tableRow(...)` | `tr` | Bir cədvəl sətri. `onClick` dəstəkləyir. |
| `.tableHeader(...)` | `th` | Başlıq xanası (`scope`, `colSpan`, `rowSpan`). |
| `.tableCell(...)` | `td` | Məlumat xanası (`colSpan`, `rowSpan`, `onClick`). |
| `.tableHead(...)` | `thead` | Əl ilə `thead` sarımaq istədikdə. |
| `.tableBody(...)` | `tbody` | Əl ilə `tbody` sarımaq istədikdə. |
| `.tableFoot(...)` | `tfoot` | Əl ilə `tfoot` sarımaq istədikdə. |

### Tətbiqi nümunə: Məhsul cədvəli

```dart
.table(
  caption: 'Aylıq Satış Xülasəsi',
  headers: [
    .tableRow(
      contents: [
        .tableHeader('Məhsul', scope: 'col'),
        .tableHeader('Say', scope: 'col'),
        .tableHeader('Məbləğ', scope: 'col'),
      ],
    ),
  ],
  rows: [
    .tableRow(
      onClick: (details) => showInfoToast('Dəftər sətri seçildi.'),
      contents: [
        .tableCell(text: 'Dəftər'),
        .tableCell(text: '12'),
        .tableCell(text: '600 AZN'),
      ],
    ),
    .tableRow(
      contents: [
        .tableCell(text: 'Qələm'),
        .tableCell(text: '30'),
        .tableCell(text: '450 AZN'),
      ],
    ),
  ],
  footer: [
    .tableRow(
      contents: [
        .tableHeader('Cəmi', scope: 'row', colSpan: 2),
        .tableCell(text: '1050 AZN'),
      ],
    ),
  ],
)
```

`.tableCell` içinə yalnız `text` deyil, `contents` parametri ilə düymə, nişan və ya başqa bloklar da qoya bilərsən.

```dart
.tableCell(
  contents: [
    .button(
      text: 'Düzəliş et',
      onClick: (details) {
        details.stopPropagation();
        print('Düzəliş et klikləndi.');
      },
    ),
  ],
)
```

Sətrin özündə də `onClick` varsa, xana daxilindəki düymənin sətir kliklənməsini işə salmaması üçün `details.stopPropagation()` çağır.

## 3. Siyahılar (ListView)

Tutisella! üç növ siyahı təqdim edir: sırasız (`ul`), sıralı (`ol`) və tərif siyahısı (`dl`).

### Sırasız siyahı (.unordered)

```dart
.unordered(
  contents: [
    .item(text: 'Dart SDK'),
    .item(text: 'Tutisella paketi'),
    .item(
      contents: [
        .link('/docs/quick-started', text: 'Sürətli Başlanğıc'),
      ],
    ),
  ],
)
```

### Sıralı siyahı (.ordered)

`start` başlanğıc nömrəsini, `type` nömrələmə formatını (`'1'`, `'a'`, `'A'`, `'i'`, `'I'`), `reversed` isə tərs sıralamanı müəyyən edir.

```dart
.ordered(
  start: 1,
  type: '1',
  contents: [
    .item(text: 'Layihəni yarat'),
    .item(text: 'Səhifələri app.dart içinə əlavə et'),
    .item(text: 'Serveri işə sal'),
  ],
)
```

### Kliklənə bilən siyahı elementi

Hər `.item(...)` öz `onClick` hadisəsini qəbul edə bilər.

```dart
String selectedItem = 'Hələ seçilməyib';

.column(
  gap: .px(8),
  contents: [
    .p('Seçim: $selectedItem'),
    .unordered(
      contents: [
        for (final name in ['Alma', 'Armud', 'Banan'])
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

### İzahlı siyahı (.description)

Termin və izah cütlərini göstərmək üçün `.description`, `.term` və `.definition` istifadə olunur.

```dart
.description(
  contents: [
    .term('Page'),
    .definition('Tətbiqdəki tək bir ünvanı və onun məzmununu təmsil edir.'),
    .term('Block'),
    .definition('Səhifədə görünən hər bir interfeys hissəsinin əsas quruluş daşıdır.'),
  ],
)
```

## 4. Server və müştəri

Forma, cədvəl və siyahı bloklarının hamısı serverdə etibarlı HTML teqləri kimi yaradılır. `onSubmit`, `onInput`, `onChange` və `onClick` kimi hadisələr isə brauzerdə işləyir.

## 5. Tez-tez edilən səhvlər

**Göndər düyməsinə basdıqda səhifə tamamilə yenilənir.**
`.form` daxilində `onSubmit` təyin edərkən ilk sətirdə `details.preventDefault()` çağırmağı unutmusan. Brauzer standart olaraq formanı yeni səhifə sorğusu ilə göndərir.

**`.formLabel` yazısına kliklədikdə daxiletmə sahəsinə fokuslanmır.**
`.formLabel` daxilindəki `forId` dəyərinin müvafiq daxiletmə sahəsindəki `id` ilə eynilə eyni olduğundan əmin ol.

**Cədvəl xanasındakı düyməyə kliklədikdə sətrin `onClick` hadisəsi də işləyir.**
Xanadakı düymənin `onClick` idarəedicisində `details.stopPropagation()` çağır.

**Cədvəl başlıqları sütunlarla uyğunlaşmır.**
`headers` daxilindəki sətirlərin xana sayı ilə `rows` daxilindəki xana saylarının (və ya `colSpan` cəmlərinin) bərabər olduğundan əmin ol.

## Xülasə

| Ehtiyac | İstifadə et |
|---|---|
| Forma yaratmaq və göndərməni idarə etmək | `.form`, `onSubmit` + `details.preventDefault()` |
| Sahələri etiketləmək və qruplaşdırmaq | `.formLabel`, `.fieldset`, `.legend`, `.output` |
| Seçim qutusu və qrup yaratmaq | `.select`, `.option`, `.optionGroup` |
| Cədvəl yaratmaq | `.table`, `.tableRow`, `.tableHeader`, `.tableCell` |
| Sıralı və ya sırasız siyahı qurmaq | `.ordered`, `.unordered`, `.item` |
| Termin və izah siyahılamaq | `.description`, `.term`, `.definition` |
