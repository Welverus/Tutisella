# Tutisella! のすべて

Web アプリケーションを構成する基本的な要素を考えてみましょう。ユーザーがアクセスできるページ、そのページに含まれる見出し、テキスト、画像、ボタン、そしてそれらの配置方法を決めるレイアウトなどがあります。

Tutisella! は、これらすべての構造を 2 つの基本クラスを中心に構成します。

- **Page** は Web ページを表します。
- **Block** はページのインターフェースを構成するコンポーネントを表します。

Tutisella! でアプリケーションを開発する際に出会う多くの構造は、直接的または間接的にこれら 2 つのクラスに関連しています。そのため、まずこれらのクラスの役割と相互関係を理解する必要があります。

## 1. Page とは？

Web ページには、画面に表示されるコンテンツに加えて、アドレス、タイトル、説明、テーマ、およびさまざまな動作があります。

Tutisella! では、これらすべてのプロパティが `Page` クラス内に定義されます。

```dart
Page(
  path: '/',
  seo: const Seo(
    title: 'Ana Sayfa',
    description: 'Web sitemin ana sayfası.',
  ),
  builder: (data) {
    return [
      Block.h1('Merhaba Dünya!'),
      Block.p('Web siteme hoş geldiniz.'),
    ];
  },
)
```

この例には、それぞれ異なる 3 つの責務があります。

| プロパティ | 責務 |
|---|---|
| `path` | ページがどのアドレスで表示されるかを決定します。 |
| `seo` | ページのタイトル、説明、その他のメタデータを定義します。 |
| `builder` | ページのインターフェースを構築します。 |

たとえば、`Seo` 内で定義する `title` は、ブラウザのタブに表示されるページタイトルを決定します。一方、`Block.h1()` は、ページの本文内でユーザーに表示される見出しを作成します。

どちらも見出しですが、HTML ドキュメント内では異なる役割を担います。

```html
<html>
  <head>
    <title>Ana Sayfa</title>
  </head>
  <body>
    <h1>Merhaba Dünya!</h1>
    <p>Web siteme hoş geldiniz.</p>
  </body>
</html>
```

上記の HTML は、この例を簡略化した対応表です。

`Page` クラスが持つすべてのプロパティは、[Tutisella! ソースコード内の page.dart ファイル](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page.dart)で確認できます。

## 2. Block とは？

`Block` は Tutisella! の基本的なインターフェース単位です。HTML 要素の種類、内容、見た目、属性、およびそれが持つインタラクションを定義できます。

たとえば、段落を作成したい場合を考えてみましょう。

```dart
Block(
  tag: 'p',
  text: 'Merhaba Dünya!',
)
```

この定義によって生成される HTML 要素の基本的な対応は次のとおりです。

```html
<p>Merhaba Dünya!</p>
```

同じ処理は、Tutisella! が提供する組み込みメソッドを使っても実現できます。

```dart
Block.p('Merhaba Dünya!')
```

どちらの書き方でも `Block` オブジェクトが生成されます。

`Block` クラスの主なプロパティの一部は次のとおりです。

| プロパティ | 説明 |
|---|---|
| `tag` | 生成される HTML 要素の種類。 |
| `id` | コンポーネントの一意の識別子。 |
| `text` | コンポーネントのテキスト内容。 |
| `contents` | コンポーネント内に含まれる他のコンポーネント。 |
| `decoration` | コンポーネントの視覚的なプロパティ。 |
| `attributes` | HTML 属性とイベント定義。 |
| `className` | コンポーネントの CSS クラス。 |
| `onClick` | クリックが発生したときに実行される関数。 |

ここで重要な点があります。Tutisella! における `Block` の概念は、CSS の `display: block` プロパティとは無関係です。`span`、`button`、`img`、または `input` 要素も、Tutisella! 内では 1 つの Block として表現されます。

関連するソースコードは [block.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/block.dart) ファイルで確認できます。

## 3. なぜすべてが Block なのか？

見出し、ボタン、画像はそれぞれ大きく異なる特徴を持っています。それでも、インターフェース内で共存し、同じ方法で管理できる必要があります。

次の例を見てみましょう。

```dart
List<Block> contents = [
  Block.h1('Profilim'),
  Block.image('/assets/profile.png'),
  Block.p('JeaFriday'),
  Block.button(
    text: 'Profili düzenle',
    onClick: (details) {
      print('Düzenleme başlatıldı.');
    },
  ),
];
```

