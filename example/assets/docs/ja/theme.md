# テーマ

Webアプリケーションで、すべての見出し、すべてのボタン、すべてのカードに同じ色やフォントを一つずつ記述するのは手間がかかり、保守も難しくなります。色を変更したくなったとき、何十ものファイルを更新しなければならなくなります。

Tutisella! はこの問題を `TutisellaTheme` クラスで解決します。ページの背景、メインカラー、フォント、ダークモードまたはライトモード、そしてすべての基本ブロックの共通の見た目を1か所で管理できます。

## 1. テーマを作成してページに渡す

最も基本的な方法として、テーマを定義して `theme` パラメータでページに渡すことができます。

```dart
import 'package:tutisella/tutisella.dart';

final theme = TutisellaTheme(
  background: Color(0x0A0A0A),
  primary: Colors.turquoise,
  onPrimary: Color(0x171717),
  surface: Color(0x171717),
  secondSurface: Color(0x262626),
  textColor: Color(0xFAFAFA),
  secondaryTextColor: Color(0xA1A1A1),
  colorScheme: .dark,
);
```

その後、このテーマを任意のページで使用できます。

```dart
Page(
  path: '/',
  theme: theme,
  builder: (_) => [
    .h1('Ana Sayfa'),
    .p('Tema renkleri otomatik uygulanır.'),
    .button(text: 'Devam Et'),
  ],
)
```

テーマを共通ファイルや `app.dart` 内で定義してすべてのページに渡すことができます。これにより、1か所の色の変更がアプリケーション全体に反映されます。

## 2. カラーパラメータ

`TutisellaTheme` は、アプリケーションの配色を構成する8つの基本カラーパラメータを提供します。

| パラメータ | 型 | 説明 |
|---|---|---|
| `background` | `Color?` | ページの背景色。 |
| `primary` | `Color?` | メインのアクセントカラー。ボタンやリンクで使用されます。 |
| `onPrimary` | `Color?` | メインのアクセントカラー上のテキスト色。 |
| `surface` | `Color?` | カード、ウィンドウ、通知の背景色。 |
| `secondSurface` | `Color?` | 二次領域、コードブロック、強調行の背景色。 |
| `textColor` | `Color?` | メインのテキスト色。 |
| `secondaryTextColor` | `Color?` | 補助テキストやプレースホルダーの色。 |
| `borderColor` | `Color?` | 枠線や区切り線の色。 |

これらの値はCSS変数としてページに追加されます。何も値を指定しない場合、Tutisella! はライトモードとダークモードの両方に対応するデフォルト値を使用します。

| パラメータ | 生成されるCSS変数 |
|---|---|
| `background` | `--tutisella-background` |
| `primary` | `--tutisella-primary` |
| `onPrimary` | `--tutisella-on-primary` |
| `surface` | `--tutisella-surface` |
| `secondSurface` | `--tutisella-second-surface` |
| `textColor` | `--tutisella-text` |
| `secondaryTextColor` | `--tutisella-secondary-text` |
| `borderColor` | `--tutisella-border` |

必要に応じて、カスタムの `Decoration` 内でこれらの変数を直接使用することもできます。

## 3. ダークモードとライトモード

Tutisella! にはライトとダークの配色を管理する2つの設定があります。`TutisellaTheme` 内の `colorScheme` と `Page` 内の `isDarkTheme` です。

### ColorScheme

`colorScheme` は、ページがどの配色で動作するかをブラウザとデフォルトカラーに通知します。

| 値 | 説明 |
|---|---|
| `.dark` | ダーク配色を強制します。デフォルトで有効です。 |
| `.light` | ライト配色を強制します。 |
| `.lightDark` | ユーザーのOS設定に応じて切り替わります。 |
| `.normal` | ブラウザのデフォルトの動作を使用します。 |
| `.onlyLight` | ライト配色のみを適用します。 |
| `.onlyDark` | ダーク配色のみを適用します。 |

### isDarkTheme

`Page` クラスの `isDarkTheme` パラメータはデフォルトで `true` に設定されています。ページがダークとしてマークされると、HTMLドキュメントの `head` セクションにブラウザやダークモード拡張機能用のメタデータが追加されます。

