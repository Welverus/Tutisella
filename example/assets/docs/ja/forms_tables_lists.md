# フォーム、テーブル、リスト

Web アプリケーションの大部分は、ユーザーからデータを受け取り、そのデータを整理された形で表示し、項目として一覧表示することに基づいています。Tutisella! はこのために、HTML 構造に直接対応する `Form`、`Table`、`ListView` ブロックを提供します。

| クラス | ショートカット | 何のために使用するか？ |
|---|---|---|
| `Form` | `.form`, `.fieldset`, `.legend`, `.formLabel`, `.output` | ユーザーからのデータ収集、グループ化、バリデーション。 |
| `Table` | `.table`, `.tableRow`, `.tableHeader`, `.tableCell` | 行と列で構成されるデータテーブル。 |
| `ListView` | `.unordered`, `.ordered`, `.item`, `.description` | 順序なしリスト、順序付きリスト、説明リスト。 |

## 1. フォーム

フォームを作成するには `Block.form(...)` または `.form(...)` を使用します。内部に入力フィールド、ラベル、送信ボタンを配置します。

### フォームコンポーネント

| ブロック | 説明 |
|---|---|
| `.form(...)` | フォームコンテナ（`method` のデフォルトは `'post'`）。 |
| `.fieldset(...)` | 関連するフィールドをグループ化し、`disabled` で一括無効化できます。 |
| `.legend(...)` | `fieldset` グループにタイトルを付けます。 |
| `.formLabel(...)` | `forId` を使って入力フィールドにラベルを関連付けます。 |
| `.output(...)` | 計算結果や処理結果を表示します。 |
| `.submit(...)` | フォームを送信するボタン（`type="submit"`）。 |
| `.reset(...)` | フォームをリセットするボタン（`type="reset"`）。 |

### 実践例：登録フォーム

ブラウザーでページが再読み込みされるのを防ぐため、`onSubmit` 内で `details.preventDefault()` を呼び出します。値は `State('id').getValue()` で読み取るか、`Client.send()` でサーバーに送信します。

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

### 選択リストのグループ化 (.optionGroup)

長い `.select(...)` リストをトピックごとに分けるには `.optionGroup` を使用できます。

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

### リアルタイム計算と .output()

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

## 2. テーブル

テーブルは `Table.create` (`.table`) を通じて構築します。`headers`、`rows`、`footer`、`caption` パラメータを1か所で指定できます。

### テーブルコンポーネント

| ブロック | 対応する HTML | 説明 |
|---|---|---|
| `.table(...)` | `table` | `rows` は必須です。`headers`、`footer`、`caption` は任意です。 |
| `.tableRow(...)` | `tr` | テーブルの1行。`onClick` に対応しています。 |
| `.tableHeader(...)` | `th` | 見出しセル（`scope`、`colSpan`、`rowSpan`）。 |
| `.tableCell(...)` | `td` | データセル（`colSpan`、`rowSpan`、`onClick`）。 |
| `.tableHead(...)` | `thead` | 手動で `thead` をラップしたい場合に使用します。 |
| `.tableBody(...)` | `tbody` | 手動で `tbody` をラップしたい場合に使用します。 |
| `.tableFoot(...)` | `tfoot` | 手動で `tfoot` をラップしたい場合に使用します。 |

### 実践例：商品テーブル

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

`.tableCell` の中には `text` だけでなく、`contents` パラメータを使ってボタン、アイコン、その他のブロックも配置できます。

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

行自体にも `onClick` がある場合は、セル内のボタンが行のクリックを発火させないよう `details.stopPropagation()` を呼び出してください。

## 3. リスト (ListView)

Tutisella! は3種類のリストを提供します：順序なしリスト (`ul`)、順序付きリスト (`ol`)、定義リスト (`dl`) です。

### 順序なしリスト (.unordered)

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

### 順序付きリスト (.ordered)

`start` は開始番号、`type` は番号付けの形式（`'1'`、`'a'`、`'A'`、`'i'`、`'I'`）、`reversed` は逆順を指定します。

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

### クリック可能なリスト項目

各 `.item(...)` は独自の `onClick` イベントを持つことができます。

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

### 説明リスト (.description)

用語と説明のペアを表示するには `.description`、`.term`、`.definition` を使用します。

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

## 4. サーバーとクライアント

フォーム、テーブル、リストの各ブロックはすべて、サーバー上で有効な HTML タグとして生成されます。一方、`onSubmit`、`onInput`、`onChange`、`onClick` などのイベントはブラウザー上で動作します。

## 5. よくある間違い

**送信ボタンを押すとページ全体が再読み込みされてしまいます。**
`.form` 内で `onSubmit` を定義する際、最初の行で `details.preventDefault()` を呼び出し忘れている可能性があります。ブラウザーはデフォルトでフォームを新しいページリクエストとして送信します。

**`.formLabel` のテキストをクリックしても入力フィールドにフォーカスが移りません。**
`.formLabel` 内の `forId` の値が、対応する入力フィールドの `id` と完全に一致しているか確認してください。

**テーブルセル内のボタンをクリックすると、行の `onClick` イベントも実行されてしまいます。**
セル内のボタンの `onClick` ハンドラーで `details.stopPropagation()` を呼び出してください。

**テーブルの見出しが列と揃いません。**
`headers` 内の行のセル数と、`rows` 内のセル数（または `colSpan` の合計）が一致しているか確認してください。

## まとめ

| 用途 | 使用するもの |
|---|---|
| フォームの作成と送信の管理 | `.form`, `onSubmit` + `details.preventDefault()` |
| フィールドのラベル付けとグループ化 | `.formLabel`, `.fieldset`, `.legend`, `.output` |
| セレクトボックスとグループの作成 | `.select`, `.option`, `.optionGroup` |
| テーブルの作成 | `.table`, `.tableRow`, `.tableHeader`, `.tableCell` |
| 順序付きまたは順序なしリストの構築 | `.ordered`, `.unordered`, `.item` |
| 用語と説明の一覧表示 | `.description`, `.term`, `.definition` |
