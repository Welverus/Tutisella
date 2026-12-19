# Attributesとイベント

Webページ上のコンポーネントの見た目は `Decoration` クラスで管理できます。しかし、コンポーネントがユーザーとどのように対話するか、どのようなHTML属性を持つか、特定の状況でどのような処理を実行するかも定義する必要があります。

たとえば、ボタンがクリックされたときに処理を実行したり、テキスト入力欄に入力された値を読み取ったり、マウスカーソルがコンポーネントの上に乗ったことを検知したりしたい場合があります。

Tutisella! では、これらの処理を `Attributes` クラスとイベント関数を使って実現できます。

## 1. Attributesとは？

HTMLにおいて、要素に追加の情報や動作を与える特性を **attribute**（**属性**）と呼びます。

次のHTMLコードを見てみましょう。

```html
<input
  type="text"
  placeholder="書籍名"
  required
  maxlength="100"
>
```

この例では、`input` 要素に4つの異なる属性が定義されています。

| 属性 | 役割 |
|---|---|
| `type` | 入力欄の種類を指定します。 |
| `placeholder` | 入力欄が空のときに表示される説明文を指定します。 |
| `required` | 入力欄の入力を必須にします。 |
| `maxlength` | 入力できる最大文字数を制限します。 |

Tutisella! では、同じ構造を次のように作成できます。

```dart
Block.inputText(
  attributes: Attributes(
    placeholder: HtmlPlaceholder('書籍名'),
    required: HtmlRequired.yes,
    maxLength: HtmlMaxLength(100),
  ),
)
```

Tutisella! はHTML属性をDartクラスとして表現します。そのため、開発環境の自動補完や型チェック機能を活用できます。

> Tutisella! のソースコードでは、`Attributes` クラスに対して `Attributes` という型エイリアスも定義されています。どちらのクラス名も使用できますが、Block上のパラメータ名は `attributes` です。

```dart
typedef Attributes = Attributes;
```

