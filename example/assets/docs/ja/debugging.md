# デバッグ

ブラウザ上で動作するコードが何を生成しているかを確認し、エラーが発生した際にすぐ気付き、コードを変更するたびに手動でページを再読み込みせずに済むことは、開発速度に直接影響します。

Tutisella! は、ブラウザ上のエラーや `print()` の出力を直接サーバーターミナルに転送し、開発モードではファイルを監視してページを自動的に再読み込みします。

| ツール | 役割 |
|---|---|
| `isDebugMode: true` | ファイルを監視し、自動的に再コンパイルしてブラウザを再読み込みします。 |
| `onClientLOG` | ブラウザから送信された `print()` ログをサーバー側で捕捉します。 |
| `onClientError` | ブラウザで捕捉されなかったエラーをサーバー側で捕捉します。 |
| `systemLanguage` | フレームワークのログ言語（`trTR` または `enEN`）を指定します。 |

## 1. 開発モード（isDebugMode）

ローカルで開発を行う際は、`Tutisella().init()` に `isDebugMode: true` を渡すことができます。

```dart
import 'package:tutisella/tutisella.dart';
import 'app.dart';

void main(List<String> arguments) {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
  );
}
```

`isDebugMode: true` が有効な場合、次の機能が動作します。

- **ファイル監視:** Tutisella! は 500 ミリ秒ごとにプロジェクト内の `.dart` ファイルをチェックします。変更を検出すると、クライアントコードを再コンパイルします。
- **ライブリロード:** コンパイルが成功するとバージョン番号が増加します。開いているブラウザタブは `/_tutisella/version` を通じてこれを検出し、ページを自動的に再読み込みします。
- **エラー保護:** 通常のコンパイルエラーが発生した場合、ターミナルに赤いエラーが表示されますが、前回正常に動作していた `main.js` は保持されます。依存関係チェックに失敗した場合は、セキュリティ上の理由により JavaScript の配信が停止されます（`503`）。
- **検索エンジン保護:** ページに `noindex` が追加され、`robots.txt` ですべてのクロールがブロックされます。

> 公開時は `isDebugMode: false` に設定することを忘れないでください。また、環境変数 `TUTISELLA_CONTAINER=1` が設定されている場合、`isDebugMode` は自動的に `false` になります。

## 2. クライアントログと print()

ブラウザ側（イベント関数、`pageStarted` など）で記述したすべての `print(...)` 呼び出しとフレームワーク内の警告は、ブラウザから `navigator.sendBeacon('/_tutisella/log', ...)` によって自動的にサーバーへ送信されます。

```dart
.button(
  text: 'Test Et',
  onClick: (details) {
    print('Butona tıklandı.');
  },
)
```

この行が実行されると、ブラウザの開発者コンソールとサーバーターミナルの両方に `[CLIENT]` タグ付きで表示されます。

### ログのプレフィックス

クライアントから送信されたログは、プレフィックスに応じてターミナルで異なる色で表示されます。

| プレフィックス | サーバーターミナルでの表示 |
|---|---|
| `[ERROR] ` | 赤色のエラー（`[CLIENT]`） |
| `[WARNING] ` | 黄色の警告（`[CLIENT]`） |
| `[INFO] ` | 青／シアン色の情報（`[CLIENT]`） |
| `[SUCCESS] ` | 緑色の成功（`[CLIENT]`） |
| プレフィックスなしの通常テキスト | 青色のクライアントログ（`[CLIENT]`） |

### ログの制限

サーバーは、ログエンドポイントを過負荷から保護するために 3 つの制限を適用しています。

- 1 つのログは最大 `8192` バイトまでです。超えると `413` を返します。
- 1 秒あたり最大 `100` 件のログを受け付けます。制限を超えると `429` を返します。
- 同一オリジン（`same-origin`）からの `POST` リクエストのみを受け付けます。

### 静的ページでの動作

ページが `exportStatic: true` で静的に生成されている場合、背後に Tutisella! サーバーは存在しません。そのため、ブラウザは `sendBeacon` リクエストを送信せず、`[ERROR] ` で始まるエラーのみをブラウザ自身のエラーコンソール（`console.error`）に出力します。

## 3. onClientLOG と onClientError

