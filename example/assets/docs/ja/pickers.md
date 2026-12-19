# ピッカー

ユーザーから色、日付、時刻、期間、数値、リスト選択、またはファイルを受け取るために、一からウィンドウを設計する必要はありません。Tutisella! は、これらすべての選択に対して1つの関数呼び出しで開く組み込みピッカーを提供します。

各ピッカーは `Future` を返します。ユーザーが選択を確定すると選択された値が返され、キャンセルするかウィンドウを閉じると `null` が返されます。

## 1. ピッカー一覧

| カテゴリ | 関数 | 戻り値の型 |
|---|---|---|
| 色 | `showColorPicker` | `Color?` |
| 日付 | `showDatePicker` | `DateTime?` |
| 日付範囲 | `showDateRangePicker` | `DateTimeRange?` |
| 日時 | `showDateTimePicker` | `DateTime?` |
| 時刻 | `showTimePicker` | `TimeOfDay?` |
| 期間 | `showDurationPicker` | `Duration?` |
| 数値 | `showNumberPicker` | `num?` |
| 単一項目 | `showItemPicker<T>` | `T?` |
| 複数項目 | `showMultiItemPicker<T>` | `List<T>?` |
| 単一ファイル | `showFilePicker` | `PickedFile?` |
| 複数ファイル | `showFilesPicker` | `List<PickedFile>?` |
| 画像 | `showImagePicker` | `PickedFile?` |

> すべてのピッカーは `await` で待機します。そのため、`async` なイベント関数内で呼び出す必要があります。

## 2. カラーピッカー

`showColorPicker` は、ユーザーがカラーパレットやカラーチャンネルから色を選択できるようにします。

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

| パラメータ | デフォルト | 説明 |
|---|---|---|
| `initialColor` | `null` | 初期色。 |
| `enableAlpha` | `true` | 透明度（アルファ）設定を表示します。 |

## 3. 日付・日付範囲・時刻ピッカー

### 日付ピッカー

`firstDate` と `lastDate` は必須です。選択可能な日付範囲を制限します。

```dart
final date = await showDatePicker(
  initialDate: DateTime.now(),
  firstDate: DateTime(2020),
  lastDate: DateTime(2030),
);
```

特定の日を無効にするには `selectableDayPredicate` を使用できます。例えば、週末を無効にする場合は次のようにします。

```dart
final workDay = await showDatePicker(
  firstDate: DateTime(2025),
  lastDate: DateTime(2027),
  selectableDayPredicate: (day) {
    return day.weekday != DateTime.saturday && day.weekday != DateTime.sunday;
  },
);
```

### 日付範囲ピッカー

2つの日付の間の範囲を選択するには `showDateRangePicker` を使用します。戻り値は `DateTimeRange` 型です。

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

### 日時ピッカー

日付と時刻の両方を1つのウィンドウで取得するには `showDateTimePicker` を使用します。

```dart
final dateTime = await showDateTimePicker(
  initialDate: DateTime.now(),
  firstDate: DateTime(2025),
  lastDate: DateTime(2027),
  use24HourFormat: true,
);
```

### 時刻ピッカー

時と分のみを取得するには `showTimePicker` を使用します。戻り値は `TimeOfDay` 型です。

```dart
final time = await showTimePicker(
  initialTime: TimeOfDay(hour: 9, minute: 30),
  use24HourFormat: true,
);
if (time != null) {
  print(time.format());
}
```

`TimeOfDay` を使用すると、時（`hour`）、分（`minute`）、合計分数（`totalMinutes`）、およびフォーマット済みテキスト（`format(use24HourFormat: true)`）の情報にアクセスできます。`TimeOfDay.now()` は現在時刻を返します。

## 4. 期間・数値・リストピッカー

### 期間ピッカー

時、分、または秒単位で期間を取得するには `showDurationPicker` を使用します。

```dart
final duration = await showDurationPicker(
  initialDuration: Duration(minutes: 15),
  maxHours: 24,
);
```

### 数値ピッカー

指定した範囲とステップで数値を選択するには `showNumberPicker` を使用します。

```dart
final count = await showNumberPicker(
  title: 'Adet Seç',
  initialValue: 1,
  min: 1,
  max: 20,
  step: 1,
);
```

### 単一・複数項目ピッカー

任意のリストから単一の項目を選択するには `showItemPicker` を、複数の項目を選択するには `showMultiItemPicker` を使用します。

```dart
final city = await showItemPicker<String>(
  title: 'Şehir Seç',
  items: ['İstanbul', 'Ankara', 'İzmir', 'Bursa'],
  initialValue: 'İstanbul',
  searchable: true,
);
```

リストで独自のクラスを使用している場合は、`labelBuilder` で画面上の表示方法を指定できます。

