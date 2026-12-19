# 选择器

无需从零开始设计弹窗，即可向用户获取颜色、日期、时间、时长、数字、列表选择或文件。Tutisella! 为所有这些选择场景提供了仅通过一次函数调用即可打开的现成选择器。

每个选择器都会返回一个 `Future`。当用户确认选择时会返回所选值；如果用户放弃或关闭弹窗，则返回 `null`。

## 1. 选择器列表

| 类别 | 函数 | 返回类型 |
|---|---|---|
| 颜色 | `showColorPicker` | `Color?` |
| 日期 | `showDatePicker` | `DateTime?` |
| 日期范围 | `showDateRangePicker` | `DateTimeRange?` |
| 日期和时间 | `showDateTimePicker` | `DateTime?` |
| 时间 | `showTimePicker` | `TimeOfDay?` |
| 时长 | `showDurationPicker` | `Duration?` |
| 数字 | `showNumberPicker` | `num?` |
| 单选条目 | `showItemPicker<T>` | `T?` |
| 多选条目 | `showMultiItemPicker<T>` | `List<T>?` |
| 单个文件 | `showFilePicker` | `PickedFile?` |
| 多个文件 | `showFilesPicker` | `List<PickedFile>?` |
| 图片 | `showImagePicker` | `PickedFile?` |

> 所有选择器都需要使用 `await` 等待结果，因此你必须在 `async` 事件函数中调用它们。

## 2. 颜色选择器

`showColorPicker` 允许用户从调色板或颜色通道中选择颜色。

```dart
.button(
  text: '选择颜色',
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

| 参数 | 默认值 | 说明 |
|---|---|---|
| `initialColor` | `null` | 初始颜色。 |
| `enableAlpha` | `true` | 显示透明度（Alpha）调节。 |

## 3. 日期、日期范围与时间选择器

### 日期选择器

`firstDate` 和 `lastDate` 为必填参数，用于限制可选日期范围。

```dart
final date = await showDatePicker(
  initialDate: DateTime.now(),
  firstDate: DateTime(2020),
  lastDate: DateTime(2030),
);
```

若要禁用特定日期，可以使用 `selectableDayPredicate`。例如禁用周末：

```dart
final workDay = await showDatePicker(
  firstDate: DateTime(2025),
  lastDate: DateTime(2027),
  selectableDayPredicate: (day) {
    return day.weekday != DateTime.saturday && day.weekday != DateTime.sunday;
  },
);
```

### 日期范围选择器

使用 `showDateRangePicker` 选择两个日期之间的范围。返回值为 `DateTimeRange` 类型。

```dart
final range = await showDateRangePicker(
  firstDate: DateTime(2025),
  lastDate: DateTime(2027),
);
if (range != null) {
  print('${range.start} - ${range.end}');
  print('总天数：${range.duration.inDays}');
}
```

### 日期和时间选择器

使用 `showDateTimePicker` 在同一个弹窗中同时获取日期和时间。

```dart
final dateTime = await showDateTimePicker(
  initialDate: DateTime.now(),
  firstDate: DateTime(2025),
  lastDate: DateTime(2027),
  use24HourFormat: true,
);
```

### 时间选择器

使用 `showTimePicker` 仅获取小时和分钟。返回值为 `TimeOfDay` 类型。

```dart
final time = await showTimePicker(
  initialTime: TimeOfDay(hour: 9, minute: 30),
  use24HourFormat: true,
);
if (time != null) {
  print(time.format());
}
```

通过 `TimeOfDay`，你可以获取小时（`hour`）、分钟（`minute`）、总分钟数（`totalMinutes`）以及格式化文本（`format(use24HourFormat: true)`）。`TimeOfDay.now()` 返回当前时间。

## 4. 时长、数字与列表选择器

### 时长选择器

使用 `showDurationPicker` 获取以小时、分钟或秒为单位的时长。

```dart
final duration = await showDurationPicker(
  initialDuration: Duration(minutes: 15),
  maxHours: 24,
);
```

### 数字选择器

使用 `showNumberPicker` 在指定范围和步长内选择数字。

```dart
final count = await showNumberPicker(
  title: '选择数量',
  initialValue: 1,
  min: 1,
  max: 20,
  step: 1,
);
```

### 单选与多选条目选择器

使用 `showItemPicker` 从任意列表中选择单个条目，使用 `showMultiItemPicker` 选择多个条目。

```dart
final city = await showItemPicker<String>(
  title: '选择城市',
  items: ['伊斯坦布尔', '安卡拉', '伊兹密尔', '布尔萨'],
  initialValue: '伊斯坦布尔',
  searchable: true,
);
```

如果你在列表中使用了自定义类，可以通过 `labelBuilder` 指定每个条目在屏幕上的显示方式。

```dart
final selectedTags = await showMultiItemPicker<String>(
  title: '标签',
  items: ['Dart', 'Web', '服务器', '游戏'],
  initialValues: ['Dart'],
  searchable: true,
  labelBuilder: (item) => '#$item',
);
```

当传入 `searchable: true` 时，列表上方会显示一个搜索框。

## 5. 文件与图片选择器

共有三个函数用于从浏览器选择文件。它们会直接将所选文件作为可在内存中读取的 `PickedFile` 对象返回。

```dart
final file = await showFilePicker(
  allowedExtensions: ['pdf', 'txt'],
  maxFileSize: 5 * 1024 * 1024,
);
if (file != null) {
  final bytes = await file.readBytes();
  print('${file.name} (${bytes.length} 字节)');
}
```

使用 `showFilesPicker` 选择多个文件。

```dart
final files = await showFilesPicker(
  allowedExtensions: ['png', 'jpg'],
  maxFiles: 5,
  maxFileSize: 2 * 1024 * 1024,
);
```

使用 `showImagePicker` 仅接受图片文件。

```dart
final image = await showImagePicker(
  maxFileSize: 4 * 1024 * 1024,
);
```

### PickedFile 属性

| 成员 | 类型 | 说明 |
|---|---|---|
| `name` | `String` | 文件名。 |
| `mimeType` | `String` | 浏览器报告的文件类型。 |
| `size` | `int` | 以字节为单位的文件大小。 |
| `extension` | `String` | 文件扩展名（小写）。 |
| `readBytes()` | `Future<Uint8List>` | 将文件内容读取为字节数组。 |

> `showFilePicker`、`showFilesPicker` 和 `showImagePicker` 仅从用户设备读取文件。若要上传到服务器，请使用[文件上传](/docs/file-upload)章节中的 `pickFile` 函数。

如果文件扩展名不在允许列表中、文件大小超出 `maxFileSize` 限制，或所选文件数量超过 `maxFiles` 限制，则会记录警告日志并返回 `null`。

## 6. 自定义：主题、文本与设置

除文件选择器外，所有选择器都接受 `dismissible`、`theme`、`texts` 和 `settings` 参数。

### 针对单次调用的自定义设置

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
    title: '出生日期',
    cancel: '取消',
    confirm: '选择',
  ),
  settings: PickerSettings(
    language: 'tr',
    mondayFirst: true,
  ),
);
```