ブラウザからのログやエラーをターミナルに出力するだけでなく、ファイルへの保存、通知の送信、データベースへの書き込みを行いたい場合があります。その場合は `onClientLOG` および `onClientError` コールバックを使用します。

```dart
import 'dart:io';
import 'package:tutisella/tutisella.dart';
import 'app.dart';

void main(List<String> arguments) {
  Tutisella().init(
    pages,
    isDebugMode: true,
    onClientLOG: (log) {
      File('client.log').writeAsStringSync(
        '${DateTime.now()} $log\n',
        mode: FileMode.append,
      );
    },
    onClientError: (error) {
      File('client_errors.log').writeAsStringSync(
        '${DateTime.now()} HATA: $error\n',
        mode: FileMode.append,
      );
    },
  );
}
```

### キャッチされなかったエラー

クライアント側は `runZonedGuarded` の中で動作します。つまり、ボタンのクリックや非同期処理の中でキャッチされなかったエラーがスローされた場合、アプリは黙って停止するのではなく、`[ERROR] ...` プレフィックス付きでサーバーに送信され、`onClientError` が発火します。

`onClientError` に渡されるテキストの先頭にある `[ERROR] ` 部分は自動的に取り除かれます。

## 4. フレームワーク出力言語（PrintLang）

Tutisella! のターミナル出力とエラーメッセージは、トルコ語または英語を選択できます。デフォルトの言語は `PrintLang.enEN` です。トルコ語出力にする場合は `systemLanguage: .trTR` を指定してください。

```dart
Tutisella().init(
  pages,
  systemLanguage: .trTR,
);
```

## 5. ステップごとのエラー調査

1. **ブラウザのページが真っ白、または古い表示のまま:** サーバーターミナルに赤いコンパイルエラーが出ていないか確認してください。コンパイルに失敗すると `DebugCompiler` は新しい出力を生成しません。
2. **ページの変更が反映されない:** `isDebugMode: true` が有効になっているか確認してください。また、編集したファイルが `app.dart` から実際に使用されているかも確認してください。
3. **バージョン不一致エラー:** ブラウザコンソールに `Sayfa ve JavaScript sürümleri uyuşmuyor` と表示された場合は、ページをハードリロード（`Ctrl + Shift + R`）してください。HTML とキャッシュ内の `main.js` が異なるビルドに属している可能性があります。
4. **ボタンを押しても何も起きない:** ターミナルに `[CLIENT]` の赤いエラー行が出ているか確認し、ブラウザ開発者ツールのネットワーク（`Network`）タブを確認してください。

## 6. よくある間違い

**`onClientLOG` は動作したが `onClientError` が発火しなかった。**
`print('Hata: ...')` と書いてもエラーとはみなされず、`onClientLOG` に送られます。`onClientError` は実際にスローされたエラー（または `[ERROR] ` プレフィックス付きのログ）が届いたときのみ発火します。

**`print` の出力はターミナルに見えるが、ブラウザには表示されない。**
`print` は 2 つの異なる場所で動作します。`builder` が最初にサーバーで実行されるときはサーバーターミナルにのみ表示されます。イベント関数内で実行される `print` は、ブラウザコンソールとサーバーターミナルの両方に表示されます。

**変更を加えたのに `DebugCompiler` が検出しなかった。**
`DebugCompiler` は `.dart` 拡張子のファイルのみを監視します（`build`、`assets`、`.` で始まるフォルダを除く）。HTML、JSON、またはアセット（`assets`）ファイルを変更した場合は、サーバーの再起動が必要になることがあります。

**`onClientLOG` と `onClientError` の中にサーバー専用以外のコードを書いてしまったが問題ないか。**
これら 2 つのコールバックは `Tutisella().init()` 内にあるため、サーバー上でのみ動作します。ファイルの書き込みやデータベース操作をここで行っても安全です。

## まとめ

| 目的 | 使用する機能 |
|---|---|
| 自動コンパイルとライブリロード | `isDebugMode: true` |
| フレームワークのメッセージをトルコ語にする | `systemLanguage: .trTR` |
| クライアントログを処理する | `onClientLOG: (log) { ... }` |
| クライアントエラーを捕捉する | `onClientError: (error) { ... }` |
| ブラウザからサーバーへログを送信する | クライアントイベントで `print(...)` |
