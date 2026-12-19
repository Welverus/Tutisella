# 状態管理

アプリケーションはユーザーと対話する仕組みです。ユーザーがボタンを押し、何かを入力し、選択を行うと、それに応じて画面が変わることが期待されます。画面に表示されるデータが時間とともに変化することを**状態**と呼びます。

Tutisella! には状態を管理するための2つのツールがあります。

| ツール | 役割 |
|---|---|
| `setState()` | ページ全体を再評価し、変更された箇所のみを更新します。 |
| `State('id')` | IDを指定して単一のブロックを直接変更します。 |

このセクションでは、これら2つがどのように動作するか、どのような場面でどちらを選ぶべきか、そしてよくある間違いについて学びます。

## 1. 状態はどこに保持されるか？

Tutisella! では、状態は特別なクラスの中ではなく、通常のDart変数に保持されます。

```dart
int counter = 0;
```

この変数は `builder` 関数の外で定義します。これにより、ページが再描画されても値が保持されます。

> 状態変数はブラウザのメモリ上に存在します。ページが完全に再読み込みされると初期値に戻ります。サーバーはこれらの値を参照しません。永続的なデータについては、[セッションとストレージ](/docs/storage) のセクションを参照してください。

### 変数を builder 内で定義する

これが最もよくある間違いです。

```dart
Page(
  path: '/',
  builder: (data) {
    int counter = 0;
    return [
      .p('値: $counter'),
      .button(
        text: '増やす',
        onClick: (details) {
          counter++;
          setState();
        },
      ),
    ];
  },
)
```

このコードではカウンターは決して増えません。`setState()` が呼ばれると `builder` が再実行され、`counter` が毎回ゼロから定義し直されるためです。変数を `builder` の外に移動してください。

```dart
int counter = 0;

Page(
  path: '/',
  builder: (data) {
    return [
      .p('値: $counter'),
      .button(
        text: '増やす',
        onClick: (details) {
          counter++;
          setState();
        },
      ),
    ];
  },
)
```

## 2. setState() はどのように動作するか？

`setState()` が呼ばれると、次の処理が順番に実行されます。

1. ページの `builder` 関数が再実行されます。
2. 生成された新しいUIが、ブラウザ上の現在のUIと比較されます。
3. 変更された要素、属性、テキストのみが更新されます。
4. イベント関数が新しい値で再登録されます。

ページはリロードされず、サーバーへのリクエストも発生しません。すべてブラウザ内で完結します。

```dart
int counter = 0;

Page(
  path: '/',
  builder: (data) {
    return [
      .column(
        gap: .px(12),
        contents: [
          .h1('カウンター'),
          .p('現在の値: $counter'),
          .button(
            text: '増やす',
            onClick: (details) {
              counter++;
              setState();
            },
          ),
        ],
      ),
    ];
  },
)
```

ここでは `現在の値` のテキストのみが更新されます。見出しとボタンはそのまま残ります。

### イベント関数は常に最新の状態を保つ

`setState()` が呼ばれるたびにイベント関数も更新されます。そのため、イベント関数は常に変数の最新の値を参照します。

## 3. どの要素がどれに対応するか？

ブラウザは新しいUIを古いUIと照合する際、各要素が何であるかを識別する必要があります。Tutisella! はこれを2つの方法で行います。

- ブロックに `id` を指定した場合、そのIDを使って照合します。
- `id` を指定しない場合、構造内の順序とスタイルが使われます。

多くの場合、後者で十分です。ただし、リストのように項目が追加・削除される構造では、各項目に固定の `id` を付ける方が安全です。

```dart
List<String> tasks = ['牛乳を買う', 'コードを書く'];

.column(
  contents: [
    for (final task in tasks)
      .p(task, id: 'task-$task'),
  ],
)
```

`id` の値はページ内で一意である必要があります。

### 入力フィールド

ユーザーが入力フィールドに何かを入力したとき、`setState()` はその入力内容を消去しません。フィールドは `builder` 内の `value` の値が変更された場合にのみ更新されます。

```dart
String name = '';

.inputText(
  id: 'name',
  placeholder: 'お名前',
  onInput: (details) {
    name = details.value;
  },
),
.p('こんにちは $name'),
```

ユーザーの入力中に `setState()` を呼ばなくても、変数は最新の状態に保たれます。必要に応じてボタンが押されたときに呼び出します。

## 4. State クラス

時には1箇所だけを変更したい場合があります。そのためにページ全体を再評価するのは不要です。`State` はIDを使ってブロックを直接変更します。

