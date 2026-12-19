# Form, Tablo ve Liste

Web uygulamalarının büyük bölümü kullanıcıdan veri almak, bu verileri düzenli biçimde göstermek ve maddeler halinde listelemek üzerine kuruludur. Tutisella!, bunun için doğrudan HTML yapısına karşılık gelen `Form`, `Table` ve `ListView` bloklarını sunar.

| Sınıf | Kısayollar | Ne için kullanılır? |
|---|---|---|
| `Form` | `.form`, `.fieldset`, `.legend`, `.formLabel`, `.output` | Kullanıcıdan veri toplama, gruplama ve doğrulama. |
| `Table` | `.table`, `.tableRow`, `.tableHeader`, `.tableCell` | Satır ve sütunlardan oluşan veri tabloları. |
| `ListView` | `.unordered`, `.ordered`, `.item`, `.description` | Sırasız, sıralı ve açıklamalı listeler. |

## 1. Formlar

Form oluşturmak için `Block.form(...)` veya `.form(...)` kullanılır. İçine girdi alanları, etiketler ve gönderme butonu yerleştirilir.

### Form bileşenleri

| Blok | Açıklama |
|---|---|
| `.form(...)` | Form kapsayıcısı (`method` varsayılan `'post'`). |
| `.fieldset(...)` | İlişkili alanları gruplandırır, `disabled` ile topluca kapatılabilir. |
| `.legend(...)` | `fieldset` grubuna başlık verir. |
| `.formLabel(...)` | `forId` ile bir girdi alanına etiket bağlar. |
| `.output(...)` | Hesaplama veya işlem sonucunu gösterir. |
| `.submit(...)` | Formu gönderen buton (`type="submit"`). |
| `.reset(...)` | Formu sıfırlayan buton (`type="reset"`). |

### Uygulamalı örnek: Kayıt formu

Tarayıcıda sayfanın yeniden yüklenmesini önlemek için `onSubmit` içinde `details.preventDefault()` çağırılır. Değerler `State('id').getValue()` ile okunur veya `Client.send()` ile sunucuya gönderilir.

```dart
.form(
  onSubmit: (details) async {
    details.preventDefault();
    final name = State('full-name').getValue() ?? '';
    final email = State('user-email').getValue() ?? '';
    final role = State('user-role').getValue() ?? 'member';
    final accepted = State('terms').getChecked() ?? false;
    if (name.trim().isEmpty) {
      showWarningToast('Ad soyad boş bırakılamaz.');
      State('full-name').focus();
      return;
    }
    if (!accepted) {
      showWarningToast('Koşulları onaylamalısın.');
      return;
    }
    final result = await Client.send('/api/register', {
      'name': name.trim(),
      'email': email.trim(),
      'role': role,
    });
    if (result != null && result['ok'] == true) {
      showSuccessToast('Kayıt tamamlandı.');
    } else {
      showErrorToast('Kayıt sırasında hata oluştu.');
    }
  },
  contents: [
    .fieldset(
      contents: [
        .legend('Hesap Bilgileri'),
        .column(
          gap: .px(12),
          contents: [
            .formLabel('Ad Soyad', forId: 'full-name'),
            .inputText(
              id: 'full-name',
              name: 'name',
              placeholder: 'Adın ve soyadın',
              isRequired: true,
            ),
            .formLabel('E-posta', forId: 'user-email'),
            .email(
              id: 'user-email',
              name: 'email',
              placeholder: 'ornek@site.com',
              isRequired: true,
            ),
            .formLabel('Rol', forId: 'user-role'),
            .select(
              id: 'user-role',
              name: 'role',
              contents: [
                .option('Üye', value: 'member', selected: true),
                .option('Yazar', value: 'author'),
                .option('Yönetici', value: 'admin'),
              ],
            ),
            .row(
              gap: .px(8),
              crossAlignment: .center,
              contents: [
                .checkbox(id: 'terms', name: 'terms', isRequired: true),
                .formLabel('Kullanım koşullarını kabul ediyorum', forId: 'terms'),
              ],
            ),
            .row(
              gap: .px(8),
              contents: [
                .submit('Kayıt Ol'),
                .reset('Temizle'),
              ],
            ),
          ],
        ),
      ],
    ),
  ],
)
```

### Seçim listesi gruplama (.optionGroup)

Uzun `.select(...)` listelerini konulara ayırmak için `.optionGroup` kullanabilirsin.

```dart
.select(
  id: 'city',
  contents: [
    .optionGroup(
      label: 'Marmara',
      contents: [
        .option('İstanbul', value: '34'),
        .option('Bursa', value: '16'),
      ],
    ),
    .optionGroup(
      label: 'İç Anadolu',
      contents: [
        .option('Ankara', value: '06'),
        .option('Konya', value: '42'),
      ],
    ),
  ],
)
```