ライトテーマを構築する場合は、`colorScheme` と `isDarkTheme` の両方を一緒に更新する必要があります。

```dart
final lightTheme = TutisellaTheme(
  background: Color(0xFFFFFF),
  primary: Color(0x111111),
  onPrimary: Color(0xFFFFFF),
  surface: Color(0xF5F5F5),
  textColor: Color(0x111111),
  secondaryTextColor: Color(0x666666),
  borderColor: Color(0xE5E5E5),
  colorScheme: .light,
);

Page(
  path: '/',
  isDarkTheme: false,
  theme: lightTheme,
  builder: (_) => [
    .h1('Açık Tema'),
    .p('Sayfa açık renk düzeninde görünür.'),
  ],
)
```

ユーザーのシステム設定に合わせるには `colorScheme: .lightDark` を指定し、色を指定せずに Tutisella! の組み込みライト/ダークカラー切り替えを利用できます。

## 4. フォント

Tutisella! はデフォルトで `Geist Sans`、`Geist Mono`、`Poppins` フォントを内蔵して提供します。これらに外部アドレスは不要です。

ページ全体のフォントを変更するには、`fontFamily` パラメータを使用できます。

```dart
final theme = TutisellaTheme(
  fontFamily: .sansSerif,
);
```

カスタムフォント名を指定したい場合は `FontFamily.named` を使用できます。複数のフォントをフォールバック付きで定義するには `FontFamily.fallbacks` があります。

```dart
final theme = TutisellaTheme(
  fontFamily: .fallbacks([
    .named('Ubuntu Mono'),
    .monospace,
  ]),
);
```

システムにインストールされていないフォントを使用する場合は、`imports` でページに読み込むのを忘れないでください。

```dart
Page(
  path: '/',
  imports: [
    Import.googleFont('Ubuntu Mono', weights: [400, 700]),
  ],
  theme: TutisellaTheme(
    fontFamily: .fallbacks([
      .named('Ubuntu Mono'),
      .monospace,
    ]),
  ),
  builder: (_) => [
    .h1('Özel Yazı Tipi'),
  ],
)
```

ローカルのフォントファイルを読み込むには `Import.localFont('FontAdı', 'fonts/font.woff2')` を使用できます。

### 組み込み FontFamily の値

| 値 | 対応 |
|---|---|
| `FontFamily.systemUi` | OSのシステムフォント |
| `FontFamily.sansSerif` | 一般的なゴシック体フォント |
| `FontFamily.serif` | 明朝体フォント |
| `FontFamily.monospace` | 等幅フォント |
| `FontFamily.uiSansSerif` | UIゴシック体フォント |
| `FontFamily.uiSerif` | UI明朝体フォント |
| `FontFamily.uiMonospace` | UI等幅フォント |
| `FontFamily.uiRounded` | 丸文字UIフォント |

## 5. ブロックの一括スタイル設定

色だけでなく、すべての見出し、すべてのボタン、すべての入力フィールドの見た目を `TutisellaTheme` を通じて個別にカスタマイズできます。

```dart
final theme = TutisellaTheme(
  primary: Colors.turquoise,
  onPrimary: Color(0x0A0A0A),
  h1: Decoration(
    fontSize: .px(40),
    letterSpacing: .px(-1),
  ),
  button: Decoration(
    borderRadius: .px(10),
    padding: .symmetric(vertical: 10, horizontal: 20),
  ),
  input: Decoration(
    borderRadius: .px(8),
  ),
);
```

ここで指定したスタイルは優先度の低いセレクタで適用されます。つまり、任意のブロックに独自の `decoration` パラメータを指定すると、ブロック自身のスタイルが常にテーマのスタイルを上書きします。

### カスタマイズ可能なフィールド

| カテゴリ | パラメータ |
|---|---|
| 全般 | `body`, `text` |
| テキスト | `h1`, `h2`, `h3`, `h4`, `h5`, `h6`, `paragraph` |
| メディア | `image`, `video`, `audio` |
| フォームと操作 | `button`, `input`, `checkbox`, `radio`, `range`, `select`, `textarea`, `form`, `label` |
| テーブル | `table`, `tableHeader`, `tableRow`, `tableCell` |
| ナビゲーションとリスト | `link`, `navigation`, `list`, `listItem` |
| ウィンドウとカード | `dialog`, `modal`, `toast`, `popup`, `card` |

