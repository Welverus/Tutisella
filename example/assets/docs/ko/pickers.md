# 선택기

사용자로부터 색상, 날짜, 시간, 기간, 숫자, 목록 선택 또는 파일을 입력받기 위해 창을 처음부터 직접 설계할 필요가 없습니다. Tutisella!는 이러한 모든 선택을 위해 단 한 번의 함수 호출로 열리는 기본 선택기를 제공합니다.

모든 선택기는 `Future`를 반환합니다. 사용자가 선택을 확인하면 선택된 값이 반환되고, 취소하거나 창을 닫으면 `null`이 반환됩니다.

## 1. 선택기 목록

| 분류 | 함수 | 반환 타입 |
|---|---|---|
| 색상 | `showColorPicker` | `Color?` |
| 날짜 | `showDatePicker` | `DateTime?` |
| 날짜 범위 | `showDateRangePicker` | `DateTimeRange?` |
| 날짜 및 시간 | `showDateTimePicker` | `DateTime?` |
| 시간 | `showTimePicker` | `TimeOfDay?` |
| 기간 | `showDurationPicker` | `Duration?` |
| 숫자 | `showNumberPicker` | `num?` |
| 단일 항목 | `showItemPicker<T>` | `T?` |
| 다중 항목 | `showMultiItemPicker<T>` | `List<T>?` |
| 단일 파일 | `showFilePicker` | `PickedFile?` |
| 다중 파일 | `showFilesPicker` | `List<PickedFile>?` |
| 이미지 | `showImagePicker` | `PickedFile?` |

> 모든 선택기는 `await`로 기다려야 합니다. 따라서 `async` 이벤트 함수 내부에서 호출해야 합니다.

## 2. 색상 선택기

`showColorPicker`를 사용하면 사용자가 색상 팔레트나 색상 채널에서 색상을 선택할 수 있습니다.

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

| 매개변수 | 기본값 | 설명 |
|---|---|---|
| `initialColor` | `null` | 초기 색상입니다. |
| `enableAlpha` | `true` | 투명도(알파) 설정을 표시합니다. |

## 3. 날짜, 날짜 범위 및 시간 선택기

### 날짜 선택기

`firstDate`와 `lastDate`는 필수입니다. 선택 가능한 날짜 범위를 제한합니다.

```dart
final date = await showDatePicker(
  initialDate: DateTime.now(),
  firstDate: DateTime(2020),
  lastDate: DateTime(2030),
);
```

특정 요일을 비활성화하려면 `selectableDayPredicate`를 사용할 수 있습니다. 예를 들어 주말을 비활성화하려면 다음과 같이 작성합니다:

```dart
final workDay = await showDatePicker(
  firstDate: DateTime(2025),
  lastDate: DateTime(2027),
  selectableDayPredicate: (day) {
    return day.weekday != DateTime.saturday && day.weekday != DateTime.sunday;
  },
);
```

### 날짜 범위 선택기

두 날짜 사이의 범위를 선택하려면 `showDateRangePicker`를 사용합니다. 반환값은 `DateTimeRange` 타입입니다.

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

### 날짜 및 시간 선택기

하나의 창에서 날짜와 시간을 모두 입력받으려면 `showDateTimePicker`를 사용합니다.

```dart
final dateTime = await showDateTimePicker(
  initialDate: DateTime.now(),
  firstDate: DateTime(2025),
  lastDate: DateTime(2027),
  use24HourFormat: true,
);
```

### 시간 선택기

시와 분만 입력받으려면 `showTimePicker`를 사용합니다. 반환값은 `TimeOfDay` 타입입니다.

```dart
final time = await showTimePicker(
  initialTime: TimeOfDay(hour: 9, minute: 30),
  use24HourFormat: true,
);
if (time != null) {
  print(time.format());
}
```

`TimeOfDay`를 통해 시(`hour`), 분(`minute`), 총 분(`totalMinutes`) 및 서식이 지정된 텍스트(`format(use24HourFormat: true)`) 정보에 접근할 수 있습니다. `TimeOfDay.now()`는 현재 시각을 반환합니다.

## 4. 기간, 숫자 및 목록 선택기

### 기간 선택기

시간, 분 또는 초 단위로 기간을 입력받으려면 `showDurationPicker`를 사용합니다.

```dart
final duration = await showDurationPicker(
  initialDuration: Duration(minutes: 15),
  maxHours: 24,
);
```

### 숫자 선택기

지정된 범위와 간격으로 숫자를 선택하려면 `showNumberPicker`를 사용합니다.

```dart
final count = await showNumberPicker(
  title: 'Adet Seç',
  initialValue: 1,
  min: 1,
  max: 20,
  step: 1,
);
```

### 단일 및 다중 항목 선택기

목록에서 단일 항목을 선택하려면 `showItemPicker`를, 여러 항목을 선택하려면 `showMultiItemPicker`를 사용합니다.

```dart
final city = await showItemPicker<String>(
  title: 'Şehir Seç',
  items: ['İstanbul', 'Ankara', 'İzmir', 'Bursa'],
  initialValue: 'İstanbul',
  searchable: true,
);
```

목록에 사용자 정의 클래스를 사용하는 경우 `labelBuilder`를 통해 화면에 표시될 방식을 지정할 수 있습니다.

