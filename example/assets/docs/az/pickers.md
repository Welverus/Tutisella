# Seçicilər

İstifadəçidən rəng, tarix, saat, müddət, say, siyahı seçimi və ya fayl almaq üçün sıfırdan pəncərə dizayn etməyinə ehtiyac yoxdur. Tutisella! bütün bu seçimlər üçün tək bir funksiya çağırışı ilə açılan hazır seçicilər təqdim edir.

Hər seçici `Future` qaytarır. İstifadəçi seçimi təsdiqlədikdə seçilən dəyər gəlir, imtina edərsə və ya pəncərəni bağlayarsa `null` qayıdır.

## 1. Seçici siyahısı

| Kateqoriya | Funksiya | Qaytardığı növ |
|---|---|---|
| Rəng | `showColorPicker` | `Color?` |
| Tarix | `showDatePicker` | `DateTime?` |
| Tarix aralığı | `showDateRangePicker` | `DateTimeRange?` |
| Tarix və saat | `showDateTimePicker` | `DateTime?` |
| Saat | `showTimePicker` | `TimeOfDay?` |
| Müddət | `showDurationPicker` | `Duration?` |
| Say | `showNumberPicker` | `num?` |
| Tək element | `showItemPicker<T>` | `T?` |
| Çoxlu element | `showMultiItemPicker<T>` | `List<T>?` |
| Tək fayl | `showFilePicker` | `PickedFile?` |
| Çoxlu fayl | `showFilesPicker` | `List<PickedFile>?` |
| Şəkil | `showImagePicker` | `PickedFile?` |

> Bütün seçicilər `await` ilə gözlənilir. Buna görə onları `async` bir hadisə funksiyası daxilində çağırmalısan.

## 2. Rəng seçicisi

`showColorPicker` istifadəçinin rəng palitrasından və ya rəng kanallarından rəng seçməsini təmin edir.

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

| Parametr | Standart | İzah |
|---|---|---|
| `initialColor` | `null` | Başlanğıc rəngi. |
| `enableAlpha` | `true` | Şəffaflıq (alfa) ayarını göstərir. |

## 3. Tarix, tarix aralığı və saat seçiciləri

### Tarix seçicisi

`firstDate` və `lastDate` məcburidir. Seçilə bilən tarix aralığını məhdudlaşdırır.

```dart
final date = await showDatePicker(
  initialDate: DateTime.now(),
  firstDate: DateTime(2020),
  lastDate: DateTime(2030),
);
```

Müəyyən günləri deaktiv etmək üçün `selectableDayPredicate` istifadə edə bilərsən. Məsələn, həftə sonlarını bağlamaq üçün:

```dart
final workDay = await showDatePicker(
  firstDate: DateTime(2025),
  lastDate: DateTime(2027),
  selectableDayPredicate: (day) {
    return day.weekday != DateTime.saturday && day.weekday != DateTime.sunday;
  },
);
```

### Tarix aralığı seçicisi

İki tarix arasında bir aralıq seçmək üçün `showDateRangePicker` istifadə olunur. Qaytarılan dəyər `DateTimeRange` növündədir.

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

### Tarix və saat seçicisi

Həm günü, həm də saatı tək pəncərədə almaq üçün `showDateTimePicker` istifadə olunur.

```dart
final dateTime = await showDateTimePicker(
  initialDate: DateTime.now(),
  firstDate: DateTime(2025),
  lastDate: DateTime(2027),
  use24HourFormat: true,
);
```

### Saat seçicisi

Yalnız saat və dəqiqə almaq üçün `showTimePicker` istifadə olunur. Qaytarılan dəyər `TimeOfDay` növündədir.

```dart
final time = await showTimePicker(
  initialTime: TimeOfDay(hour: 9, minute: 30),
  use24HourFormat: true,
);
if (time != null) {
  print(time.format());
}
```

`TimeOfDay` ilə saat (`hour`), dəqiqə (`minute`), ümumi dəqiqə (`totalMinutes`) və formatlanmış mətn (`format(use24HourFormat: true)`) məlumatlarına çata bilərsən. `TimeOfDay.now()` həmin anki saatı verir.

## 4. Müddət, say və siyahı seçiciləri

### Müddət seçicisi

Saat, dəqiqə və ya saniyə cinsindən bir müddət almaq üçün `showDurationPicker` istifadə olunur.

```dart
final duration = await showDurationPicker(
  initialDuration: Duration(minutes: 15),
  maxHours: 24,
);
```

### Say seçicisi

Müəyyən bir aralıqda və addımda say seçmək üçün `showNumberPicker` istifadə olunur.

```dart
final count = await showNumberPicker(
  title: 'Adet Seç',
  initialValue: 1,
  min: 1,
  max: 20,
  step: 1,
);
```

### Təkli və çoxlu element seçiciləri

İstənilən siyahıdan tək element seçmək üçün `showItemPicker`, birdən çox element seçmək üçün `showMultiItemPicker` istifadə olunur.

```dart
final city = await showItemPicker<String>(
  title: 'Şehir Seç',
  items: ['İstanbul', 'Ankara', 'İzmir', 'Bursa'],
  initialValue: 'İstanbul',
  searchable: true,
);
```

Siyahıda öz siniflərindən istifadə edirsənsə, ekranda necə görünəcəyini `labelBuilder` ilə müəyyən edə bilərsən.

