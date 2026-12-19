# クイックスタート

Tutisella! のクイックスタートガイドへようこそ。このセクションでは、開発環境を準備し、最初の Web アプリケーションを作成して、Tutisella! の基本的な動作原理を学びます。

このガイドを通して、シンプルな Web ページを作成し、ページの見た目を整え、ユーザー操作に応答するカウンターを構築します。

## 1. 動作要件

Tutisella! を使用するには、コンピューターに [Dart SDK](https://dart.dev/get-dart) がインストールされていれば十分です。Flutter、Node.js、または追加の Web 開発環境をインストールする必要はありません。

始める前に、ターミナルで Dart のバージョンを確認してください。

```bash
dart --version
```

Tutisella! には、少なくとも Dart 3.14.2 以降が必要です。

Dart プログラミング言語にまだ馴染みがない場合は、[Dart 言語入門](https://dart.dev/language) ドキュメントを確認することをおすすめします。

## 2. 最初のプロジェクトを作成する

ターミナルを開き、以下のコマンドを順番に実行してください。

```bash
dart create -t console my_app
cd my_app
dart pub add tutisella
```

これらのコマンドにより、順番に以下の処理が行われます。

1. `my_app` という名前の新しい Dart プロジェクトを作成しました。
2. 作成したプロジェクトのディレクトリに移動しました。
3. Tutisella! パッケージをプロジェクトの依存関係に追加しました。

Web アプリケーションを開発しているにもかかわらず `console` テンプレートを使用していることに気づいたかもしれません。これは、アプリケーションが Dart HTTP サーバー経由で起動されるためです。ブラウザが必要とする HTML、CSS、JavaScript の出力生成は Tutisella! が担当します。

Dart のプロジェクト作成とパッケージ管理の詳細については、[dart create](https://dart.dev/tools/dart-create) および [dart pub add](https://dart.dev/tools/pub/cmd/pub-add) のドキュメントを参照してください。

## 3. プロジェクト構成を準備する

プロジェクトの `bin` ディレクトリに `my_app.dart` という名前のファイルが作成されているのが確認できます。同じディレクトリに `app.dart` という名前の新しいファイルを作成してください。

この段階で使用するファイルは以下のとおりです。

```text
my_app/
├── bin/
│   ├── my_app.dart
│   └── app.dart
└── pubspec.yaml
```

| ファイル | 役割 |
|---|---|
| `my_app.dart` | アプリケーションのエントリーポイントです。ここでサーバーが起動されます。 |
| `app.dart` | ページとユーザーインターフェースが定義されるファイルです。 |
| `pubspec.yaml` | プロジェクト情報、SDK 要件、依存関係が含まれます。 |

Tutisella! はクライアント側で動作するコードをコンパイルする際、エントリーファイルと同じディレクトリにある `app.dart` ファイルを探します。そのため、ファイル名と配置場所が重要になります。

## 4. サーバーを設定する

`bin/my_app.dart` ファイルの現在の内容を以下のコードに置き換えてください。

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

void main() {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
  );
}
```

Dart アプリケーションでは、プログラムの実行が開始される地点は `main()` 関数です。ここでは `Tutisella` オブジェクトを作成し、`init()` メソッドでアプリケーションを起動しています。

使用しているパラメーターを確認しましょう。

| パラメーター | 説明 |
|---|---|
| `pages` | アプリケーションに含まれるページを返す関数です。 |
| `isDebugMode` | 開発モードを有効にします。 |
| `systemLanguage` | フレームワークによって生成されるシステムメッセージの言語を指定します。 |

ここではまだ `pages` 関数を定義していません。次のステップでこの関数を作成します。

## 5. 最初のページを作成する

`bin/app.dart` ファイルに以下のコードを追加してください。

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) {
      return [
        Block.h1('Merhaba Dünya!'),
        Block.p('İlk Tutisella uygulamama hoş geldiniz.'),
      ];
    },
  ),
];
```

この例では、Tutisella! の 3 つの基本概念が登場します。

### Page

`Page` は Web ページを表します。ページのアドレス、コンテンツ、テーマ、SEO 情報、ライフサイクルなどのプロパティはこのクラスを通じて管理されます。

`path: '/'` という記述は、作成したページがアプリケーションのルートアドレスで表示されることを指定します。

### Builder

`builder` はページのコンテンツを構築する関数です。パラメーターとしてページに渡されたデータを受け取り、`List<Block>` を返します。

Tutisella! はページの作成または再評価が必要になったときにこの関数を実行します。

### Block

`Block` はユーザーインターフェースを構成する基本単位です。見出し、段落、ボタン、画像、レイアウト要素はすべて Block オブジェクトです。

たとえば、以下の Dart コードは:

```dart
Block.h1('Merhaba Dünya!')
```

HTML 側では基本的に次のような構造に対応します。

```html
<h1>Merhaba Dünya!</h1>
```

Tutisella! はさらに、コンポーネントを管理するために必要な ID やスタイル情報も自動的に生成します。

## 6. アプリケーションを実行する

プロジェクトのルートディレクトリで以下のコマンドを実行してください。

```bash
dart run bin/my_app.dart
```

初回実行時、Tutisella! は依存関係を確認し、クライアントコードを JavaScript にコンパイルして、HTTP サーバーを起動します。

処理が完了したら、ブラウザで [http://localhost:8884](http://localhost:8884) にアクセスしてください。

作成した見出しと段落が表示されているはずです。

開発モードが有効な間、Tutisella! は Dart ファイルの変更を監視します。クライアントコードが正常に再コンパイルされると、ブラウザのページがリロードされます。サーバー側の変更を反映するには、アプリケーションの再起動が必要になる場合があります。

## 7. インターフェースのレイアウトを整える

Web ページを作成する際には、コンポーネントの見た目と相互の配置方法を指定する必要があります。

Tutisella! では、レイアウト処理に `Row`、`Column`、`Grid` などのレイアウトを生成する Block メソッドを使用し、視覚的なプロパティには `Decoration` クラスを使用します。

`app.dart` ファイルを以下のように更新しましょう。

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) {
      return [
        Block.column(
          mainAlignment: .center,
          crossAlignment: .center,
          gap: .px(12),
          decoration: Decoration(
            minHeight: .vh(100),
            backgroundColor: Color(0x171717),
          ),
          contents: [
            Block.h1(
              'Merhaba Dünya!',
              decoration: Decoration(
                color: Colors.turquoise,
                fontSize: .px(36),
              ),
            ),
            Block.p(
              'İlk Tutisella uygulamam.',
              decoration: Decoration(
                color: Colors.white,
              ),
            ),
          ],
        ),
      ];
    },
  ),
];
```

この例では、`Block.column()` を使用してコンポーネントを縦方向に並べました。

- `mainAlignment` は主軸方向の配置を指定します。
- `crossAlignment` は交差軸方向の配置を指定します。
- `gap` はコンポーネント間の余白を指定します。
- `contents` は子コンポーネントを含みます。
- `decoration` はコンポーネントの視覚的なプロパティを定義します。

`.px(12)` は 12 ピクセルを、`.vh(100)` はブラウザのビューポートの高さ全体を表します。

Tutisella! のレイアウトシステムは CSS のプロパティを活用しています。レイアウトの挙動をより深く理解するには、[CSS Flexbox](https://developer.mozilla.org/en-US/docs/Web/CSS/CSS_flexible_box_layout/Basic_concepts_of_flexbox) および [CSS の長さの単位](https://developer.mozilla.org/en-US/docs/Web/CSS/length) について学んでおくと役立ちます。

## 8. ユーザー操作と状態管理

次に、ユーザーがボタンを押すたびに値が増えるシンプルなカウンターを作成しましょう。

`app.dart` ファイルの内容を以下のコードに置き換えてください。

```dart
import 'package:tutisella/tutisella.dart';