### 通过主题应用到整个页面

你可以将外观和语言设置放入 `TutisellaTheme` 中，而无需在每个选择器中重复编写。

```dart
final appTheme = TutisellaTheme(
  pickerTheme: PickerTheme(
    primaryColor: Colors.turquoise,
    backgroundColor: Color(0x141414),
    textColor: Color(0xFAFAFA),
  ),
  pickerTexts: PickerTexts(
    cancel: '取消',
    confirm: '确定',
  ),
  pickerSettings: PickerSettings(
    language: 'tr',
    dateFormat: .dayMonthYear,
    mondayFirst: true,
    use24HourFormat: true,
  ),
);
```

| 类 | 用途 |
|---|---|
| `PickerTheme` | 颜色、字体、尺寸、圆角以及额外的 `styles` 规则。 |
| `PickerTexts` | `title`、`cancel`、`confirm`、`months`、`weekdays` 和 `messages` 的翻译文本。 |
| `PickerSettings` | `language`、`dateFormat`、`mondayFirst`、`use24HourFormat`、`dismissible`。 |

如果 `language` 设置以 `'tr'` 开头（或页面的 HTML 语言为土耳其语），每周的第一天将默认设为星期一。

## 7. 服务端与客户端

选择器仅在浏览器中运行。在服务端调用时，它们会记录警告日志并返回 `null`。

因此，请仅在事件函数或客户端生命周期中使用选择器。

## 8. 常见问题

**我选择了文件，但 `showFilePicker` 返回了 `null`。**
所选文件可能不在 `allowedExtensions` 列表中，或者超出了 `maxFileSize` 限制。此外，用户取消弹窗时也会返回 `null`。

**我的自定义类列表中的条目没有正确显示。**
请在 `showItemPicker` 或 `showMultiItemPicker` 中传入 `labelBuilder`，以指定每个条目要显示的文本。

**我希望用户点击外部时不要关闭选择器。**
请传入 `dismissible: false`。这样用户只能通过“取消”或“确定”按钮关闭弹窗。

**时间选择器打开时显示为 12 小时制。**
请传入 `use24HourFormat: true`，或通过 `PickerSettings` 为整个应用进行设置。

## 总结

| 需求 | 使用 |
|---|---|
| 选择颜色 | `showColorPicker` |
| 选择日期或日期范围 | `showDatePicker`、`showDateRangePicker` |
| 选择日期和时间 | `showDateTimePicker`、`showTimePicker` |
| 选择时长和数字 | `showDurationPicker`、`showNumberPicker` |
| 从列表中选择 | `showItemPicker`、`showMultiItemPicker` |
| 从设备读取文件或图片 | `showFilePicker`、`showFilesPicker`、`showImagePicker` |
| 统一配置所有选择器样式 | 在 `TutisellaTheme` 中配置 `pickerTheme`、`pickerTexts`、`pickerSettings` |