```dart
final selectedTags = await showMultiItemPicker<String>(
  title: 'Etiketler',
  items: ['Dart', 'Web', 'Sunucu', 'Oyun'],
  initialValues: ['Dart'],
  searchable: true,
  labelBuilder: (item) => '#$item',
);
```

`searchable: true`를 지정하면 목록 상단에 검색창이 열립니다.

## 5. 파일 및 이미지 선택기

브라우저에서 파일을 선택하기 위한 세 가지 함수가 있습니다. 이 함수들은 선택한 파일을 메모리에서 직접 읽을 수 있는 `PickedFile` 객체로 반환합니다.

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

여러 파일을 선택하려면 `showFilesPicker`를 사용합니다.

```dart
final files = await showFilesPicker(
  allowedExtensions: ['png', 'jpg'],
  maxFiles: 5,
  maxFileSize: 2 * 1024 * 1024,
);
```

이미지 파일만 허용하려면 `showImagePicker`를 사용합니다.

```dart
final image = await showImagePicker(
  maxFileSize: 4 * 1024 * 1024,
);
```

### PickedFile 속성

| 멤버 | 타입 | 설명 |
|---|---|---|
| `name` | `String` | 파일 이름입니다. |
| `mimeType` | `String` | 브라우저가 보고한 파일 형식입니다. |
| `size` | `int` | 바이트 단위의 파일 크기입니다. |
| `extension` | `String` | 파일 확장자(소문자)입니다. |
| `readBytes()` | `Future<Uint8List>` | 파일 내용을 바이트 배열로 읽습니다. |

> `showFilePicker`, `showFilesPicker` 및 `showImagePicker`는 사용자 기기에서 파일을 읽기만 합니다. 서버에 업로드하려면 [파일 업로드](/docs/file-upload) 섹션의 `pickFile` 함수를 사용하세요.

파일 확장자가 허용 목록에 없거나, 크기가 `maxFileSize` 제한을 초과하거나, `maxFiles` 제한보다 많은 파일을 선택한 경우 경고 로그가 기록되고 결과는 `null`을 반환합니다.

## 6. 사용자 지정: 테마, 텍스트 및 설정

파일 선택기를 제외한 모든 선택기는 `dismissible`, `theme`, `texts` 및 `settings` 매개변수를 받습니다.

### 단일 호출 전용 설정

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

### 테마를 통해 전체 페이지에 적용하기

모든 선택기마다 동일한 모양과 언어 설정을 반복해서 작성하는 대신 `TutisellaTheme` 내부에 넣을 수 있습니다.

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

| 클래스 | 역할 |
|---|---|
| `PickerTheme` | 색상, 글꼴, 크기, 모서리 둥글기 및 추가 `styles` 규칙. |
| `PickerTexts` | `title`, `cancel`, `confirm`, `months`, `weekdays` 및 `messages` 번역. |
| `PickerSettings` | `language`, `dateFormat`, `mondayFirst`, `use24HourFormat`, `dismissible`. |

`language` 설정이 `'tr'`로 시작하는 경우(또는 페이지의 HTML 언어가 터키어인 경우) 한 주의 첫 번째 날이 기본값으로 월요일로 선택됩니다.

## 7. 서버와 클라이언트

선택기는 브라우저에서만 동작합니다. 서버에서 호출되면 경고 로그를 남기고 `null`을 반환합니다.

따라서 선택기는 이벤트 함수나 클라이언트 생명주기 내부에서만 사용하세요.

## 8. 자주 하는 실수

**파일을 선택했는데 `showFilePicker`가 `null`을 반환했습니다.**
선택한 파일이 `allowedExtensions` 목록에 없거나 `maxFileSize` 제한을 초과했을 수 있습니다. 또한 사용자가 창을 취소한 경우에도 `null`을 반환합니다.

**사용자 정의 클래스 목록에서 항목이 올바르게 표시되지 않습니다.**
`showItemPicker` 또는 `showMultiItemPicker` 내부에서 `labelBuilder`를 전달하여 각 항목에서 어떤 텍스트를 표시할지 지정하세요.

**사용자가 바깥쪽을 클릭해도 선택기가 닫히지 않게 하고 싶습니다.**
`dismissible: false`를 전달하세요. 그러면 사용자는 취소 또는 확인 버튼으로만 닫을 수 있습니다.

**시간 선택기가 12시간 형식으로 열립니다.**
`use24HourFormat: true`를 전달하거나 `PickerSettings`를 통해 전체 앱에 설정하세요.

## 요약

| 필요한 작업 | 사용할 API |
|---|---|
| 색상 선택 | `showColorPicker` |
| 날짜 또는 범위 선택 | `showDatePicker`, `showDateRangePicker` |
| 날짜 및 시간 선택 | `showDateTimePicker`, `showTimePicker` |
| 기간 및 숫자 선택 | `showDurationPicker`, `showNumberPicker` |
| 목록에서 선택 | `showItemPicker`, `showMultiItemPicker` |
| 기기에서 파일 또는 이미지 읽기 | `showFilePicker`, `showFilesPicker`, `showImagePicker` |
| 모든 선택기 공통 스타일 지정 | `TutisellaTheme` 내부의 `pickerTheme`, `pickerTexts`, `pickerSettings` |