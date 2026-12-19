# Seçiciler

Kullanıcıdan renk, tarih, saat, süre, sayı, liste seçimi veya dosya almak için sıfırdan pencere tasarlamana gerek yoktur. Tutisella!, tüm bu seçimler için tek bir fonksiyon çağrısıyla açılan hazır seçiciler sunar.

Her seçici `Future` döndürür. Kullanıcı seçimi onayladığında seçilen değer gelir, vazgeçerse veya pencereyi kapatırsa `null` döner.

## 1. Seçici listesi

| Kategori | Fonksiyon | Döndürdüğü tür |
|---|---|---|
| Renk | `showColorPicker` | `Color?` |
| Tarih | `showDatePicker` | `DateTime?` |
| Tarih aralığı | `showDateRangePicker` | `DateTimeRange?` |
| Tarih ve saat | `showDateTimePicker` | `DateTime?` |
| Saat | `showTimePicker` | `TimeOfDay?` |
| Süre | `showDurationPicker` | `Duration?` |
| Sayı | `showNumberPicker` | `num?` |
| Tekli öğe | `showItemPicker<T>` | `T?` |
| Çoklu öğe | `showMultiItemPicker<T>` | `List<T>?` |
| Tek dosya | `showFilePicker` | `PickedFile?` |
| Çoklu dosya | `showFilesPicker` | `List<PickedFile>?` |
| Görsel | `showImagePicker` | `PickedFile?` |

> Tüm seçiciler `await` ile beklenir. Bu yüzden onları `async` bir olay fonksiyonu içinde çağırmalısın.

## 2. Renk seçici

`showColorPicker`, kullanıcının renk paletinden veya renk kanallarından renk seçmesini sağlar.

```dart
.button(
  text: 'Renk Seç',
  onClick: (details) async {
    final color = await showColorPicker(
      initialColor: Colors.turquoise,
      enableAlpha: true,
    );
    if (color != null) {
      State('preview').setDecoration(
        Decoration(backgroundColor: color),
      );
    }
  },
)
```

| Parametre | Varsayılan | Açıklama |
|---|---|---|
| `initialColor` | `null` | Başlangıç rengi. |
| `enableAlpha` | `true` | Saydamlık (alfa) ayarını gösterir. |

## 3. Tarih, tarih aralığı ve saat seçiciler

### Tarih seçici

`firstDate` ve `lastDate` zorunludur. Seçilebilir tarih aralığını sınırlar.

```dart
final date = await showDatePicker(
  initialDate: DateTime.now(),
  firstDate: DateTime(2020),
  lastDate: DateTime(2030),
);
```

Belirli günleri devre dışı bırakmak için `selectableDayPredicate` kullanabilirsin. Örneğin hafta sonlarını kapatmak için:

```dart
final workDay = await showDatePicker(
  firstDate: DateTime(2025),
  lastDate: DateTime(2027),
  selectableDayPredicate: (day) {
    return day.weekday != DateTime.saturday && day.weekday != DateTime.sunday;
  },
);
```

### Tarih aralığı seçici

İki tarih arası bir aralık seçmek için `showDateRangePicker` kullanılır. Dönüş değeri `DateTimeRange` türündedir.

```dart
final range = await showDateRangePicker(
  firstDate: DateTime(2025),
  lastDate: DateTime(2027),
);
if (range != null) {
  print('${range.start} - ${range.end}');
  print('Toplam gün: ${range.duration.inDays}');
}
```

### Tarih ve saat seçici

Hem günü hem saati tek pencerede almak için `showDateTimePicker` kullanılır.

```dart
final dateTime = await showDateTimePicker(
  initialDate: DateTime.now(),
  firstDate: DateTime(2025),
  lastDate: DateTime(2027),
  use24HourFormat: true,
);
```

### Saat seçici

Yalnızca saat ve dakika almak için `showTimePicker` kullanılır. Dönüş değeri `TimeOfDay` türündedir.