```dart
final selectedTags = await showMultiItemPicker<String>(
  title: 'Etiketler',
  items: ['Dart', 'Web', 'Sunucu', 'Oyun'],
  initialValues: ['Dart'],
  searchable: true,
  labelBuilder: (item) => '#$item',
);
```

`searchable: true` を指定すると、リストの上部に検索ボックスが表示されます。

## 5. ファイル・画像ピッカー

ブラウザからファイルを選択するための関数が3つあります。これらは選択されたファイルをメモリに直接読み込み可能な `PickedFile` オブジェクトとして返します。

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

複数のファイルを選択するには `showFilesPicker` を使用します。

```dart
final files = await showFilesPicker(
  allowedExtensions: ['png', 'jpg'],
  maxFiles: 5,
  maxFileSize: 2 * 1024 * 1024,
);
```

画像ファイルのみを受け付けるには `showImagePicker` があります。

```dart
final image = await showImagePicker(
  maxFileSize: 4 * 1024 * 1024,
);
```

### PickedFile のプロパティ

| メンバー | 型 | 説明 |
|---|---|---|
| `name` | `String` | ファイル名。 |
| `mimeType` | `String` | ブラウザが報告したファイル形式。 |
| `size` | `int` | バイト単位のファイルサイズ。 |
| `extension` | `String` | ファイル拡張子（小文字）。 |
| `readBytes()` | `Future<Uint8List>` | ファイル内容をバイト配列として読み取ります。 |

> `showFilePicker`、`showFilesPicker`、`showImagePicker` はユーザーのデバイスからファイルを読み取るのみです。サーバーにアップロードするには、[ファイルアップロード](/docs/file-upload)セクションの `pickFile` 関数を使用してください。

ファイル拡張子が許可リストにない場合、サイズが `maxFileSize` の上限を超えている場合、または `maxFiles` の上限を超えるファイルが選択された場合は、警告ログが出力され、結果は `null` になります。

## 6. カスタマイズ: テーマ、テキスト、設定

ファイルピッカー以外のすべてのピッカーは、`dismissible`、`theme`、`texts`、`settings` パラメータを受け取ります。

### 単一呼び出しごとの設定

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

### テーマでページ全体に適用する

同じ外観と言語設定をすべてのピッカーに繰り返し記述する代わりに、`TutisellaTheme` 内に配置できます。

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

| クラス | 役割 |
|---|---|
| `PickerTheme` | 色、フォント、サイズ、角丸、および追加の `styles` ルール。 |
| `PickerTexts` | `title`、`cancel`、`confirm`、`months`、`weekdays`、`messages` の翻訳。 |
| `PickerSettings` | `language`、`dateFormat`、`mondayFirst`、`use24HourFormat`、`dismissible`。 |

`language` 設定が `'tr'` で始まる場合（またはページの HTML 言語がトルコ語の場合）、週の最初の日はデフォルトで月曜日に設定されます。

## 7. サーバーとクライアント

ピッカーはブラウザ上でのみ動作します。サーバー上で呼び出されると警告ログを出力し、`null` を返します。

そのため、ピッカーはイベント関数またはクライアントのライフサイクル内でのみ使用してください。

## 8. よくある間違い

**ファイルを選択したのに `showFilePicker` が `null` を返しました。**
選択したファイルが `allowedExtensions` リストに含まれていないか、`maxFileSize` の上限を超えている可能性があります。また、ユーザーがウィンドウをキャンセルした場合も `null` が返されます。

**カスタムクラスのリストで項目が正しく表示されません。**
`showItemPicker` または `showMultiItemPicker` 内で `labelBuilder` を指定し、各項目からどのテキストを表示するかを指定してください。

**ユーザーが外側をクリックしてもピッカーが閉じないようにしたいです。**
`dismissible: false` を指定してください。これにより、ユーザーはキャンセルまたは確定ボタンでのみ閉じることができるようになります。

**時刻ピッカーが12時間形式で開きます。**
`use24HourFormat: true` を指定するか、`PickerSettings` を通じてアプリ全体に設定してください。

## まとめ

| 用途 | 使用するもの |
|---|---|
| 色の選択 | `showColorPicker` |
| 日付または範囲の選択 | `showDatePicker`、`showDateRangePicker` |
| 日時の選択 | `showDateTimePicker`、`showTimePicker` |
| 期間と数値の選択 | `showDurationPicker`、`showNumberPicker` |
| リストからの選択 | `showItemPicker`、`showMultiItemPicker` |
| デバイスからのファイルまたは画像の読み取り | `showFilePicker`、`showFilesPicker`、`showImagePicker` |
| すべてのピッカーを共通でスタイル設定する | `TutisellaTheme` 内の `pickerTheme`、`pickerTexts`、`pickerSettings` |