### Anlık hesaplama ve .output()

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
        State('total-out').setText('KDV Dahil: ${(raw * 1.2).toStringAsFixed(2)} TL');
      },
    ),
    .output(
      id: 'total-out',
      forId: 'price',
      value: 'KDV Dahil: 120.00 TL',
    ),
  ],
)
```

## 2. Tablolar

Tablolar `Table.create` (`.table`) üzerinden kurulur. `headers`, `rows`, `footer` ve `caption` parametrelerini tek yerden verebilirsin.

### Tablo bileşenleri

| Blok | HTML karşılığı | Açıklama |
|---|---|---|
| `.table(...)` | `table` | `rows` zorunludur. `headers`, `footer`, `caption` isteğe bağlıdır. |
| `.tableRow(...)` | `tr` | Bir tablo satırı. `onClick` destekler. |
| `.tableHeader(...)` | `th` | Başlık hücresi (`scope`, `colSpan`, `rowSpan`). |
| `.tableCell(...)` | `td` | Veri hücresi (`colSpan`, `rowSpan`, `onClick`). |
| `.tableHead(...)` | `thead` | Elle `thead` sarmalamak istediğinde. |
| `.tableBody(...)` | `tbody` | Elle `tbody` sarmalamak istediğinde. |
| `.tableFoot(...)` | `tfoot` | Elle `tfoot` sarmalamak istediğinde. |

### Uygulamalı örnek: Ürün tablosu

```dart
.table(
  caption: 'Aylık Satış Özeti',
  headers: [
    .tableRow(
      contents: [
        .tableHeader('Ürün', scope: 'col'),
        .tableHeader('Adet', scope: 'col'),
        .tableHeader('Tutar', scope: 'col'),
      ],
    ),
  ],
  rows: [
    .tableRow(
      onClick: (details) => showInfoToast('Defter satırı seçildi.'),
      contents: [
        .tableCell(text: 'Defter'),
        .tableCell(text: '12'),
        .tableCell(text: '600 TL'),
      ],
    ),
    .tableRow(
      contents: [
        .tableCell(text: 'Kalem'),
        .tableCell(text: '30'),
        .tableCell(text: '450 TL'),
      ],
    ),
  ],
  footer: [
    .tableRow(
      contents: [
        .tableHeader('Toplam', scope: 'row', colSpan: 2),
        .tableCell(text: '1050 TL'),
      ],
    ),
  ],
)
```

`.tableCell` içine yalnızca `text` değil, `contents` parametresiyle buton, simge veya başka bloklar da koyabilirsin.

```dart
.tableCell(
  contents: [
    .button(
      text: 'Düzenle',
      onClick: (details) {
        details.stopPropagation();
        print('Düzenle tıklandı.');
      },
    ),
  ],
)
```

Satırın kendisinde de `onClick` varsa, hücre içindeki butonun satır tıklamasını tetiklememesi için `details.stopPropagation()` çağır.

## 3. Listeler (ListView)

Tutisella! üç tür liste sunar: sırasız (`ul`), sıralı (`ol`) ve tanım listesi (`dl`).

### Sırasız liste (.unordered)

```dart
.unordered(
  contents: [
    .item(text: 'Dart SDK'),
    .item(text: 'Tutisella paketi'),
    .item(
      contents: [
        .link('/docs/quick-started', text: 'Hızlı Başlangıç'),
      ],
    ),
  ],
)
```

### Sıralı liste (.ordered)

`start` başlangıç numarasını, `type` numaralandırma biçimini (`'1'`, `'a'`, `'A'`, `'i'`, `'I'`), `reversed` ise ters sıralamayı belirler.

```dart
.ordered(
  start: 1,
  type: '1',
  contents: [
    .item(text: 'Projeyi oluştur'),
    .item(text: 'Sayfaları app.dart içine ekle'),
    .item(text: 'Sunucuyu başlat'),
  ],
)
```

### Tıklanabilir liste öğesi

Her `.item(...)` kendi `onClick` olayını alabilir.

```dart
String selectedItem = 'Henüz seçilmedi';

.column(
  gap: .px(8),
  contents: [
    .p('Seçim: $selectedItem'),
    .unordered(
      contents: [
        for (final name in ['Elma', 'Armut', 'Muz'])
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

### Açıklama listesi (.description)

Terim ve açıklama çiftleri göstermek için `.description`, `.term` ve `.definition` kullanılır.

```dart
.description(
  contents: [
    .term('Page'),
    .definition('Uygulamadaki tek bir adresi ve içeriğini temsil eder.'),
    .term('Block'),
    .definition('Sayfada görünen her arayüz parçasının temel yapı taşıdır.'),
  ],
)
```

## 4. Sunucu ve istemci

Form, tablo ve liste bloklarının tamamı sunucuda geçerli HTML etiketleri olarak oluşturulur. `onSubmit`, `onInput`, `onChange` ve `onClick` gibi olaylar ise tarayıcıda çalışır.

## 5. Sık yapılan hatalar

**Gönder butonuna basınca sayfa tamamen yenileniyor.**
`.form` içinde `onSubmit` tanımlarken ilk satırda `details.preventDefault()` çağırmayı unutmuşsundur. Tarayıcı varsayılan olarak formu yeni sayfa isteğiyle gönderir.

**`.formLabel` yazısına tıklayınca girdi alanına odaklanmıyor.**
`.formLabel` içindeki `forId` değerinin, ilgili girdi alanındaki `id` ile birebir aynı olduğundan emin ol.

**Tablo hücresindeki butona tıklayınca satırın `onClick` olayı da çalışıyor.**
Hücredeki butonun `onClick` işleyicisinde `details.stopPropagation()` çağır.

**Tablo başlıkları sütunlarla hizalanmıyor.**
`headers` içindeki satırların hücre sayısıyla `rows` içindeki hücre sayılarının (veya `colSpan` toplamlarının) eşit olduğundan emin ol.

## Özet

| İhtiyaç | Kullan |
|---|---|
| Form oluşturmak ve gönderimi yönetmek | `.form`, `onSubmit` + `details.preventDefault()` |
| Alanları etiketlemek ve gruplamak | `.formLabel`, `.fieldset`, `.legend`, `.output` |
| Seçim kutusu ve grup oluşturmak | `.select`, `.option`, `.optionGroup` |
| Tablo oluşturmak | `.table`, `.tableRow`, `.tableHeader`, `.tableCell` |
| Sıralı veya sırasız liste kurmak | `.ordered`, `.unordered`, `.item` |
| Terim ve açıklama listelemek | `.description`, `.term`, `.definition` |