[ソースコードを見る | Attributesクラス](https://github.com/Welverus/Tutisella/blob/main/lib/src/attributes/attributes.dart)

## 2. 属性の定義

Tutisella! には、多くのHTML属性に対応する専用のDartクラスが用意されています。

| HTML属性 | Tutisella! での対応 |
|---|---|
| `title` | `HtmlTitle` |
| `placeholder` | `HtmlPlaceholder` |
| `disabled` | `HtmlDisabled` |
| `required` | `HtmlRequired` |
| `maxlength` | `HtmlMaxLength` |
| `readonly` | `HtmlReadOnly` |
| `checked` | `HtmlChecked` |
| `alt` | `HtmlAlt` |
| `aria-label` | `HtmlAriaLabel` |
| `aria-pressed` | `HtmlAriaPressed` |

たとえば、ボタンに説明を追加して無効化してみましょう。

```dart
Block.button(
  text: '保存',
  attributes: Attributes(
    title: HtmlTitle('変更を保存'),
    disabled: HtmlDisabled.yes,
    ariaLabel: HtmlAriaLabel('保存'),
  ),
)
```

一部の属性には、あらかじめ定義された値が用意されています。

```dart
HtmlDisabled.yes
HtmlDisabled.no

HtmlRequired.yes
HtmlRequired.no
```

Dartのコンテキスト依存の省略記法を使うと、これらの記述を簡潔にできます。

```dart
Block.button(
  text: '保存',
  attributes: Attributes(
    disabled: .yes,
    required: .no,
  ),
)
```

対象のHTML要素がその属性をサポートしているかに注意してください。たとえば、`required` 属性はテキスト入力欄では意味がありますが、通常のボタンでは機能しません。

### 定義済みBlockパラメータ

一部の定義済みBlockメソッドでは、よく使われるHTML属性を直接パラメータとして提供しています。

```dart
Block.inputText(
  id: 'username',
  placeholder: 'ユーザー名',
  maxLength: 30,
  isRequired: true,
)
```

この使い方でも、内部的には対応する属性が生成されてBlockオブジェクトに渡されます。

[ソースコードを見る | Block生成メカニズム](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/block_builder.dart)

[すべてのHTML属性を見る](https://github.com/Welverus/Tutisella/tree/main/lib/src/attributes)

## 3. rawでカスタム属性を定義する

定義済みクラスがないHTML属性や、直接指定したいHTML属性には `raw` パラメータを使用できます。

```dart
Block(
  tag: 'article',
  text: 'みそさざい',
  attributes: Attributes(
    raw: {
      'data-book-id': '42',
      'data-category': 'roman',
      'data-price': 150,
    },
  ),
)
```

生成されるHTMLドキュメントでは、対象の要素は基本的に次の属性を持ちます。

```html
<article
  data-book-id="42"
  data-category="roman"
  data-price="150"
>
  みそさざい
</article>
```

`raw` パラメータは `Map<String, Object?>` 型の値を受け取ります。

サポートされている基本の値型は次のとおりです。

- `String`
- `num`
- `bool`
- `null`

同じ属性が型指定パラメータと `raw` の両方で定義されている場合、`Attributes.toMap()` の生成時には `raw` 内の値が優先されます。

### DataAttributes

HTMLの `data-*` 属性を使うと、要素にアプリケーション固有の追加情報を付与できます。

Tutisella! では、この目的のために専用の `dataAttributes` パラメータを用意しています。

```dart
Block(
  tag: 'article',
  text: 'みそさざい',
  attributes: Attributes(
    dataAttributes: {
      'book-id': HtmlDataValue.text('42'),
      'price': HtmlDataValue.number(150),
      'available': HtmlDataValue.boolean(true),
    },
  ),
)
```

この定義により、次のHTML属性が生成されます。

```html
data-book-id="42"
data-price="150"
data-available="true"
```

`data-*` 属性はユーザーから閲覧可能であることに注意してください。パスワード、APIキー、その他の機密情報をこれらのフィールドに保存しないでください。

[MDN | HTML datasetプロパティ](https://developer.mozilla.org/en-US/docs/Web/API/HTMLElement/dataset)

## 4. 属性の確認とテスト

`Attributes` クラスには、作成した属性をさまざまなデータ形式で検査できるメソッドが用意されています。

```dart
final attributes = Attributes(
  placeholder: HtmlPlaceholder('書籍名'),
  required: HtmlRequired.yes,
  raw: {
    'data-source': 'catalog',
  },
);
```

### toMap()

属性をDartのコレクションに変換します。

```dart
final values = attributes.toMap();

print(values['placeholder']);
print(values['required']);
print(values.containsKey('data-source'));
```

出力:

```text
書籍名
true
true
```

この方法により、属性が定義されているかどうか、およびどのような値を持っているかを確認できます。

### toHTML()

属性をHTML内で使用できる文字列に変換します。

```dart
print(attributes.toHTML());
```

出力:

```html
placeholder="書籍名" required data-source="catalog"
```

### toJson()

属性をJSON形式の `String` 値に変換します。

```dart
print(attributes.toJson());
```

```json
{
  "placeholder": "書籍名",
  "required": true,
  "data-source": "catalog"
}
```

イベント関数はこれらの変換には含まれません。Tutisella! はイベントとHTML属性を別々の構造で管理します。

### copyWith()

既存の `Attributes` オブジェクトの特定のプロパティを変更して、新しいオブジェクトを作成できます。

```dart
final updatedAttributes = attributes.copyWith(
  placeholder: HtmlPlaceholder('著者名'),
  required: HtmlRequired.no,
);
```

この操作は元の `attributes` オブジェクトを変更しません。

## 5. イベントとは？

Webアプリケーションにおいて、ユーザーまたはブラウザによって実行される特定の操作を **event**（**イベント**）と呼びます。

ボタンのクリック、キーボードのキー押下、ページのスクロール、フォームの送信などがその例です。

Tutisella! では、Dart関数を使ってイベントをリッスンできます。

最もシンプルな例として、ボタンを見てみましょう。

```dart
Block.button(
  text: 'クリックして',
  onClick: (details) {
    print('ボタンがクリックされました。');
  },
)
```

ユーザーがボタンをクリックするたびに、`onClick` パラメータに渡した関数が実行されます。

同じ動作を `Attributes` 経由で定義することもできます。

```dart
Block.button(
  text: 'クリックして',
  attributes: Attributes(
    onClick: HtmlOnClick((details) {
      print('ボタンがクリックされました。');
    }),
  ),
)
```

`Attributes` 経由でイベントを定義することで、対応するイベントパラメータを直接提供していないBlockメソッドでもインタラクションを作成できます。

たとえば、段落がクリックされたことを検知できます。

```dart
Block.p(
  'このテキストをクリックしてください。',
  attributes: Attributes(
    onClick: HtmlOnClick((details) {
      print('段落がクリックされました。');
    }),
  ),
)
```

ユーザー操作を実行するコンポーネントを設計する場合は、キーボードアクセシビリティの観点から `Block.button` のような目的に適したHTML要素を選択してください。

## 6. EventDetailsクラス

Tutisella! では、イベント関数の基本型が次のように定義されています。

```dart
typedef EventCallback = void Function(EventDetails details);
```

イベントが発生すると、Tutisella! は対象の関数に `EventDetails` オブジェクトを渡します。

このオブジェクトを使うと、イベントの種類、発生元の要素、マウス座標、キーボード情報などさまざまなデータにアクセスできます。

```dart
Block.button(
  id: 'save-button',
  text: '保存',
  onClick: (details) {
    print(details.type);
    print(details.id);
    print(details.clientX);
    print(details.clientY);
  },
)
```

出力例は次のとおりです。

```text
click
save-button
425
280
```

### よく使われるEventDetailsのプロパティ

| プロパティ | 説明 |
|---|---|
| `type` | 発生したイベントの種類。 |
| `id` | イベントリスナーが紐づいている要素のID。 |
| `target` | イベントが開始されたターゲット。 |
| `currentTarget` | イベントリスナーが紐づいているターゲット。 |
| `value` | ターゲット入力欄の現在の値。 |
| `checked` | ターゲット要素のチェック状態。 |
| `key` | キーボードで押されたキーの値。 |
| `code` | キーボードの物理キーのコード。 |
| `clientX` | ビューポートを基準とした水平座標。 |
| `clientY` | ビューポートを基準とした垂直座標。 |
| `pageX` | ドキュメントを基準とした水平座標。 |
| `pageY` | ドキュメントを基準とした垂直座標。 |
| `button` | 押されたマウスボタン。 |
| `ctrlKey` | Ctrlキーが押されているかどうか。 |
| `shiftKey` | Shiftキーが押されているかどうか。 |
| `altKey` | Altキーが押されているかどうか。 |
| `timeStamp` | イベントが発生した時刻情報。 |

すべてのイベントがすべてのプロパティを提供するわけではありません。たとえば、キーボードイベントにはマウス座標が含まれない場合があります。そのため、多くのプロパティはnullableとして定義されています。

[ソースコードを見る | EventDetailsとEventCallback](https://github.com/Welverus/Tutisella/blob/main/lib/src/attributes/event_details.dart)

## 7. TargetとCurrentTargetの違い

ネストされたBlock構造では、`target` と `currentTarget` の概念を正しく理解することが重要です。

次の例を見てみましょう。

```dart
Block.button(
  id: 'save-button',
  contents: [
    Block.span(
      '保存',
      id: 'save-text',
    ),
  ],
  onClick: (details) {
    print(details.target.id);
    print(details.currentTarget.id);
  },
)
```

この例では、ボタンの中に `span` 要素が含まれています。

```text
button (save-button)
└── span (save-text)
```

ユーザーがテキストの上を直接クリックすると、次の出力が得られます。

```text
save-text
save-button
```

これは、イベントが `span` 要素で開始され、親要素である `button` に設定されたイベントリスナーへ到達したためです。

| プロパティ | 値 |
|---|---|
| `details.target.id` | `save-text` |
| `details.currentTarget.id` | `save-button` |
| `details.id` | `save-button` |

イベントが開始された要素から親要素へと伝播する仕組みを **Event Bubbling**（イベントバブリング）と呼びます。

### ターゲット要素のプロパティを読み取る

`target` と `currentTarget` は `EventTargetDetails` 型のオブジェクトです。

```dart
onClick: (details) {
  print(details.currentTarget.tag);
  print(details.currentTarget.text);
  print(details.currentTarget.className);
  print(details.currentTarget.disabled);
  print(details.currentTarget.clientWidth);
  print(details.currentTarget.clientHeight);
},
```

定義済みの対応プロパティがないブラウザプロパティも、`get<T>()` メソッドで読み取ることができます。

```dart
final title = details.currentTarget.get<String>('title');
```

カスタムデータ属性にアクセスすることも可能です。

```dart
final bookId = details.currentTarget.get<String>(
  'dataset.bookId',
);
```

この式はHTML内の `data-book-id` 属性の値を読み取ります。

[MDN | Event.currentTarget](https://developer.mozilla.org/en-US/docs/Web/API/Event/currentTarget)

## 8. マウスイベント

マウスイベントを使うと、ユーザーのカーソル移動やマウスボタンによる操作を追跡できます。

| イベント | 発生タイミング |
|---|---|
| `onClick` | 要素がクリックされたとき |
| `onMouseEnter` | マウスが要素の領域に入ったとき |
| `onMouseLeave` | マウスが要素の領域から離れたとき |
| `onMouseMove` | マウスが要素の上で動いたとき |
| `onMouseDown` | マウスボタンが押されたとき |
| `onMouseUp` | マウスボタンが離されたとき |
| `onMouseOver` | マウスが要素またはその子要素の上に乗ったとき |
| `onMouseOut` | マウスが対象のターゲットの領域から離れたとき |
| `onWheel` | マウスホイールが動かされたとき |

では、マウスカーソルがボタンの上に乗ったことを検知する例を作成してみましょう。

```dart
Page(
  path: '/',
  builder: (data) => [
    Block.button(
      text: '書籍の詳細',
      attributes: Attributes(
        onMouseEnter: HtmlOnMouseEnter((details) {
          State('info').setText('書籍の詳細を表示します。');
        }),
        onMouseLeave: HtmlOnMouseLeave((details) {
          State('info').setText('');
        }),
      ),
    ),
    Block.p(
      '',
      id: 'info',
    ),
  ],
)
```

マウスがボタンの上に乗ると説明が表示され、ボタンから離れると説明が消えます。

ここでは `State` クラスを使い、`info` というIDを持つコンポーネントのテキストだけを変更しました。

### MouseEnterとMouseOverの違い

`mouseenter` イベントは要素の境界に入ったときに発生し、親要素へは伝播しません。

一方、`mouseover` イベントは伝播します。子要素間を移動すると、親要素のリスナーが再び実行される場合があります。

ネストされたコンポーネントで構成されたカードにカーソルが乗ったことを検知したい場合は、通常 `onMouseEnter` と `onMouseLeave` を使う方が適切です。

[MDN | MouseEnterとMouseOverの比較](https://developer.mozilla.org/en-US/docs/Web/API/Element/mouseenter_event)

## 9. キーボードイベント

キーボードイベントを使うと、ユーザーがどのキーを押したか、また修飾キーが押されているかどうかを確認できます。

```dart
Block.inputText(
  id: 'search',
  placeholder: '書籍を検索',
  attributes: Attributes(
    onKeyDown: HtmlOnKeyDown((details) {
      if (details.key == 'Enter') {
        final query = details.value;

        print('検索する書籍: $query');
      }
    }),
  ),
)
```

ユーザーがテキスト入力欄でEnterキーを押したときに検索処理を開始できます。

複数のキーを同時に押す操作も制御できます。

```dart
onKeyDown: HtmlOnKeyDown((details) {
  if (details.ctrlKey == true &&
      details.key?.toLowerCase() == 's') {
    details.preventDefault();

    print('保存処理を開始しました。');
  }
}),
```

この例では、ユーザーが Ctrl + S キーを押したときにリスナーに到達したイベントのデフォルト動作を防ぎ、独自の処理を実行しています。

| プロパティ | 役割 |
|---|---|
| `onKeyDown` | キーが押されたときに実行されます。 |
| `onKeyUp` | キーが離されたときに実行されます。 |
| `details.key` | キーが生成した値を返します。 |
| `details.code` | 物理キーのコードを返します。 |
| `details.repeat` | キーが押し続けられたためにイベントが繰り返されているかを示します。 |

## 10. フォームと入力イベント

ユーザーからデータを受け取るアプリケーションでは、`onInput`、`onChange`、`onSubmit` などのイベントが最もよく使われます。

### OnInput

入力欄の値がユーザーによって変更されたときに実行されます。

```dart
Block.inputText(
  id: 'username',
  placeholder: 'ユーザー名',
  onInput: (details) {
    print(details.value);
  },
)
```

ユーザーが順に `D`、`a`、`r`、`t` と入力すると、次の出力が得られます。

```text
D
Da
Dar
Dart
```

このイベントはライブ検索、文字数カウンター、リアルタイムバリデーションなどに利用できます。

### OnChange

入力欄の変更がブラウザによって確定されたときに実行されます。イベントが発生するタイミングは使用されるHTML要素によって異なります。

```dart
Block.inputText(
  placeholder: 'メールアドレス',
  onChange: (details) {
    print('新しい値: ${details.value}');
  },
)
```

テキスト入力欄では、通常ユーザーが値を変更した後にその欄からフォーカスが外れたときに発生します。

### OnSubmit

フォームが送信されたときに実行されます。

```dart
Block.form(
  onSubmit: (details) {
    details.preventDefault();

    final username = State('username').getValue();

    print('ユーザー名: $username');
  },
  contents: [
    Block.formLabel(
      'ユーザー名',
      forId: 'username',
    ),
    Block.inputText(
      id: 'username',
      isRequired: true,
    ),
    Block.submit('送信'),
  ],
)
```

`preventDefault()` を使うことで、ブラウザのデフォルトのフォーム送信動作を防ぎました。これにより、フォームデータをDartコード内で処理できます。

## 11. イベントの動作を制御する

`EventDetails` クラスは、イベントのデフォルト動作や伝播の仕組みを制御するための3つの重要なメソッドを提供しています。

### preventDefault()

キャンセル可能なイベントにおいて、ブラウザが実行するデフォルトの動作を阻止します。

```dart
details.preventDefault();
```

たとえば、フォームの標準的なHTTP送信を阻止するために使用できます。

### stopPropagation()

イベントが他の要素へ伝播するのを停止します。

```dart
Block(
  tag: 'div',
  onClick: (details) {
    print('外側の領域がクリックされました。');
  },
  contents: [
    Block.button(
      text: '削除',
      onClick: (details) {
        details.stopPropagation();

        print('削除ボタンがクリックされました。');
      },
    ),
  ],
)
```

ユーザーが削除ボタンをクリックすると、次のメッセージだけが表示されます。

```text
削除ボタンがクリックされました。
```

`stopPropagation()` を使わなかった場合、クリックイベントは親要素のリスナーにも到達してしまいます。

### stopImmediatePropagation()

イベントの伝播を停止し、さらに同じターゲット上でまだ実行されていない他のイベントリスナーの実行も阻止します。

```dart
details.stopImmediatePropagation();
```

| メソッド | デフォルト動作を阻止 | 伝播を停止 |
|---|---|---|
| `preventDefault()` | はい（イベントがキャンセル可能な場合） | いいえ |
| `stopPropagation()` | いいえ | はい |
| `stopImmediatePropagation()` | いいえ | はい |

詳しい情報については、関連するブラウザのドキュメントを参照してください。

- [MDN | preventDefault](https://developer.mozilla.org/en-US/docs/Web/API/Event/preventDefault)
- [MDN | stopPropagation](https://developer.mozilla.org/en-US/docs/Web/API/Event/stopPropagation)
- [MDN | stopImmediatePropagation](https://developer.mozilla.org/en-US/docs/Web/API/Event/stopImmediatePropagation)

## 12. 実行時に属性を変更する

Blockが作成された後にその属性を読み取ったり変更したりするには、`State` クラスを利用できます。

まず、ボタンを定義しましょう。

```dart
Block.button(
  id: 'save-button',
  text: '保存',
  disabled: true,
)
```

### 現在の属性を読み取る

```dart
final attributes = State('save-button').getAttributes();

print(attributes);
```

特定の属性が存在するかどうかを確認できます。

```dart
final isDisabled = State('save-button')
    .getAttributes()
    .containsKey('disabled');

print(isDisabled);
```

HTMLでは `disabled` のような真偽値属性が存在すること自体が、その機能が有効であることを示します。

そのため、`disabled` 属性を確認する際は、属性が存在するかどうかを調べるのが適切です。

### 属性を更新する

```dart
State('save-button').setAttributes(
  Attributes(
    disabled: .no,
    title: HtmlTitle('保存できるようになりました。'),
  ),
);
```

ボタンの有効状態を変更するための、より短い方法もあります。

```dart
State('save-button').setEnabled(true);
```

### イベントを更新する

Blockに設定されているイベントリスナーを実行時に変更できます。

```dart
State('save-button').setEvents({
  'click': (details) {
    print('新しいクリック処理が実行されました。');
  },
  'mouseenter': (details) {
    print('マウスがボタンの上にあります。');
  },
});
```

`setEvents()` は、現在のイベントセットを指定された新しいイベントセットで置き換えます。

すべてのイベントリスナーを削除するには、空のコレクションを渡します。

```dart
State('save-button').setEvents({});
```

これらの処理で使われる `State` メソッドはブラウザ上の要素と連携して動作します。したがって、対象のBlockがすでに生成され、アクセス可能な状態である必要があります。

[ソースコードを見る | State操作](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/state_operations.dart)

## 13. 実践例: お気に入りボタン

これまで学んだ機能を組み合わせて、書籍のお気に入り状態を切り替えられるUIを作成しましょう。

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      Block.h1('みそさざい'),

      Block.button(
        id: 'favorite',
        text: 'お気に入り',
        attributes: Attributes(
          ariaPressed: .falseValue,

          dataAttributes: {
            'book-id': HtmlDataValue.text('42'),
          },

          onMouseEnter: HtmlOnMouseEnter((details) {
            State('hint').setText(
              'クリックしてお気に入り状態を切り替えます。',
            );
          }),

          onMouseLeave: HtmlOnMouseLeave((details) {
            State('hint').setText('');
          }),

          onClick: HtmlOnClick((details) {
            final button = State('favorite');
            final attributes = button.getAttributes();

            final selected =
                attributes['aria-pressed'] == 'true';

            button.setAttributes(
              Attributes(
                ariaPressed: HtmlAriaPressed.fromBool(
                  !selected,
                ),
              ),
            );

            State('result').setText(
              selected
                  ? 'お気に入りから削除されました。'
                  : 'お気に入りに追加されました。',
            );
          }),
        ),
      ),

      Block.p('', id: 'hint'),

      Block.p(
        'まだ選択されていません。',
        id: 'result',
      ),
    ],
  ),
];
```

このアプリケーションで行った処理を確認しましょう。

1. `dataAttributes` を使ってボタンに書籍番号を紐づけました。
2. `ariaPressed` でボタンの初期状態を設定しました。
3. `onMouseEnter` でマウスカーソルがボタンの上に乗ったことを検知しました。
4. `onMouseLeave` で説明テキストを消去しました。
5. `onClick` でユーザーのクリック操作を捕捉しました。
6. `getAttributes()` で現在のお気に入り状態を読み取りました。
7. `setAttributes()` でボタンの状態を変更しました。
8. `setText()` で操作結果をユーザーに通知しました。

`aria-pressed` 属性は、オン・オフを切り替えられるボタンの状態を支援技術に伝えるために使用されます。

この例ではお気に入り情報は現在のUI上にのみ保持されます。情報を永続化したい場合は、ストレージシステムやサーバーサービスを使用する必要があります。

[MDN | aria-pressed属性](https://developer.mozilla.org/en-US/docs/Web/Accessibility/ARIA/Reference/Attributes/aria-pressed)

## 14. イベントは裏側でどのように動作しているのか？

Tutisella! 内で定義したDart関数がどのようにHTMLドキュメントへ渡されるのか気になるかもしれません。

次のBlockを見てみましょう。

```dart
Block.button(
  id: 'example',
  text: 'クリック',
  onClick: (details) {
    print('クリックされました。');
  },
)
```

サーバーがこのコンポーネントをHTML形式に変換すると、次のような出力を生成します。

```html
<button
  id="example"
  type="button"
  data-tutisella-id="0"
>
  クリック
</button>
```

HTML内に `onclick` 属性が存在しないことに気づくでしょう。

Tutisella! はイベント関数をHTML属性とは別のコレクションに保存します。

`Attributes` クラスにある `events` プロパティは、基本的に次のロジックで動作します。

```dart
Map<String, EventCallback> get events => {
  if (onClick != null)
    'click': onClick!.callback,

  if (onMouseEnter != null)
    'mouseenter': onMouseEnter!.callback,

  if (onMouseLeave != null)
    'mouseleave': onMouseLeave!.callback,
};
```

クライアント側のJavaScriptが実行されると、Tutisella! はBlockツリーを評価して対象のHTML要素を見つけ、ブラウザの `addEventListener()` メカニズムを使ってイベントリスナーを紐づけます。

このプロセスを簡略化すると、次のように表せます。

```text
Attributes
    │
    ├── toMap()
    │     └── HTML属性
    │
    └── events
          └── Dartイベント関数
                    │
                    ▼
            クライアントの初期化
                    │
                    ▼
          data-tutisella-id で
          HTML要素を検索
                    │
                    ▼
            addEventListener()
                    │
                    ▼
              ユーザー操作
                    │
                    ▼
          EventDetails を生成
                    │
                    ▼
           Dart関数を実行
```

UIが再評価されると、Tutisella! は既存のイベント接続も確認します。引き続き使用されるリスナーの関数を更新し、不要になった接続を削除します。

この仕組みにより、UI更新時に同じイベントが不要に何度も重複して紐づけられるのを防ぎます。

- [ソースコードを見る | HTML属性の生成](https://github.com/Welverus/Tutisella/blob/main/lib/src/attributes/html_attribute_value.dart)
- [ソースコードを見る | イベントコレクションの生成](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/attributes/attributes.dart#L1016-L1131)
- [ソースコードを見る | HTML要素へのイベントの紐づけ](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/state/reactive_web.dart#L168-L297)

## まとめ

Tutisella! では、コンポーネントの構造、見た目、属性、およびユーザーとのインタラクションは、互いに関連する異なるクラスによって管理されます。

| クラス | 責務 |
|---|---|
| `Block` | コンポーネントの構造とコンテンツ |
| `Decoration` | コンポーネントのCSSプロパティ |
| `Attributes` | HTML属性とイベント定義 |
| `EventDetails` | 発生したイベントに関する情報 |
| `EventTargetDetails` | イベントに関連するターゲットのプロパティ |
| `State` | 実行時のコンポーネントの読み取りと更新 |

これらの構造を組み合わせて使用することで、ユーザー操作に応答し、自身の状態を更新でき、ブラウザ機能を活用したコンポーネントを開発できます。
