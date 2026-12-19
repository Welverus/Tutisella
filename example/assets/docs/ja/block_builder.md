# Blockの構造とBlock

Tutisella! でユーザーインターフェースを構築する際、最も頻繁に使用するクラスは `Block` クラスです。見出しから複雑なフォーム構造、画像からアニメーション付きコンポーネントまで、すべてのUI要素はこのクラスを通じて表現されます。

Tutisella! は、110（またはそれ以上！）の組み込みコンポーネントメソッドに加えて、MarkdownサポートやカスタムHTML要素を作成できる汎用的なBlock構造を提供します。

このセクションでは、組み込みコンポーネントとその使用方法、そしてバックグラウンドでどのような処理が行われているかを見ていきます。

## 1. Blockクラスの構造

Blockオブジェクトを作成する最も基本的な方法は、`Block` クラスのコンストラクタを直接使用することです。

```dart
Block(
  tag: 'div',
  id: 'welcome',
  className: 'welcome-container',
  decoration: Decoration(
    padding: .px(16),
    backgroundColor: Color(0x171717),
    borderRadius: .px(12),
  ),
  contents: [
    .h1('こんにちは、世界！'),
    .p('Tutisellaアプリへようこそ。'),
  ],
)
```

この例では、HTMLの `div` 要素を作成し、外観を設定して、その中に2つの異なるコンポーネントを配置しました。

### Blockのパラメータ

| パラメータ | 型 | 説明 |
|---|---|---|
| `tag` | `String` | 生成されるHTMLタグを指定します。 |
| `id` | `String` | コンポーネントのIDを指定します。 |
| `text` | `String?` | コンポーネントのテキスト内容を指定します。 |
| `contents` | `List<Block>?` | 子コンポーネントを含みます。 |
| `decoration` | `Decoration?` | CSSプロパティを定義します。 |
| `attributes` | `Attributes?` | HTML属性とイベントを定義します。 |
| `className` | `String?` | CSSクラスを指定します。 |
| `title` | `String?` | コンポーネントに関する追加情報を提供します。 |
| `role` | `String?` | コンポーネントのアクセシビリティロールを指定します。 |
| `tabindex` | `String?` | キーボードによるフォーカス動作を制御します。 |
| `lang` | `String?` | コンテンツの言語を指定します。 |
| `dir` | `String?` | テキストの書字方向を指定します。 |
| `dataName` | `String?` | HTML要素に `data-name` 属性を追加します。 |
| `onClick` | `EventCallback?` | クリックイベントを処理します。 |

汎用Blockコンストラクタで必須となる唯一のパラメータは `tag` の値です。一方、組み込みコンポーネントにはそれぞれの用途に応じた必須パラメータがある場合があります。

[ソースコードを見る | Blockクラス](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/block.dart)

## 2. 組み込みBlockの仕組み

Tutisella! は、すべてのHTML要素を手動で作成しなくて済むように、さまざまなヘルパーメソッドを提供しています。

たとえば、見出しを作成したい場合を考えてみましょう。

```dart
Block(
  tag: 'h1',
  text: 'こんにちは、世界！',
)
```

同じコンポーネントを次の式でも作成できます。

```dart
Block.h1('こんにちは、世界！')
```

`Block` クラスのソースコードを調べると、次のような定義が見つかります。

```dart
static const h1 = Text.h1;
static const p = Text.p;
static const row = Layout.row;
static const column = Layout.column;
static const button = Button.create;
static const image = Media.image;
```

ここでは、Dartの「関数を値として扱える」機能が活用されています。`Block.h1` は直接 `Text.h1` 関数を参照します。

したがって、次の3つの使い方は同等です。

```dart
Block first = Block.h1('こんにちは！');
Block second = Text.h1('こんにちは！');
Block third = .h1('こんにちは！');
```

3つ目の使い方はDartの **dot shorthand** 機能を利用しています。期待されるデータ型が分かっているため、クラス名を繰り返し書く必要がありません。

### buildBlock関数

ボタン、フォーム要素、メディアコンポーネント、テーブルなどの多くの組み込みコンポーネントは、バックグラウンドで `buildBlock()` という共通のヘルパー関数を利用しています。

