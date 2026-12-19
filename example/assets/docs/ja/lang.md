# 多言語対応（Lang）

アプリケーションを複数言語で提供したい場合、テキストをページ内に1つずつコピーしているとメンテナンスが困難になります。さらに、言語ごとに個別のページパスを設定し、ブラウザの言語に応じたリダイレクトを行い、サイトマップ（`sitemap.xml`）を更新する必要もあります。

Tutisella! は、これらすべてのプロセスを `assets/lang/` 配下の JSON 辞書、自動言語プレフィックス付きルート、および `Lang` クラスによって 1 つのシステムに統合します。

## 1. 言語ファイルの準備

プロジェクトルートの `assets/lang/` フォルダ内に、サポートする各言語コード用の JSON ファイルを作成します。

たとえば `assets/lang/tr.json`:

```json
{
  "nav_home": "Ana Sayfa",
  "nav_docs": "Dökümanlar",
  "welcome_user": "Hoş geldin, {name}!"
}
```

そして `assets/lang/en.json`:

```json
{
  "nav_home": "Home",
  "nav_docs": "Documentation",
  "welcome_user": "Welcome, {name}!"
}
```

ファイル名は小文字の言語コード（`tr.json`、`en.json`、`de.json`）と一致させる必要があります。

## 2. `init()` 内での言語の有効化

言語を有効にするには、`Tutisella().init` に `languages` と `defaultLanguage` パラメータを渡します。

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

void main() {
  Tutisella().init(
    pages,
    systemLanguage: .trTR,
    defaultLanguage: 'tr',
    languages: ['tr', 'en', 'de'],
  );
}
```

| パラメータ | 型 | 説明 |
|---|---|---|
| `languages` | `List<String>` | サポートする言語コードのリスト。空の場合は多言語対応が無効になります。 |
| `defaultLanguage` | `String?` | デフォルトのフォールバック言語コード。指定しない場合はリストの先頭要素が選択されます。 |
| `systemLanguage` | `PrintLang` | Tutisella! のサーバーおよびコンパイラのコンソールログ言語を指定します。 |

### `systemLanguage`（`PrintLang`）の選択肢

開発者向けコンソール出力には、次の言語が組み込みでサポートされています: `.trTR`、`.enEN`、`.deDE`、`.frFR`、`.zhCN`、`.ptPT`、`.arSA`、`.hiIN`、`.azAZ`、`.koKR`、`.jaJP`。

## 3. テキストの読み込みと言語の切り替え（`Lang`）

ページやスキーマ内でテキストを読み込む際は、固定文字列の代わりに `Lang.get` を使用します。

```dart
.h1(Lang.get('nav_home'))
.p(Lang.get('welcome_user', {'name': 'Ada'}))
```

アクティブな言語ファイルに指定されたキーが見つからない場合、Tutisella! はまず `defaultLanguage` の辞書を確認し、そこにもなければキー自体を返します。そのため、翻訳漏れによって画面が空になることはありません。

### 利用可能な `Lang` メンバー

| メンバー | 型 | 説明 |
|---|---|---|
| `Lang.current` | `String` | 現在のアクティブな言語コード（`"tr"`、`"en"` など）。 |
| `Lang.defaultCode` | `String` | フォールバックとして定義されたデフォルト言語コード。 |
| `Lang.supported` | `List<String>` | 定義されたサポート対象の言語コードリスト。 |
| `Lang.get(key, [params])` | `String` | 辞書から翻訳を読み込み、`{param}` プレースホルダを埋めます。 |
| `Lang.set(code)` | `Future<bool>` | ブラウザ上でアクティブ言語を切り替え、該当する言語のアドレスへ遷移します。 |

ブラウザ内でボタンやセレクタを使って言語を切り替えるには、`Lang.set` を呼び出すだけです。

```dart
.button(
  text: 'English',
  onClick: (details) async {
    await Lang.set('en');
  },
)
```

`Lang.set` は現在のページパスを維持したまま、先頭の言語プレフィックスのみを更新します（たとえば `/tr/docs` から `/en/docs` へ切り替わります）。

## 4. アドレスルーティング、`handle`、および SEO

`languages` リストが定義されると、Tutisella! は次の処理を自動的に行います。

- **自動リダイレクト:** ユーザーが言語プレフィックスなしで `/` または `/docs` にアクセスすると、ブラウザの `Accept-Language` ヘッダーが参照され、最初に一致した言語（一致がなければ `defaultLanguage`）が選ばれて `/tr` または `/en/docs` へリダイレクトされます。
- **`handle` との互換性:** サーバー側で `handle` が呼び出される前に、先頭の言語プレフィックスはアドレスから取り除かれます。つまり `/tr/docs/theme` へのリクエストでは、`handle` 内の `request.url.pathSegments` の値はそのまま `['docs', 'theme']` として渡されるため、言語ごとに個別の `if/switch` を書く必要はありません。
- **SEO と `sitemap.xml`:** HTML ドキュメントの `lang` 属性がアクティブな言語に設定され、`sitemap.xml` の出力が各ページについてすべての言語分で自動生成されます。

## 5. サーバーとクライアント

`Lang.get`、`Lang.current`、`Lang.defaultCode`、および `Lang.supported` はサーバーとブラウザの双方で同じように動作します。アクティブな言語辞書はサーバー側からページへ安全に渡されます。

一方、`Lang.set` はブラウザ上でのみ動作します。サーバー側で呼び出された場合は警告ログを出力し、`false` を返します。

## 6. よくある間違い

**`assets/lang/en.json` を作成したのに翻訳が表示されない。**
`Tutisella().init` 内の `languages: ['tr', 'en']` リストに `'en'` コードを追加していること、および JSON ファイルが有効な JSON オブジェクト（`{...}`）であることを確認してください。

**`Lang.get('merhaba')` が画面にそのまま `'merhaba'` と表示される。**
キーがアクティブな言語ファイルとデフォルト言語ファイルのどちらにも見つからなかったことを意味します。JSON ファイル内のキーの綴りを確認してください。

**`handle` 内で `/tr/docs` を捕捉しようとしたが動作しない。**
Tutisella! は `handle` の前に言語プレフィックスを自動で取り除きます。ルーティングは言語コードを含めない `/docs` に対してチェックしてください。

**パラメータ付きテキストの `{name}` が置換されない。**
`Lang.get('welcome_user', {'name': 'Ada'})` で指定したキー名が、JSON ファイル内の波括弧内の名前と完全に一致していることを確認してください。

## まとめ

| 目的 | 使用方法 |
|---|---|
| 辞書ファイルを配置する | `assets/lang/<code>.json` |
| 多言語対応を有効にする | `Tutisella().init(..., languages:, defaultLanguage:)` |
| コンソールログの言語を選択する | `systemLanguage: .trTR` |
| 翻訳テキストを読み込む | `Lang.get('anahtar', {'param': deger})` |
| アクティブな言語を切り替える | `await Lang.set('en')` |
| アクティブ言語とサポート言語を取得する | `Lang.current`、`Lang.supported` |