```dart
.inputText(
  id: 'comment',
  placeholder: 'コメントを書く',
  onInput: (details) {
    State('counter').setText('${details.value.length} / 200');
  },
),
.p('0 / 200', id: 'counter'),
```

ユーザーが1文字入力するたびに、`counter` のテキストだけが変更されます。`builder` は再実行されません。

> `State` は `id` が指定されたブロックでのみ動作します。見つからないIDのブロックに対して呼び出してもエラーにはならず、何も起こりません。

### 変更操作

| メソッド | 説明 |
|---|---|
| `setText(テキスト)` | テキストを変更し、子ブロックをクリアします。 |
| `setDecoration(decoration)` | 現在のスタイルに新しいスタイルを追加します。 |
| `setAttributes(attributes)` | 属性を更新します。`id` は変更できません。 |
| `setContents(リスト)` | すべての子ブロックを置き換えます。 |
| `setBlock(ブロック)` | ブロック全体を新しいものに置き換えます。 |
| `setValue(値)` | 入力フィールドの値を変更します。 |
| `setChecked(選択状態)` | チェックボックスのオン・オフを切り替えます。 |
| `setEnabled(有効状態)` | ブロックを有効化または無効化します。 |
| `setVisible(表示状態)` | ブロックを表示または非表示にします。 |
| `setEvents(イベント)` | イベント関数を変更します。 |
| `addContent(ブロック)` | 末尾に新しい子ブロックを追加します。 |
| `removeContent(id)` | 指定したIDの子ブロックを削除します。 |
| `clearContents()` | すべての子ブロックを削除します。 |
| `remove()` | ブロックをページから削除します。 |
| `reset()` | `State` で行ったすべての変更を元に戻します。 |

ファイル選択 (`file`) の入力フィールドには、`setValue` で空以外の値を設定することはできません。これはブラウザのセキュリティ仕様によるものです。

### 読み取り操作

| メソッド | 戻り値 |
|---|---|
| `getText()` | ブロックのテキスト。 |
| `getValue()` | 入力フィールドの値。 |
| `getChecked()` | チェックボックスの状態。 |
| `getDecoration()` | ブロックのインラインCSS値。 |
| `getAttributes()` | ブロックの属性。 |
| `getWidth()` | 幅（ピクセル単位）。 |
| `getHeight()` | 高さ（ピクセル単位）。 |
| `exists()` | ブロックがページ上に存在するかどうか。 |

ブロックが見つからない場合、読み取りメソッドは `null` を返します。

### フォーカスとスクロール

| メソッド | 説明 |
|---|---|
| `focus()` | ブロックにフォーカスを当てます。 |
| `blur()` | フォーカスを外します。 |
| `scrollTo()` | ブロックが表示領域に入るようにスクロールします。 |

```dart
.button(
  text: 'エラー箇所へ移動',
  onClick: (details) {
    State('email').scrollTo();
    State('email').focus();
  },
)
```

### State の変更は永続的です

これは `State` を使う際に知っておくべき最も重要な挙動です。

`State` で行った変更は、その後の `setState()` 呼び出しでも保持されます。`builder` が何を生成しても、`State` の変更がその上に適用されます。

```dart
String title = 'こんにちは';

Page(
  path: '/',
  builder: (data) => [
    .h1(title, id: 'title'),
    .button(
      text: '変更',
      onClick: (details) {
        State('title').setText('変更されました！');
      },
    ),
    .button(
      text: '再描画',
      onClick: (details) {
        title = '新しいタイトル';
        setState();
      },
    ),
  ],
)
```

最初に「変更」、次に「再描画」ボタンを押しても、見出しは `変更されました！` のまま残ります。`State` の変更が `title` 変数より優先されます。

変更を元に戻すには `reset()` を使用します。

```dart
State('title').reset();
```

`reset()` はそのブロックに対するすべての `State` の変更を削除し、`setState()` でページを更新します。ブロックが `builder` の出力から消えると、そのブロック用に保持されていた変更も自動的に削除されます。

## 5. どちらを選ぶべきか？

| 状況 | 推奨 |
|---|---|
| 複数の箇所が同じデータに依存している。 | `setState()` |
| リスト、条件付きブロック、またはページ構造が変わる。 | `setState()` |
| 単一のテキストやスタイルだけが変わる。 | `State` |
| キー入力ごとに実行される処理。 | `State` |
| 入力フィールドの値を読み取る。 | `State(...).getValue()` |
| ブロックにフォーカスを当てる、またはスクロールする。 | `State` |

シンプルなルール：データを変数に保持しているなら `setState()`、画面の1箇所だけを即座に変更するなら `State` を使います。