例:

```dart
Block.button(
  text: '保存',
  disabled: false,
  onClick: (details) {
    print('保存ボタンがクリックされました。');
  },
)
```

この呼び出しは次の段階を経ます。

```text
Block.button()
      │
      ▼
Button.create()
      │
      ▼
buildBlock()
      │
      ├── HTML属性を準備
      ├── イベント関数をマッピング
      ├── 視覚プロパティを適用
      └── Blockオブジェクトを生成
```

すべてのコンポーネントがこのヘルパー関数を使うわけではありません。たとえば、テキストやレイアウトのコンポーネントには独自の生成メカニズムがあります。

`buildBlock()` はフレームワークの内部メカニズムで使用されます。アプリケーション開発時には、汎用の `Block` クラスと組み込みメソッドを使用するだけで十分です。

- [Blockメソッドの定義](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/block.dart#L351-L460)
- [buildBlock関数のソースコード](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/block_builder.dart)

## 3. テキストコンポーネント

テキストコンポーネントは `Text` クラス内に定義されています。

Tutisella! では、HTMLの意味構造を保ちながら、さまざまな目的に応じたテキスト要素を作成できます。

| Block | 用途 |
|---|---|
| `.h1()` – `.h6()` | 各レベルの見出し |
| `.p()` | 段落 |
| `.span()` | インラインテキストグループ |
| `.b()` | 視覚的に強調されたテキスト |
| `.strong()` | 重要なコンテンツ |
| `.i()` | 異なる表現や用語 |
| `.em()` | 意味的な強調 |
| `.u()` | テキストの注記・下線 |
| `.s()` | 最新ではなくなったコンテンツ |
| `.small()` | 注釈や小さいテキスト |
| `.mark()` | ハイライトされたテキスト |
| `.del()` | 削除されたコンテンツ |
| `.ins()` | 後から追加されたコンテンツ |
| `.sub()` | 下付き文字 |
| `.sup()` | 上付き文字 |
| `.code()` | ソースコード |
| `.pre()` | 整形済みテキスト |
| `.blockquote()` | ブロックレベルの引用 |
| `.q()` | インライン引用 |
| `.cite()` | 作品名や出典のタイトル |
| `.abbr()` | 略語 |
| `.kbd()` | キーボード入力 |
| `.samp()` | プログラムの出力例 |
| `.variable()` | 変数または数式 |
| `.dfn()` | 定義される用語 |
| `.time()` | 日付または時刻 |
| `.address()` | 連絡先情報 |
| `.label()` | ラベル |
| `.a()` | HTMLリンク要素 |
| `.br()` | 改行 |
| `.wbr()` | 改行可能位置 |
| `.rich()` | 複数のテキストコンポーネントの結合 |

例:

```dart
Block.column(
  contents: [
    .h1('Tutisella!'),
    .h2('インストール'),
    .p('ターミナルから次のコマンドを実行してください。'),
    .code('dart pub add tutisella'),
    .small('Dart SDKが必要です。'),
  ],
)
```

### リッチテキスト

テキストの特定の部分にだけ異なる外観や意味を持たせたい場合は、`.rich()` を使用できます。

```dart
Block.rich(
  contents: [
    .span('この操作は '),
    .strong('元に戻せません'),
    .span('。続行しますか？'),
  ],
)
```

### コードハイライト

`Decoration` 内の `highlightLanguage` プロパティを使うと、ソースコードの構文に応じた色分けを有効にできます。

```dart
Block.pre(
  '''
void main() {
  print("こんにちは、世界！");
}
''',
  decoration: Decoration(
    highlightLanguage: 'dart',
    backgroundColor: Color(0x171717),
    padding: .px(16),
    borderRadius: .px(8),
  ),
)
```

Dart、Java、Kotlin、JavaScript、TypeScript、Python、HTML、CSS、SQL、JSON、YAML、Bash、PowerShell、C、C++、CSVなどの形式がサポートされています。

- [Textソースコード](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/text.dart)
- [コードハイライトの仕組み](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/highlight_text.dart)

## 4. レイアウトコンポーネント

レイアウトコンポーネントは、他のBlockオブジェクトをページ内でどのように配置するかを決定します。

これらのコンポーネントは `Layout` クラス内に定義されており、主にCSS FlexboxとGridの機能を活用しています。

| Block | 説明 |
|---|---|
| `.row()` | コンポーネントを水平方向に並べます。 |
| `.column()` | コンポーネントを垂直方向に並べます。 |
| `.stack()` | コンポーネントを重ねて配置します。 |
| `.positioned()` | コンポーネントの絶対位置を指定します。 |
| `.wrap()` | 領域に収まらないコンポーネントを次の行に折り返します。 |
| `.grid()` | 指定された列数でグリッドを作成します。 |
| `.center()` | コンポーネントを水平・垂直方向の中央に配置します。 |
| `.spacer()` | 柔軟な余白を作成します。 |
| `.sizedBox()` | 指定したサイズの領域を作成します。 |

### RowとColumn

```dart
Block.column(
  gap: .px(16),
  contents: [
    .h1('ユーザープロフィール'),
    .row(
      gap: .px(8),
      contents: [
        .image('/assets/profile.png', width: 48),
        .strong('JeaFriday'),
        .spacer(),
        .button(text: '編集'),
      ],
    ),
  ],
)
```

`Row` と `Column` でよく使用するパラメータは次のとおりです。

| パラメータ | 説明 |
|---|---|
| `mainAlignment` | 主軸方向の配置を指定します。 |
| `crossAlignment` | 交差軸方向の配置を指定します。 |
| `gap` | コンポーネント間の間隔を指定します。 |
| `scrollable` | 主軸方向のスクロールを有効にします。 |
| `isExpanded` | フレックスレイアウト内で利用可能な領域を埋めるようにします。 |

`Row` の主軸は水平方向、`Column` の主軸は垂直方向です。この違いは配置パラメータの動作に直接影響します。

### Grid

```dart
Block.grid(
  columns: 3,
  gap: .px(12),
  contents: [
    .p('1番目'),
    .p('2番目'),
    .p('3番目'),
    .p('4番目'),
    .p('5番目'),
    .p('6番目'),
  ],
)
```

この例では3列のレイアウトが作成されます。

```text
┌───────────┬───────────┬───────────┐
│ 1番目     │ 2番目     │ 3番目     │
├───────────┼───────────┼───────────┤
│ 4番目     │ 5番目     │ 6番目     │
└───────────┴───────────┴───────────┘
```

### StackとPositioned

```dart
Block.stack(
  contents: [
    .image('/assets/product.png', width: 300),
    .positioned(
      top: 10,
      right: 10,
      content: .strong('新着'),
    ),
  ],
)
```

`Stack` は子コンポーネントを同じCSS Grid領域に配置します。`Positioned` は指定されたコンポーネントのCSS配置プロパティを変更します。

これら2つのコンポーネントを組み合わせることで、画像の上にバッジ、ボタン、または説明文を重ねて配置できます。

### contentとcontentsの違い

Tutisella! では、これら2つのパラメータは異なるデータ型を表します。

```dart
Block.center(
  content: .p('単一のコンポーネント'),
)
```

```dart
Block.column(
  contents: [
    .p('1つ目のコンポーネント'),
    .p('2つ目のコンポーネント'),
  ],
)
```

`content` は単一のBlockを受け取り、`contents` は `List<Block>` を受け取ります。

[ソースコードを見る | Layout](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/layout.dart)

## 5. ボタン

ボタンコンポーネントは `Button` クラスに定義されています。

| Block | 説明 |
|---|---|
| `.button()` | 汎用でカスタマイズ可能なボタンを作成します。 |
| `.normal()` | 標準のボタンを作成します。 |
| `.submit()` | フォームの送信処理を開始します。 |
| `.reset()` | フォーム要素を初期値にリセットします。 |

```dart
Block.button(
  text: '保存',
  onClick: (details) {
    showSuccessToast('保存しました。');
  },
)
```

ボタンの内部に他のコンポーネントを配置することもできます。

```dart
Block.button(
  contents: [
    .row(
      gap: .px(8),
      contents: [
        .icon(Icons.user, size: 20),
        .span('マイプロフィール'),
      ],
    ),
  ],
  onClick: (_) {
    Navigator.goPage('/profile');
  },
)
```

`.button()` メソッドのデフォルトのHTMLタイプは `button` に設定されています。そのため、フォーム内に配置しても自動的にフォーム送信を行うことはありません。

[ソースコードを見る | Button](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/button.dart)

## 6. 入力コンポーネント

入力コンポーネントは、ユーザーからさまざまな種類のデータを受け取るために使用されます。

| Block | 用途 |
|---|---|
| `.input()` | HTMLのinputタイプを直接指定 |
| `.inputText()` | 1行テキスト |
| `.password()` | パスワード入力 |
| `.email()` | メールアドレス |
| `.number()` | 数値 |
| `.checkbox()` | チェック可能な選択項目 |
| `.radio()` | グループ内での単一選択 |
| `.range()` | スライダーによる数値選択 |
| `.file()` | ファイル選択 |
| `.date()` | 日付選択 |
| `.color()` | 色選択 |
| `.hidden()` | 非表示のフォームフィールド |
| `.textarea()` | 複数行テキスト |
| `.select()` | 選択リスト |
| `.option()` | 選択リスト内の項目 |
| `.optionGroup()` | 選択肢のグループ化 |

### テキスト入力

```dart
Block.inputText(
  id: 'username',
  name: 'username',
  placeholder: 'ユーザー名',
  maxLength: 32,
  isRequired: true,
  onInput: (details) {
    print(details.value);
  },
)
```

ユーザーが入力した値は、後からIDを使って読み取ることもできます。

```dart
final username = State('username').getValue();
```

### 選択リスト

```dart
Block.select(
  id: 'language',
  contents: [
    .option('Türkçe', value: 'tr'),
    .option('English', value: 'en'),
    .option('Deutsch', value: 'de'),
  ],
  onChange: (details) {
    print(details.value);
  },
)
```

### チェックボックス

```dart
Block.checkbox(
  id: 'agreement',
  checked: false,
  onChange: (details) {
    print(details.checked);
  },
)
```

テキストフィールドの値は `details.value` から、チェック可能な要素の状態は `details.checked` から読み取ることができます。

入力コンポーネントがブラウザ側で行うバリデーションはユーザー体験を向上させます。サーバーへ送信されるデータは、サーバー側でも別途検証する必要があります。

[ソースコードを見る | Input](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/input.dart)

## 7. フォームコンポーネント

フォームは、相互に関連するユーザー入力を論理的な1つのまとまりにするために使用されます。

| Block | 対応するHTML | 説明 |
|---|---|---|
| `.form()` | `form` | フォームを作成します。 |
| `.fieldset()` | `fieldset` | 関連するフィールドをグループ化します。 |
| `.legend()` | `legend` | フィールドグループに見出しを追加します。 |
| `.formLabel()` | `label` | 入力要素に説明用のラベルを紐付けます。 |
| `.output()` | `output` | 処理の結果を表示します。 |

簡単な書籍検索フォームを作成してみましょう。

```dart
Block.form(
  onSubmit: (details) {
    details.preventDefault();

    final name = State('book-name').getValue();

    if (name == null || name.trim().isEmpty) {
      showWarningToast('書籍名を入力してください。');
      return;
    }

    State('result').setText('検索された書籍: $name');
  },
  contents: [
    .column(
      gap: .px(12),
      contents: [
        .formLabel(
          '書籍名',
          forId: 'book-name',
        ),
        .inputText(
          id: 'book-name',
          isRequired: true,
        ),
        .submit('検索'),
        .p('', id: 'result'),
      ],
    ),
  ],
)
```

`details.preventDefault()` はブラウザのデフォルトのフォーム送信動作を防ぎます。これにより、フォームデータをDart側で処理できるようになります。

`formLabel` 内の `forId` パラメータは、ラベルと対象の入力フィールドを意味的に結び付けます。この紐付けはキーボードやスクリーンリーダーを使用する訪問者にとって重要です。

[ソースコードを見る | Form](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/form.dart)

## 8. メディアコンポーネント

Tutisella! は、画像、音声、動画、ベクター描画を `Media` クラスを通じて管理します。

| Block | 用途 |
|---|---|
| `.icon()` | 組み込みベクターアイコン |
| `.image()` | 画像 |
| `.video()` | 動画プレーヤー |
| `.audio()` | 音声プレーヤー |
| `.source()` | 代替メディアソース |
| `.track()` | 字幕およびテキストトラック |
| `.picture()` | 条件に応じた画像ソースの切り替え |
| `.iframe()` | 外部HTMLドキュメント |
| `.canvas()` | プログラムによる描画領域 |
| `.svg()` | ベクターグラフィック |
| `.svgPath()` | SVG描画パス |

### 画像の使用

```dart
Block.image(
  Assets.get('images/book.png'),
  alt: '書籍の表紙',
  width: 240,
  lazy: true,
  decoration: Decoration(
    borderRadius: .px(12),
  ),
)
```

`alt` パラメータは画像の代替テキストを提供します。`lazy` プロパティを使用すると、ブラウザによる画像の読み込みを遅延させることができます。

### アイコンの使用

```dart
Block.icon(
  Icons.user,
  size: 32,
  color: Colors.turquoise,
  label: 'ユーザープロフィール',
)
```

Tutisella! の組み込みアイコンはSVGコンポーネントとして生成されます。`IconWeight` を通じてサポートされているさまざまなアイコンの太さを選択できます。

### 動画の使用

```dart
Block.video(
  controls: true,
  contents: [
    .source(
      Assets.get('videos/example.mp4'),
      type: 'video/mp4',
    ),
    .track(
      Assets.get('videos/subtitles.vtt'),
      lang: 'ja',
      label: '日本語',
    ),
  ],
)
```

- [Mediaソースコード](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/media.dart)
- [アイコンシステム](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/icons/icon.dart)
- [組み込みアイコン一覧](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/icons/icons.dart)

## 9. リストコンポーネント

HTMLには順序付きリスト、順序なしリスト、説明リストを作成するための要素があります。Tutisella! はこれらの要素を `ListView` クラスを通じて提供します。

| Block | 対応するHTML |
|---|---|
| `.ordered()` | `ol` |
| `.unordered()` | `ul` |
| `.item()` | `li` |
| `.description()` | `dl` |
| `.term()` | `dt` |
| `.definition()` | `dd` |

### 順序付きリスト

```dart
Block.ordered(
  contents: [
    .item(text: 'Dart SDKをインストールする。'),
    .item(text: '新しいプロジェクトを作成する。'),
    .item(text: 'Tutisellaパッケージを追加する。'),
  ],
)
```

### 動的リスト

Dartのコレクション構文を使用して、データリストを直接UIに変換できます。

```dart
final languages = [
  'Dart',
  'Java',
  'Kotlin',
  'Python',
];

final list = Block.unordered(
  contents: [
    for (final language in languages)
      .item(text: language),
  ],
);
```

### 説明リスト

```dart
Block.description(
  contents: [
    .term('Page'),
    .definition('Webページを表します。'),
    .term('Block'),
    .definition('UIコンポーネントを表します。'),
  ],
)
```

[ソースコードを見る | ListView](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/list_view.dart)

## 10. テーブルコンポーネント

テーブルは、行と列の関係を持つデータを表示するために使用されます。

| Block | 対応するHTML | 役割 |
|---|---|---|
| `.table()` | `table` | テーブルを作成します。 |
| `.tableHead()` | `thead` | ヘッダーセクションを作成します。 |
| `.tableBody()` | `tbody` | データセクションを作成します。 |
| `.tableFoot()` | `tfoot` | フッターセクションを作成します。 |
| `.tableRow()` | `tr` | 行を作成します。 |
| `.tableCell()` | `td` | データセルを作成します。 |
| `.tableHeader()` | `th` | 見出しセルを作成します。 |

```dart
Block.table(
  caption: '書籍リスト',
  headers: [
    .tableRow(
      contents: [
        .tableHeader(text: '書籍', scope: 'col'),
        .tableHeader(text: '著者', scope: 'col'),
      ],
    ),
  ],
  rows: [
    .tableRow(
      contents: [
        .tableCell(text: 'Çalıkuşu'),
        .tableCell(text: 'Reşat Nuri Güntekin'),
      ],
    ),
    .tableRow(
      contents: [
        .tableCell(text: 'İnce Memed'),
        .tableCell(text: 'Yaşar Kemal'),
      ],
    ),
  ],
)
```

生成されるテーブルは次のデータを表示します。

| 書籍 | 著者 |
|---|---|
| Çalıkuşu | Reşat Nuri Güntekin |
| İnce Memed | Yaşar Kemal |

`Block.table()` メソッドは `headers`、`rows`、`footer` パラメータを使用して、対応するHTMLセクションを自動的に生成します。

セルを結合するには `colSpan` および `rowSpan` プロパティを使用できます。

[ソースコードを見る | Table](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/table.dart)

## 11. ナビゲーションコンポーネント

ナビゲーションコンポーネントは、ユーザーが別のページへ移動したりファイルをダウンロードしたりするために使用されます。

| Block | 説明 |
|---|---|
| `.link()` | リンクを作成します。 |
| `.nav()` | ナビゲーションリンクをグループ化します。 |
| `.download()` | ファイルダウンロードリンクを作成します。 |

```dart
Block.nav(
  label: 'メインメニュー',
  contents: [
    .row(
      gap: .px(16),
      contents: [
        .link('/', text: 'ホーム'),
        .link('/books', text: '書籍'),
        .link('/about', text: '概要'),
      ],
    ),
  ],
)
```

`Block.link()` は実際のHTML `a` 要素を生成します。適切なリンクは Tutisella! のクライアントサイドナビゲーションシステムによって管理されます。

ブラウザ標準の遷移動作を使用したい場合は、`native` パラメータを有効にできます。

```dart
Block.link(
  'https://dart.dev',
  text: 'Dartドキュメント',
  target: '_blank',
  native: true,
)
```

ファイルダウンロードリンクを作成するには次のようにします。

```dart
Block.download(
  Assets.get('documents/guide.pdf'),
  text: 'ガイドをダウンロード',
  fileName: 'guide.pdf',
)
```

[ソースコードを見る | Navigation](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/navigation.dart)

## 12. Markdownコンポーネント

Tutisella! は、Markdown形式のテキストを直接Blockツリーに変換できます。

```dart
Block.markdown('''
# Tutisella!

これは **Markdown** の例です。

- 1つ目の項目
- 2つ目の項目
- 3つ目の項目
''')
```

Markdownコンテンツが処理される際、次の段階が実行されます。

1. テキストがMarkdownパーサーによって読み取られます。
2. 見出し、段落、リスト、その他のコンテンツが解析されます。
3. サポートされている要素がBlockオブジェクトに変換されます。
4. リンクや画像のアドレスが検証されます。
5. 言語情報が指定されたコードブロックには構文ハイライトが適用されます。

MarkdownサポートはGitHub Flavored Markdown拡張機能を利用しています。Tutisella! は解析された要素を自身がサポートするタグのみに制限します。

Markdownファイルを `Assets.readFile()` で読み取ることもできます。

```dart
final content = await Assets.readFile(
  'docs/introduction.md',
);
```

その後、取得したテキストをUIに渡すことができます。

```dart
Block.markdown(content)
```

ファイル読み込み処理は非同期であるため、同期的に動作する `Page.builder` 内で直接この処理を実行すべきではありません。

[ソースコードを見る | Markdownメカニズム](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/block.dart#L221-L327)

## 13. アニメーションコンポーネント

Tutisella! は、状態変化時にコンポーネントの視覚プロパティ間でトランジションを作成するためのアニメーション付きBlockメソッドを提供しています。

| Block | 制御するプロパティ |
|---|---|
| `.animatedOpacity()` | 不透明度 |
| `.animatedScale()` | スケール |
| `.animatedRotation()` | 回転 |
| `.animatedSlide()` | 水平および垂直方向の移動 |
| `.animatedPadding()` | 内側の余白 |
| `.animatedContainer()` | 複数の視覚プロパティ |
| `.animatedPositioned()` | 位置とサイズ |
| `.animatedAlign()` | 配置 |
| `.animatedSwitcher()` | コンテンツの切り替え |
| `.animatedSize()` | コンテンツに応じたサイズ変更 |
| `.animatedCrossFade()` | 2つのコンポーネント間の不透明度トランジション |

簡単な不透明度アニメーションを作成してみましょう。

```dart
bool visible = true;

Block animationExample() {
  return .column(
    gap: .px(12),
    contents: [
      .animatedOpacity(
        opacity: visible ? 1.0 : 0.0,
        content: .h2('こんにちは、世界！'),
      ),
      .button(
        text: '表示を切り替え',
        onClick: (_) {
          visible = !visible;
          setState();
        },
      ),
    ],
  );
}
```

`visible` 変数が更新されると、`setState()` がUIを再評価します。不透明度の値が変化したコンポーネントは、定義されたトランジションプロパティに従ってアニメーションを再生します。

アニメーションの再生時間とトランジションの挙動は、`Motion` クラスを通じて設定できます。

- [AnimatedBlocksソースコード](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/animated_blocks.dart)
- [Motionソースコード](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/motion.dart)

## 14. ゲームサーフェス

Tutisella! は、2Dゲームやリアルタイム描画を作成するための専用のゲームサーフェスを提供しています。

```dart
Block.gameSurface(
  id: 'game',
  width: 800,
  height: 600,
)
```

このコンポーネントは、ゲームエンジンが認識できる特別な属性を持つHTML Canvas要素を生成します。

ゲームループは `startGame()` 関数で開始します。

```dart
startGame(
  'game',
  update: (game, delta) {
    // ゲームの状態を更新します。
  },
  draw: (game) {
    game.canvas.clear('#171717');

    game.canvas.circle(
      400,
      300,
      40,
      color: '#40E0D0',
    );
  },
);
```

`update` 関数はゲームロジックを、`draw` 関数は描画処理を担当します。この関数はゲームサーフェスが生成された後、たとえば `pageStarted` 内で呼び出すことができます。

[ソースコードを見る | GameSurface](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_surface.dart)

## 15. BlockがHTMLに変換される仕組み

Tutisella! のUI生成メカニズムの中心には `toHTML()` メソッドがあります。

```dart
final block = Block.p(
  'Dart & HTML',
  id: 'example',
);

print(block.toHTML());
```

生成される出力は次のとおりです。

```html
<p id="example" data-tutisella-id="0">Dart &amp; HTML</p>
```

ここでは注意すべきいくつかの重要な処理が行われています。

### IDの生成

コンポーネントにIDが指定されていない場合、Tutisella! はツリー内のコンポーネントの位置を利用して自動的にIDを生成します。

```dart
Block.column(
  contents: [
    .h1('見出し'),
    .p('説明'),
    .button(text: '保存'),
  ],
)
```

この構造が最初のトップレベルコンポーネントであると仮定すると、自動IDは次のように生成されます。

```text
tutisella-auto-0
├── tutisella-auto-0-0
├── tutisella-auto-0-1
└── tutisella-auto-0-2
```

`data-tutisella-id` 属性はツリー内のコンポーネントの位置を示します。フレームワークは、イベントリスナーを対応するHTML要素にマッピングする際にこの情報を利用します。

自動IDはコンポーネントの順序が変わると変化する可能性があります。`State` で管理するコンポーネントには、固有で固定のIDを自分で指定する必要があります。

### テキストの処理

HTML内で特別な意味を持つ文字がテキスト内容に使用されると、適切なHTML文字参照に変換されます。

例:

```dart
Block.p('<strong>こんにちは</strong>')
```

この使い方では、HTMLタグがそのままテキストとしてユーザーに表示されます。太字のテキストを作成するには、対応するコンポーネントを使用する必要があります。

```dart
Block.strong('こんにちは')
```

Tutisella! はさらに、改行、タブ、または連続した空白を含むテキストに対して、必要な場合に `white-space: pre-wrap` スタイルを自動的に追加します。

### 子コンポーネントの生成

Block内に他のBlockオブジェクトが含まれている場合、それぞれに対して `toHTML()` メソッドが呼び出されます。

ソースコード内ではこの処理が次のように実装されています。

```dart
String content = "";

for (int i = 0; i < (contents?.length ?? 0); i++) {
  content += contents![i].toHTML(path: "$path-$i");
}
```

この処理はすべての子コンポーネントが生成されるまで続きます。

`img`、`input`、`br`、`source` のようなコンテンツを受け付けないHTML要素にテキストや子コンポーネントが渡された場合、フレームワークは警告を出力し、該当のコンテンツをスキップします。

[ソースコードを見る | Block.toHTML()](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/block.dart#L66-L185)

## 16. Blockオブジェクトの複製と変換

Blockクラスは、既存のコンポーネントから新しいコンポーネントを作成したり、コンポーネントのデータを別の形式で表現したりするためのメソッドを提供しています。

### copyWith()

既存のBlockオブジェクトの特定のプロパティを変更して、新しいBlockを作成します。

```dart
final original = Block.p(
  '1つ目のテキスト',
  decoration: Decoration(
    color: Colors.white,
    fontSize: .px(16),
  ),
);

final modified = original.copyWith(
  text: '2つ目のテキスト',
);
```

`original` オブジェクトのテキストは変更されません。`modified` オブジェクトは同じ外観プロパティを保持したまま、新しいテキストを使用します。

### toMap()

Blockオブジェクトのサポートされているプロパティを `Map<String, dynamic>` 構造に変換します。

```dart
final block = Block.h1(
  'こんにちは',
  id: 'title',
);

final map = block.toMap();
```

取得されるデータ:

```json
{
  "tag": "h1",
  "id": "title",
  "text": "こんにちは"
}
```

### toJson()

`toMap()` によって生成されたデータをJSON形式のStringに変換します。

```dart
final json = block.toJson();
```

イベント関数などの実行可能なDartコードはこの変換には含まれません。したがって、JSON出力にはコンポーネントのすべての実行時動作が保存されるわけではありません。

## 17. Blockと状態管理の関係

Blockを作成すると、UIがどのように見えるべきかを定義したことになります。ブラウザに表示されるコンポーネントは、その定義の結果として生成されたDOM要素です。

Tutisella! は、これら2つの構造間の関係をリアクティブな状態管理によって維持します。

例として、再利用可能な書籍カードを作成してみましょう。

```dart
Block bookCard(
  String id,
  String title,
  String author,
) {
  return Block(
    tag: 'article',
    id: 'book-$id',
    decoration: Decoration(
      padding: .px(16),
    ),
    contents: [
      .h2(title),
      .p(
        '著者はまだ表示されていません。',
        id: 'author-$id',
      ),
      .button(
        text: '著者を表示',
        onClick: (_) {
          State('author-$id').setText(author);
        },
      ),
    ],
  );
}
```

このコンポーネントをページ内で使用してみましょう。

```dart
Page(
  path: '/',
  builder: (_) => [
    .h1('マイライブラリ'),

    bookCard(
      '42',
      'Çalıkuşu',
      'Reşat Nuri Güntekin',
    ),

    bookCard(
      '57',
      'İnce Memed',
      'Yaşar Kemal',
    ),
  ],
)
```

各書籍カードは同じ関数によって生成されますが、異なるIDを持っています。ユーザーが1つ目のカードのボタンをクリックすると、`author-42` のIDを持つコンポーネントのテキストのみが更新されます。

全体的な動作フローは次のとおりです。

```text
Block定義
       │
       ▼
HTML生成
       │
       ▼
ブラウザDOMツリー
       │
       ▼
イベントリスナーのバインド
       │
       ▼
ユーザー操作
       │
       ├── setState()
       │     └── ページツリーを再評価
       │
       └── State(id)
             └── 該当コンポーネントを更新
                      │
                      ▼
                   DOM更新
```

`setState()` が呼び出されると、ページのBlockツリーが再評価され、現在のDOMと比較されます。一方、`State(id)` を通じて行われた変更では、該当コンポーネントおよび必要に応じてその子コンポーネントに対して処理が行われます。

この違いは、特に多くのコンポーネントを含むページでどの状態管理手法を使うかを決定する際に重要です。

関連メカニズムのソースコードは以下のファイルから確認できます。

- [リアクティブUIとDOM更新システム](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart)
- [Blockに対して実行される状態操作](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/state_operations.dart)
- [入力フィールドの状態管理](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/input_state.dart)