### カスタムCSSルール (cssRules)

組み込みフィールドで足りない場合は、クラス名やセレクタ用に `cssRules` マップを使用できます。

```dart
final theme = TutisellaTheme(
  cssRules: {
    '.ozel-kart': Decoration(
      backgroundColor: Color(0x1E1E1E),
      padding: .px(16),
      borderRadius: .px(12),
    ),
    '.ozel-kart:hover': Decoration(
      borderColor: Colors.turquoise,
    ),
  },
);
```

### デフォルトスタイルを無効にする (useDefaults)

Tutisella! は初期状態で `button`、`input`、`h1`、`p` およびウィンドウクラス用のモダンな基本スタイルパッケージとデフォルトフォントを読み込みます。最初から完全に独自のCSS構造を構築したい場合は、`useDefaults: false` を指定できます。

```dart
final rawTheme = TutisellaTheme(
  useDefaults: false,
);
```

`useDefaults: false` の場合、デフォルトフォントと組み込みコンポーネントスタイルはページに追加されません。自分で定義したカラー変数、コンポーネントスタイル、および `cssRules` のみが生成されます。

## 6. ピッカーのテーマとテキスト

日付、時刻、色、または値ピッカーを使用している場合は、それらの見た目や言語設定もテーマに紐付けることができます。

```dart
final theme = TutisellaTheme(
  pickerTheme: PickerTheme(
    primaryColor: Colors.turquoise,
    borderRadius: 12,
  ),
  pickerTexts: PickerTexts(
    cancel: 'Vazgeç',
    confirm: 'Seç',
  ),
  pickerSettings: PickerSettings(
    language: 'tr',
    mondayFirst: true,
    use24HourFormat: true,
  ),
);
```

| パラメータ | 型 | 説明 |
|---|---|---|
| `pickerTheme` | `PickerTheme` | ピッカーの色、フォント、角丸の半径を指定します。 |
| `pickerTexts` | `PickerTexts` | キャンセル、決定、月名や曜日名などのテキストをカスタマイズします。 |
| `pickerSettings` | `PickerSettings` | 言語、24時間表記、週の開始曜日、日付の順序を設定します。 |

## 7. よくある間違い

**ライトテーマにしたのに、フォーム項目やスクロールバーがダークのままです。**
`Page` 内の `isDarkTheme: false` と `TutisellaTheme` 内の `colorScheme: .light` の両方を指定していることを確認してください。

**カスタムフォントが読み込まれません。**
`FontFamily.named` はブラウザにどのフォントを探すかを伝えるだけです。フォントが組み込みでない場合は、`Import.googleFont(...)` または `Import.localFont(...)` でページに追加するのを忘れないでください。

**テーマのボタン色を変更したのにボタンが変わりません。**
ボタン自身の `decoration` パラメータで `backgroundColor` を定義している場合、その色がテーマのスタイルを上書きします。共通スタイルを有効にするには、ブロック上の個別背景を削除してください。

**すべてのページでテーマを何度も記述しなければなりません。**
1つの `TutisellaTheme` オブジェクトまたはゲッターを定義し、すべてのページの `theme` パラメータに同じオブジェクトを渡してください。

## まとめ

| 用途 | 使用する機能 |
|---|---|
| アプリケーションの色を設定する | `background`, `primary`, `surface`, `textColor` |
| ダークまたはライトモードを選択する | `colorScheme` と `Page.isDarkTheme` |
| フォントを変更する | `fontFamily` と必要に応じて `Page.imports` |
| すべての見出しやボタンのスタイルを設定する | `h1`, `button`, `input` などの `Decoration` フィールド |
| カスタムセレクタのルールを書く | `cssRules` |
| 組み込みスタイルを無効にする | `useDefaults: false` |
| ピッカーをテーマに合わせる | `pickerTheme`, `pickerTexts`, `pickerSettings` |