同じページ内で両方を併用することもできます。ただし、同じブロックを `State` と `builder` の変数の両方で管理すると、`State` の変更が優先されます。1つのブロックは1つの方法で管理するようにしてください。

## 6. 実践例：タスクリスト

```dart
import 'package:tutisella/tutisella.dart';

List<String> tasks = [];

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) {
      return [
        .column(
          gap: .px(12),
          decoration: Decoration(
            maxWidth: .px(420),
          ),
          contents: [
            .h1('タスク'),
            .inputText(
              id: 'task-input',
              placeholder: '新しいタスク',
            ),
            .button(
              text: '追加',
              onClick: (details) {
                final text = State('task-input').getValue();
                if (text == null || text.trim().isEmpty) {
                  return;
                }
                tasks.add(text.trim());
                State('task-input').setValue('');
                setState();
              },
            ),
            .p('${tasks.length} 件のタスクがあります', id: 'summary'),
            for (int i = 0; i < tasks.length; i++)
              .row(
                id: 'task-$i',
                gap: .px(8),
                contents: [
                  .p(tasks[i]),
                  .button(
                    text: '削除',
                    onClick: (details) {
                      tasks.removeAt(i);
                      setState();
                    },
                  ),
                ],
              ),
          ],
        ),
      ];
    },
  ),
];
```

この例では、2つのツールが一緒に使われている点に注目してください。

- タスクリストは変数に保持されているため、`setState()` が使われています。
- 入力フィールドの値は `State` で読み取られ、クリアされています。これはデータではなく、その場限りのUI操作であるためです。

## 7. オーバーレイ構造

`showToast`、`showModal`、`showDialog` で開かれた通知やウィンドウは、`setState()` が呼ばれても消えません。ページが再描画される際もこれらの構造は維持されます。

詳しくは [Toast、Modal、Dialog](/docs/toast-modal-dialog) のセクションを参照してください。

## 8. ページが切り替わったとき

`setState()` は、その時点で開いているページに対してのみ動作します。ユーザーが別のページに移動した場合、古いページから遅延して届いた `setState()` の呼び出しは静かに無視されます。これにより、タイマーや待機中の処理が誤ったページを壊すことはありません。

同じルールが `State` にも適用されます。

## 9. サーバーでの動作

`setState()` と `State` はブラウザ上でのみ意味を持ちます。

- サーバー上では `setState()` は何もしません。
- サーバー上では `State` のメソッドは何もせず、読み取りメソッドは `null` を返します。

そのため、これらの呼び出しはイベント関数内または `pageStarted` 内で行ってください。サーバーとクライアントの区別については、[サーバーとクライアントの通信](/docs/server-and-client) のセクションを参照してください。

## 10. よくある間違い

**カウンターが増えない。**
変数を `builder` の中で定義している可能性があります。再描画のたびにリセットされます。変数を `builder` の外に出してください。

**変数は変わったのに画面が変わらない。**
`setState()` を呼び忘れています。変数を変えただけではUIは更新されません。

**`State` を呼んでも何も起こらない。**
ブロックに `id` を付けていないか、`id` のスペルが間違っているか、その時点でブロックがページ上に存在しません。`State('id').exists()` で確認できます。

**`builder` が変わっても画面が変わらない。**
以前にそのブロックへ `State` で変更を加えている可能性があります。変更は永続的です。`reset()` でクリアしてください。

**リスト項目が混ざる・入れ替わる。**
項目に固定で一意な `id` を付けてください。

**ページがフリーズする。**
`builder` の中で `setState()` を呼んでいる可能性があります。描画のたびに次の描画がトリガーされてしまいます。`setState()` はイベント関数や遅延処理の中でのみ呼び出す必要があります。

**`setState()` を頻繁に呼びすぎてページが遅くなった。**
呼び出すたびに `builder` 関数が実行されます。複数の変数を変更した場合は、まずすべてを更新してから最後に1回だけ `setState()` を呼んでください。頻繁に繰り返される小さな更新には `State` を使ってください。

## まとめ

| 項目 | 説明 |
|---|---|
| 状態はどこにあるか？ | `builder` の外にあるDart変数の中。 |
| `setState()` | `builder` を再実行し、差分のみを更新します。 |
| `State('id')` | 単一のブロックを直接変更または読み取ります。 |
| `State` は永続的 | `builder` の出力の上に適用され、`reset()` で削除されます。 |
| `id` は重要 | 照合と `State` の使用に必要です。 |
| ブラウザ専用 | サーバー上ではこれらの呼び出しは無効です。 |