このリストには 4 つの異なる HTML 要素が含まれています。しかし Dart の観点では、それぞれの戻り値の型が `Block` であるため、すべてを同じリスト内に格納できます。

この共通構造により、次のことが可能になります。

- 異なるコンポーネントを同じデータ構造内に保持できます。
- コンポーネント同士を入れ子にすることができます。
- インターフェースを Dart 関数によって再利用可能にできます。
- すべてのコンポーネントを共通の HTML 生成プロセスに通すことができます。
- 状態管理をさまざまな種類のコンポーネントに適用できます。

このアプローチにより、フレームワークがコンポーネントの種類ごとに完全に独立したインターフェース管理システムを開発する必要性が減ります。

### 組み込みコンポーネントはどのように動作するのか？

Tutisella! で `Block.h1()`、`Block.image()`、または `Block.button()` のような式を使用すると、背後で該当するコンポーネントを生成するヘルパーメソッドが実行されます。

たとえば、`Block` クラス内には次のような定義があります。

```dart
static const h1 = Text.h1;
static const p = Text.p;
static const row = Layout.row;
static const column = Layout.column;
static const button = Button.create;
static const image = Media.image;
```

そのため、次の 2 つの記述は同じコンポーネントを生成します。

```dart
Block.h1('Merhaba Dünya!')
```

```dart
Text.h1('Merhaba Dünya!')
```

Tutisella! は、さまざまなカテゴリに分類されたコンポーネントに対して、`Block` を通じた共通のアクセスポイントを提供します。

これらの構造がどのように構築されているかは、関連するソースファイルで確認できます。

- [Text | テキストコンポーネント](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/text.dart)
- [Layout | レイアウトコンポーネント](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/layout.dart)
- [Button | ボタンコンポーネント](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/button.dart)
- [Media | メディアコンポーネント](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/media.dart)
- [Input | 入力コンポーネント](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/input.dart)

## 4. Block ツリー

Web ページ上の要素は、多くの場合、階層的な関係を持っています。カードの中に画像、見出し、説明が含まれることがあります。そしてそのカード自体も、別のレイアウト要素の中に配置されることがあります。

Tutisella! では、この関係は `contents` プロパティによって構築されます。

```dart
Block.column(
  contents: [
    Block.h1('Kitaplığım'),
    Block.row(
      contents: [
        Block.image(
          '/assets/book.png',
          width: 100,
        ),
        Block.column(
          contents: [
            Block.h2('Kürk Mantolu Madonna'),
            Block.p('Sabahattin Ali'),
          ],
        ),
      ],
    ),
  ],
)
```

このコードが生成するインターフェース構造は、ツリー形式で次のように表すことができます。

```text
Column
├── H1
└── Row
    ├── Image
    └── Column
        ├── H2
        └── P
```

この構造では、他のコンポーネントを内部に含むコンポーネントを親コンポーネント、その内部に含まれるコンポーネントを子コンポーネントと呼ぶことができます。

Block の `contents` プロパティも同様に `List<Block>` 型です。これにより、インターフェースを必要な深さまで構築できます。

ただし、HTML のルールは引き続き有効です。たとえば、`img`、`input`、`br` などの HTML 要素は子要素を持つことができません。