```dart
final time = await showTimePicker(
  initialTime: TimeOfDay(hour: 9, minute: 30),
  use24HourFormat: true,
);
if (time != null) {
  print(time.format());
}
```

`TimeOfDay` ile saat (`hour`), dakika (`minute`), toplam dakika (`totalMinutes`) ve biçimli metin (`format(use24HourFormat: true)`) bilgilerine ulaşabilirsin. `TimeOfDay.now()` o anki saati verir.

## 4. Süre, sayı ve liste seçiciler

### Süre seçici

Saat, dakika veya saniye cinsinden bir süre almak için `showDurationPicker` kullanılır.

```dart
final duration = await showDurationPicker(
  initialDuration: Duration(minutes: 15),
  maxHours: 24,
);
```

### Sayı seçici

Belirli bir aralıkta ve adımda sayı seçmek için `showNumberPicker` kullanılır.

```dart
final count = await showNumberPicker(
  title: 'Adet Seç',
  initialValue: 1,
  min: 1,
  max: 20,
  step: 1,
);
```

### Tekli ve çoklu öğe seçiciler

Herhangi bir listeden tek öğe seçmek için `showItemPicker`, birden fazla öğe seçmek için `showMultiItemPicker` kullanılır.

```dart
final city = await showItemPicker<String>(
  title: 'Şehir Seç',
  items: ['İstanbul', 'Ankara', 'İzmir', 'Bursa'],
  initialValue: 'İstanbul',
  searchable: true,
);
```

Listede kendi sınıflarını kullanıyorsan ekranda nasıl görüneceğini `labelBuilder` ile belirleyebilirsin.

```dart
final selectedTags = await showMultiItemPicker<String>(
  title: 'Etiketler',
  items: ['Dart', 'Web', 'Sunucu', 'Oyun'],
  initialValues: ['Dart'],
  searchable: true,
  labelBuilder: (item) => '#$item',
);
```

`searchable: true` verildiğinde listenin üstünde arama kutusu açılır.

## 5. Dosya ve görsel seçiciler

Tarayıcıdan dosya seçmek için üç fonksiyon vardır. Bunlar seçilen dosyayı doğrudan belleğe okunabilir `PickedFile` nesneleri olarak döndürür.

```dart
final file = await showFilePicker(
  allowedExtensions: ['pdf', 'txt'],
  maxFileSize: 5 * 1024 * 1024,
);
if (file != null) {
  final bytes = await file.readBytes();
  print('${file.name} (${bytes.length} bayt)');
}
```

Birden çok dosya seçmek için `showFilesPicker` kullanılır.

```dart
final files = await showFilesPicker(
  allowedExtensions: ['png', 'jpg'],
  maxFiles: 5,
  maxFileSize: 2 * 1024 * 1024,
);
```

Yalnızca görsel dosyaları kabul etmek için `showImagePicker` vardır.

```dart
final image = await showImagePicker(
  maxFileSize: 4 * 1024 * 1024,
);
```

### PickedFile özellikleri

| Üye | Tür | Açıklama |
|---|---|---|
| `name` | `String` | Dosyanın adı. |
| `mimeType` | `String` | Tarayıcının bildirdiği dosya türü. |
| `size` | `int` | Bayt cinsinden dosya boyutu. |
| `extension` | `String` | Dosya uzantısı (küçük harfle). |
| `readBytes()` | `Future<Uint8List>` | Dosya içeriğini bayt dizisi olarak okur. |

> `showFilePicker`, `showFilesPicker` ve `showImagePicker` dosyayı yalnızca kullanıcının cihazından okur. Sunucuya yüklemek için [Dosya Yükleme](/docs/file-upload) bölümündeki `pickFile` fonksiyonunu kullan.

Dosya uzantısı izin verilen listede değilse, boyutu `maxFileSize` sınırını aşıyorsa veya `maxFiles` sınırından fazla dosya seçildiyse uyarı günlüğü yazılır ve sonuç `null` döner.

## 6. Özelleştirme: Tema, metin ve ayarlar