int counter = 0;

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) {
      return [
        .column(
          mainAlignment: .center,
          crossAlignment: .center,
          gap: .px(12),
          decoration: Decoration(
            minHeight: .vh(100),
          ),
          contents: [
            .h1('Sayaç'),
            .p('Mevcut değer: $counter'),
            .button(
              text: 'Artır',
              onClick: (details) {
                counter++;
                setState();
              },
            ),
          ],
        ),
      ];
    },
  ),
];
```

ボタンをクリックするたびに、以下の処理が実行されます。

1. ブラウザがクリックイベントを生成します。
2. `onClick` 関数が実行されます。
3. `counter` 変数の値が 1 増えます。
4. `setState()` によってインターフェースが再評価されます。
5. Tutisella! が必要な変更をブラウザ上の HTML 要素に適用します。

これらの処理中、ページ全体を再読み込みしたり、サーバーへ新しい HTTP リクエストを送信したりする必要はありません。

カウンターの値はブラウザのメモリ上に保持されるため、ページを完全にリロードすると初期値に戻ります。

### なぜ Block を書くのをやめたのか？

最後の例では、`Block.column()` の代わりに `.column()`、`Block.h1()` の代わりに `.h1()` を使用していることに気づいたかもしれません。

この記法は Dart の [Dot Shorthands](https://dart.dev/language/dot-shorthands) 機能によって可能になっています。Dart はコンテキストから期待されるデータ型を推論できる場合、クラス名を繰り返し記述する必要がありません。

したがって、以下の 2 つの記述は同じ結果になります。

```dart
Block title = Block.h1('Merhaba!');
```

```dart
Block title = .h1('Merhaba!');
```

## 9. Tutisella! は裏側でどのように動作しているのか？

ここまで、Dart コードだけを書いて HTTP サーバーとインタラクティブな Web インターフェースの両方を作成してきました。

これを実現するために、Tutisella! はアプリケーションを 2 つの異なる実行環境で評価します。

### サーバー側

ブラウザがページをリクエストすると、サーバーは該当する `Page` オブジェクトを見つけます。ページの `builder` 関数を実行して Block ツリーを構築し、そのツリーを HTML と CSS の出力に変換します。

このアプローチは [サーバーサイドレンダリング (SSR)](https://web.dev/articles/rendering-on-the-web) と呼ばれます。

### クライアント側

Tutisella! はブラウザで動作させる必要がある Dart コードを JavaScript にコンパイルします。ブラウザはこのコードを実行して、ユーザー操作、状態の変更、ページ遷移を管理します。

インターフェースの変更が発生すると、Tutisella! は現在の DOM 構造と新しく生成された構造を比較し、必要な更新のみを行います。

このアーキテクチャのため、`app.dart` 内で使用するライブラリはサーバー環境とブラウザ環境の両方に対応している必要があります。データベース接続、秘密鍵、サーバー固有の処理はサーバー側に保持する必要があります。