この階層的なアプローチは、ブラウザが HTML ドキュメントを表現するために使用する [Document Object Model (DOM)](https://developer.mozilla.org/en-US/docs/Web/API/Document_Object_Model/Introduction) 構造と直接関連しています。

## 5. 独自のコンポーネントを作成する

アプリケーションのさまざまな箇所で同じインターフェースを使いたい場合があります。たとえば、書籍販売サイトでは、すべての書籍に対して似たようなカードデザインが必要になります。

Tutisella! で独自のコンポーネントを作成するには、`Block` を返す Dart 関数を書くだけで十分です。

```dart
Block bookCard({
  required String title,
  required String author,
}) {
  return Block.column(
    gap: .px(8),
    decoration: Decoration(
      padding: .px(16),
      backgroundColor: Color(0x171717),
      borderRadius: .px(12),
    ),
    contents: [
      .h2(title),
      .p(author),
    ],
  );
}
```

これで、このコンポーネントを異なるデータで好きなだけ再利用できるようになります。

```dart
Page(
  path: '/books',
  builder: (data) {
    return [
      .h1('Kitaplığım'),
      .column(
        gap: .px(12),
        contents: [
          bookCard(
            title: 'Kürk Mantolu Madonna',
            author: 'Sabahattin Ali',
          ),
          bookCard(
            title: 'Çalıkuşu',
            author: 'Reşat Nuri Güntekin',
          ),
          bookCard(
            title: 'Saatleri Ayarlama Enstitüsü',
            author: 'Ahmet Hamdi Tanpınar',
          ),
        ],
      ),
    ];
  },
)
```

カードの見た目を変更したいときは、`bookCard()` 関数を編集するだけで済みます。

### 複数の Block を返す

場合によっては、コンポーネントを新しいコンテナ要素の中に配置せずにまとめて使いたいことがあります。

そのためには、`List<Block>` を返す関数を作成できます。

```dart
List<Block> pageHeader() {
  return [
    .h1('Kitaplığım'),
    .p('Okumak istediğiniz kitabı seçin.'),
    .sizedBox(height: 20),
  ];
}
```

この関数が返すリストは、Dart のスプレッド演算子を使って既存のリストに追加できます。

```dart
Page(
  path: '/books',
  builder: (data) {
    return [
      ...pageHeader(),
      bookCard(
        title: 'Çalıkuşu',
        author: 'Reşat Nuri Güntekin',
      ),
    ];
  },
)
```

`...` 演算子は、返されたリストの要素をその位置に個別に展開して追加します。これにより、余分な HTML コンテナが生成されることはありません。

この点に関する詳細は、[Dart コレクションとスプレッド演算子](https://dart.dev/language/collections#spread-operators)のドキュメントで確認できます。

## 6. Page と Block はどのように HTML に変換されるのか？

Tutisella! はページを生成する際、まず該当する `Page` オブジェクトを特定します。次に、そのページの `builder` 関数を実行して `List<Block>` を取得します。

各 Block には、自身の HTML 表現を生成できる `toHTML()` メソッドがあります。

```dart
final block = Block.h1('Merhaba Dünya!');

print(block.toHTML());
```

ある Block の内部に別の Block オブジェクトが含まれている場合、それらの `toHTML()` メソッドも呼び出されます。この処理は、ツリーの最下層にあるコンポーネントに到達するまで続きます。

コンピュータサイエンスでは、この手法は[再帰 (recursion)](https://developer.mozilla.org/en-US/docs/Glossary/Recursion)と呼ばれます。

生成プロセスは次のように簡略化して表すことができます。

```text
Page
  │
  └── builder(data)
        │
        └── List<Block>
              │
              ├── Block.toHTML()
              ├── Block.toHTML()
              │     ├── Block.toHTML()
              │     └── Block.toHTML()
              └── Block.toHTML()
                        │
                        ▼
                  HTML Belgesi
```

サーバーは、得られた HTML コンテンツをページの SEO 情報、テーマ、外部リソース、および必要な JavaScript ファイルと組み合わせてブラウザに送信します。

クライアント側では、同じインターフェース定義がイベントリスナーのバインドや、DOM に対する状態変更の適用に使用されます。

このプロセスのソースコードは、以下のファイルで確認できます。

| ソース | 役割 |
|---|---|
| [page.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page.dart) | ページ定義とコンテンツ生成 |
| [block.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/block.dart) | コンポーネント定義と HTML 変換 |
| [page_renderer.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart) | HTML ドキュメントの生成 |
| [reactive_web.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart) | クライアントのインタラクションと DOM 更新 |

## 7. いつ Page を使い、いつ Block を使うべきか？

インターフェースを開発する際は、作成する構造が独立したページなのか、それとも既存ページの一部なのかを判断する必要があります。

| 作成する構造 | 使用する型 |
|---|---|
| トップページ | `Page` |
| ユーザープロフィールページ | `Page` |
| 商品詳細ページ | `Page` |
| ナビゲーションバー | `Block` |
| ユーザープロフィールカード | `Block` |
| 商品カード | `Block` |
| ログインフォーム | `Block` |
| 複数の独立したインターフェース要素 | `List<Block>` |

たとえば、ショッピングアプリケーションでは `/products` アドレスは 1 つの Page で表されます。このページに表示される各商品カードは Block として作成できます。ユーザーが商品を選択したときにアクセスする `/products/:id` アドレスも、別の Page として定義できます。

この分離により、アプリケーションのルーティング構造とインターフェースコンポーネントを互いに独立して開発できるようになります。ページはアプリケーションのアドレス指定可能なセクションを構成し、Block オブジェクトはそれらのセクションのコンテンツを構成します。