Dosya seçiciler dışındaki tüm seçiciler `dismissible`, `theme`, `texts` ve `settings` parametrelerini alır.

### Tek çağrıya özel ayar

```dart
final date = await showDatePicker(
  firstDate: DateTime(2020),
  lastDate: DateTime(2030),
  dismissible: false,
  theme: PickerTheme(
    primaryColor: Colors.turquoise,
    borderRadius: 16,
  ),
  texts: PickerTexts(
    title: 'Doğum Tarihi',
    cancel: 'Vazgeç',
    confirm: 'Seç',
  ),
  settings: PickerSettings(
    language: 'tr',
    mondayFirst: true,
  ),
);
```

### Tema ile tüm sayfaya uygulamak

Aynı görünüm ve dil ayarlarını her seçicide tekrar yazmak yerine `TutisellaTheme` içine koyabilirsin.

```dart
final appTheme = TutisellaTheme(
  pickerTheme: PickerTheme(
    primaryColor: Colors.turquoise,
    backgroundColor: Color(0x141414),
    textColor: Color(0xFAFAFA),
  ),
  pickerTexts: PickerTexts(
    cancel: 'İptal',
    confirm: 'Tamam',
  ),
  pickerSettings: PickerSettings(
    language: 'tr',
    dateFormat: .dayMonthYear,
    mondayFirst: true,
    use24HourFormat: true,
  ),
);
```

| Sınıf | Ne işe yarar? |
|---|---|
| `PickerTheme` | Renkler, yazı tipi, boyutlar, köşe yuvarlaklıkları ve ek `styles` kuralları. |
| `PickerTexts` | `title`, `cancel`, `confirm`, `months`, `weekdays` ve `messages` çevirileri. |
| `PickerSettings` | `language`, `dateFormat`, `mondayFirst`, `use24HourFormat`, `dismissible`. |

`language` ayarı `'tr'` ile başlıyorsa (veya sayfanın HTML dili Türkçe ise) haftanın ilk günü varsayılan olarak Pazartesi seçilir.

## 7. Sunucu ve istemci

Seçiciler yalnızca tarayıcıda çalışır. Sunucuda çağrıldıklarında uyarı günlüğü yazar ve `null` döndürürler.

Bu yüzden seçicileri yalnızca olay fonksiyonlarında veya istemci yaşam döngüsünde kullan.

## 8. Sık yapılan hatalar

**Dosya seçtim ama `showFilePicker` `null` döndürdü.**
Seçilen dosya `allowedExtensions` listesinde olmayabilir veya `maxFileSize` sınırını aşmış olabilir. Ayrıca kullanıcı pencereyi iptal ettiğinde de `null` döner.

**Özel sınıf listemde öğeler düzgün yazılmıyor.**
`showItemPicker` veya `showMultiItemPicker` içinde `labelBuilder` vererek her öğeden hangi metnin gösterileceğini belirt.

**Kullanıcı dışarı tıkladığında seçici kapanmasın istiyorum.**
`dismissible: false` ver. Böylece kullanıcı yalnızca İptal veya Onayla düğmeleriyle çıkabilir.

**Saat seçici 12 saatlik dilimle açılıyor.**
`use24HourFormat: true` ver veya `PickerSettings` üzerinden tüm uygulama için tanımla.

## Özet

| İhtiyaç | Kullan |
|---|---|
| Renk seçimi | `showColorPicker` |
| Tarih veya aralık seçimi | `showDatePicker`, `showDateRangePicker` |
| Tarih ve saat seçimi | `showDateTimePicker`, `showTimePicker` |
| Süre ve sayı seçimi | `showDurationPicker`, `showNumberPicker` |
| Listeden seçim | `showItemPicker`, `showMultiItemPicker` |
| Cihazdan dosya veya görsel okumak | `showFilePicker`, `showFilesPicker`, `showImagePicker` |
| Tüm seçicileri ortak biçimlendirmek | `TutisellaTheme` içinde `pickerTheme`, `pickerTexts`, `pickerSettings` |