```dart
final selectedTags = await showMultiItemPicker<String>(
  title: 'Etiketler',
  items: ['Dart', 'Web', 'Sunucu', 'Oyun'],
  initialValues: ['Dart'],
  searchable: true,
  labelBuilder: (item) => '#$item',
);
```

`searchable: true` verildikdə siyahının üstündə axtarış qutusu açılır.

## 5. Fayl və şəkil seçiciləri

Brauzerdən fayl seçmək üçün üç funksiya var. Bunlar seçilən faylı birbaşa yaddaşa oxuna bilən `PickedFile` obyektləri kimi qaytarır.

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

Birdən çox fayl seçmək üçün `showFilesPicker` istifadə olunur.

```dart
final files = await showFilesPicker(
  allowedExtensions: ['png', 'jpg'],
  maxFiles: 5,
  maxFileSize: 2 * 1024 * 1024,
);
```

Yalnız şəkil fayllarını qəbul etmək üçün `showImagePicker` mövcuddur.

```dart
final image = await showImagePicker(
  maxFileSize: 4 * 1024 * 1024,
);
```

### PickedFile xüsusiyyətləri

| Üzv | Növ | İzah |
|---|---|---|
| `name` | `String` | Faylın adı. |
| `mimeType` | `String` | Brauzerin bildirdiyi fayl növü. |
| `size` | `int` | Bayt cinsindən fayl ölçüsü. |
| `extension` | `String` | Fayl uzantısı (kiçik hərflə). |
| `readBytes()` | `Future<Uint8List>` | Fayl məzmununu bayt massivi kimi oxuyur. |

> `showFilePicker`, `showFilesPicker` və `showImagePicker` faylı yalnız istifadəçinin cihazından oxuyur. Serverə yükləmək üçün [Fayl Yükləmə](/docs/file-upload) bölməsindəki `pickFile` funksiyasından istifadə et.

Fayl uzantısı icazə verilən siyahıda deyilsə, ölçüsü `maxFileSize` həddini aşırsa və ya `maxFiles` həddindən çox fayl seçilibsə xəbərdarlıq jurnalı yazılır və nəticə `null` qayıdır.

## 6. Fərdiləşdirmə: Tema, mətn və ayarlar

Fayl seçiciləri istisna olmaqla bütün seçicilər `dismissible`, `theme`, `texts` və `settings` parametrlərini qəbul edir.

### Tək çağırışa xüsusi ayar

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

### Tema ilə bütün səhifəyə tətbiq etmək

Eyni görünüş və dil ayarlarını hər seçicidə təkrar yazmaq əvəzinə `TutisellaTheme` daxilinə qoya bilərsən.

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

| Sinif | Nə işə yarayır? |
|---|---|
| `PickerTheme` | Rənglər, şrift, ölçülər, künc yumruluqları və əlavə `styles` qaydaları. |
| `PickerTexts` | `title`, `cancel`, `confirm`, `months`, `weekdays` və `messages` tərcümələri. |
| `PickerSettings` | `language`, `dateFormat`, `mondayFirst`, `use24HourFormat`, `dismissible`. |

`language` ayarı `'tr'` ilə başlayırsa (və ya səhifənin HTML dili Türkcədirsə) həftənin ilk günü standart olaraq Bazar ertəsi seçilir.

## 7. Server və müştəri

Seçicilər yalnız brauzerdə işləyir. Serverdə çağırıldıqda xəbərdarlıq jurnalı yazır və `null` qaytarırlar.

Buna görə seçiciləri yalnız hadisə funksiyalarında və ya müştəri həyat dövründə istifadə et.

## 8. Tez-tez edilən səhvlər

**Fayl seçdim, amma `showFilePicker` `null` qaytardı.**
Seçilən fayl `allowedExtensions` siyahısında olmaya bilər və ya `maxFileSize` həddini aşmış ola bilər. Həmçinin istifadəçi pəncərəni ləğv etdikdə də `null` qayıdır.

**Xüsusi sinif siyahımda elementlər düzgün yazılmır.**
`showItemPicker` və ya `showMultiItemPicker` daxilində `labelBuilder` verərək hər elementdən hansı mətnin göstəriləcəyini qeyd et.

**İstifadəçi kənara kliklədikdə seçicinin bağlanmamasını istəyirəm.**
`dismissible: false` ver. Beləliklə istifadəçi yalnız Ləğv et və ya Təsdiqlə düymələri ilə çıxa bilər.

**Saat seçicisi 12 saatlıq formatda açılır.**
`use24HourFormat: true` ver və ya `PickerSettings` vasitəsilə bütün tətbiq üçün təyin et.

## Xülasə

| Ehtiyac | İstifadə et |
|---|---|
| Rəng seçimi | `showColorPicker` |
| Tarix və ya aralıq seçimi | `showDatePicker`, `showDateRangePicker` |
| Tarix və saat seçimi | `showDateTimePicker`, `showTimePicker` |
| Müddət və say seçimi | `showDurationPicker`, `showNumberPicker` |
| Siyahıdan seçim | `showItemPicker`, `showMultiItemPicker` |
| Cihazdan fayl və ya şəkil oxumaq | `showFilePicker`, `showFilesPicker`, `showImagePicker` |
| Bütün seçiciləri ortaq formatlamaq | `TutisellaTheme` daxilində `pickerTheme`, `pickerTexts`, `pickerSettings` |
