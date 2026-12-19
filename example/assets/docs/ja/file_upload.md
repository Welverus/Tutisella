# ファイルアップロード

ユーザーのデバイスから画像やドキュメントなどのファイルを受け取りサーバーに保存するには、セキュリティ面での注意が必要です。ファイルサイズ、拡張子、誰がアップロードでき、誰がダウンロードできるかを必ず制御する必要があります。

Tutisella! はファイルアップロードの処理を2つの部分に分けています。

| 部分 | 動作場所 | 役割 |
|---|---|---|
| `FileUpload` | サーバー | ルールを適用し、権限を検証してファイルをディスクに保存します。 |
| `pickFile()` | クライアント (ブラウザ) | ユーザーにファイルを選択させ、サーバーにアップロードしてファイルURLを返します。 |

> ファイルをサーバーに送信せずブラウザのメモリ内だけで読み取りたい場合は、[ピッカー](/docs/pickers) セクションの `showFilePicker`、`showFilesPicker`、`showImagePicker` 関数を使用してください。

## 1. サーバーでの FileUpload 設定

ファイルアップロードを有効にするには、`Tutisella().init()` に `FileUpload` オブジェクトを渡す必要があります。

```dart
import 'package:tutisella/tutisella.dart';

void main(List<String> arguments) {
  final uploads = FileUpload(
    directory: '.uploads',
    allowedExtensions: ['png', 'jpg', 'jpeg', 'webp'],
    maxFileSize: 5 * 1024 * 1024,
    onAuthorize: (request) {
      return true;
    },
    onApprove: (request, file) {
      return UploadApproval(
        access: .public,
        data: {'uploadedBy': 'guest'},
      );
    },
  );

  Tutisella().init(
    pages,
    fileUpload: uploads,
  );
}
```

サーバーが起動すると `uploads` が自動的に準備され、アップロード用に `POST /_tutisella/upload`、ダウンロード用に `GET /_tutisella/files/<id>` が公開されます。

> `FileUpload` はサーバーコード (`main`) のみに配置する必要があります。ページやイベントを記述するクライアントコードには含めないでください。

### FileUpload パラメータ

| パラメータ | デフォルト | 説明 |
|---|---|---|
| `onAuthorize` | 必須 | リクエストが届いた直後にアップロードを許可するかどうかを決定します。 |
| `onApprove` | 必須 | ファイルが一時的に読み取られた後、永続的な保存を承認または拒否します。 |
| `onAccess` | `null` | 条件付き (`conditional`) ファイルに対するダウンロード許可のチェック。 |
| `directory` | `'.uploads'` | ファイルが保存されるフォルダ。 |
| `origin` | `null` | 想定されるオリジンアドレス (`https://ornek.com`)。空の場合はリクエストのオリジンが使用されます。 |
| `maxFileSize` | 20 MB | 単一ファイルの最大バイトサイズ。 |
| `maxTotalSize` | 1 GB | アップロードされた全ファイルの合計バイト上限。 |
| `maxFiles` | `10000` | 保存可能な最大ファイル数。 |
| `maxConcurrentUploads` | `4` | 同時に処理できる最大アップロード数。 |
| `uploadTimeout` | 120秒 | アップロードリクエストのタイムアウト時間。 |
| `allowedExtensions` | `[]` | 許可される拡張子。空の場合はブロックされていないすべての拡張子が受け入れられます。 |
| `blockedExtensions` | `FileRules.defaultBlocked` | 禁止される拡張子のリスト。 |

`directory` のパスは `assets` または公開ファイルフォルダの内部や上位に配置できません。競合がある場合、サーバーは起動しません。

## 2. 3段階のセキュリティフロー

すべてのアップロードとアクセスは3つのチェックを通過します。

### 1) onAuthorize

ブラウザがアップロードリクエストを送信した直後、ファイル本体が読み取られる前に実行されます。セッション、Cookie、またはヘッダーの検証をここで行えます。`false` を返すとリクエストは `403` で即座に拒否されます。

```dart
onAuthorize: (request) {
  final token = request.headers['authorization'];
  return token != null && token.isNotEmpty;
},
```

### 2) onApprove

ファイルが一時領域に受け取られた後に実行されます。`UploadCandidate` オブジェクトが渡されます。

| メンバー | 型 | 説明 |
|---|---|---|
| `name` | `String` | ファイル名。 |
| `size` | `int` | バイト単位のファイルサイズ。 |
| `mimeType` | `String` | ファイル内容から検出された種類。 |
| `extension` | `String` | 小文字の拡張子。 |
| `read()` | `Stream<List<int>>` | ファイルの内容をストリームとして読み取ります。 |

承認する場合は `UploadApproval`、拒否する場合は `null` を返します。

```dart
onApprove: (request, file) {
  if (!file.mimeType.startsWith('image/')) {
    return null;
  }
  return UploadApproval(
    access: .conditional,
    data: {'originalName': file.name},
  );
},
```

`UploadApproval` 内の `data` マップは、ファイルの横にメタデータとして保存されます。

### 3) onAccess

ファイルがダウンロードまたは表示される際にアクセス制御を行います。

`UploadApproval` は2つのアクセスモードを提供します。

| アクセス | 動作 |
|---|---|
| `FileAccess.public` | ファイルのURLを知っている人なら誰でもファイルにアクセスできます。 |
| `FileAccess.conditional` | デフォルトモードです。ダウンロード時に `onAccess` が呼び出されます。 |

> `UploadApproval` はデフォルトで `FileAccess.conditional` を使用します。ファイルをそのまま公開したい場合は `access: .public` を指定し、そうでなければ必ず `onAccess` を定義してください。`onAccess` が定義されていない場合、条件付きファイルへのアクセスは拒否されます。

```dart
onAccess: (request, file) {
  return file.data['owner'] == 'ali';
},
```

## 3. ファイルルール (FileRules)

`FileRules` はファイル名と拡張子に対する組み込みの保護を提供します。

- `FileRules.defaultBlocked` リストは実行可能ファイルやパッケージファイル (`exe`、`apk`、`msi`、`bat`、`sh`、`ps1`、`jar`、`dll` など) をデフォルトでブロックします。
- ファイル名は空にできず、200文字を超えず、ドットで終わらず、`/` または `\` を含むことができません。
- Tutisella! はファイル内容の先頭バイトをチェックすることで、偽装された実行可能ファイルも拒否します。
- 画像 (`png`、`jpeg`、`gif`、`webp`) では、ファイルのバイトデータから実際のコンテンツタイプを自動的に判定します。

## 4. クライアントでの pickFile() の使用

ユーザーがブラウザからファイルを選択してサーバーに送信するには、`pickFile()` を呼び出します。

```dart
String? uploadedUrl;

Page(
  path: '/',
  builder: (data) => [
    .column(
      gap: .px(12),
      contents: [
        .button(
          text: 'Görsel Yükle',
          onClick: (details) async {
            final url = await pickFile(
              allowedExtensions: ['png', 'jpg', 'webp'],
              maxFileSize: 5 * 1024 * 1024,
            );
            if (url == null) {
              showErrorToast('Dosya yüklenemedi.');
              return;
            }
            uploadedUrl = url;
            setState();
          },
        ),
        if (uploadedUrl != null)
          .image(uploadedUrl!, width: 240),
      ],
    ),
  ],
)
```

アップロードが成功すると、`pickFile()` は `/_tutisella/files/<32文字のID>` 形式のURLを返します。ユーザーが選択をキャンセルした場合、ルールに違反した場合、またはサーバーが拒否した場合は `null` を返します。

### pickFile パラメータ

| パラメータ | デフォルト | 説明 |
|---|---|---|
| `allowedExtensions` | `[]` | ファイルピッカーで許可される拡張子。 |
| `blockedExtensions` | `FileRules.defaultBlocked` | 選択できない拡張子。 |
| `maxFileSize` | `null` | クライアント側の最大バイト上限。 |
| `timeout` | 150秒 | アップロードリクエストのタイムアウト時間。 |

クライアント側の `allowedExtensions` と `maxFileSize` のチェックはユーザーに素早いフィードバックを提供します。実際のセキュリティ境界は常にサーバー側の `FileUpload` 設定です。

## 5. サーバー上でアップロード済みファイルを管理する

`FileUpload` オブジェクトを通じて、サーバーに保存されたファイルを読み取り、作成、または削除できます。

```dart
final file = uploads.get(url);
if (file != null) {
  print('${file.name} - ${file.size} bayt');
}
```

### UploadedFile のプロパティ

| メンバー | 型 | 説明 |
|---|---|---|
| `id` | `String` | 32文字の一意のID。 |
| `url` | `String` | `/_tutisella/files/<id>` のアクセスURL。 |
| `name` | `String` | 元のファイル名。 |
| `extension` | `String` | 小文字の拡張子。 |
| `size` | `int` | バイト単位のサイズ。 |
| `mimeType` | `String` | 検証済みのコンテンツタイプ。 |
| `createdAt` | `DateTime` | アップロード日時。 |
| `access` | `FileAccess` | アクセス種別 (`public` または `conditional`)。 |
| `data` | `Map<String, dynamic>` | `onApprove` 内で保存されたメタデータ。 |

### 管理メソッド

多くのメソッドは単独の `id` と完全な `url` (`/_tutisella/files/<id>`) の両方を受け付けます。

| メソッド | 説明 |
|---|---|
| `get(idOrUrl)` | 保存された `UploadedFile` 情報を返します。 |
| `getAll()` | すべてのファイルのリストを返します。 |
| `exists(idOrUrl)` | ファイルが存在するか確認します。 |
| `getSize(idOrUrl)` | 単一ファイルのバイトサイズを返します。 |
| `getTotalSize()` | 使用されている合計容量をバイト単位で返します。 |
| `getCount()` | 保存されているファイル数を返します。 |
| `openRead(idOrUrl)` | ファイルの内容を `Stream<List<int>>` として開きます。 |
| `create(name:, bytes:, approval:)` | サーバー内部から直接新しいファイルを保存します。 |
| `remove(idOrUrl)` | ディスクとレコードからファイルを削除します。 |
| `removeWhere(condition)` | 条件に一致するファイルを削除し、削除された数を返します。 |
| `removeAll()` | アップロードされたすべてのファイルを削除します。 |

たとえば、30日以上前のファイルを削除するには次のようにします。

```dart
final sinir = DateTime.now().subtract(Duration(days: 30));
await uploads.removeWhere((file) => file.createdAt.isBefore(sinir));
```

## 6. よくある間違い

**ファイルはアップロードされたのに、画像やURLにアクセスすると `403` が返ってきます。**
`UploadApproval()` はデフォルトで `access: .conditional` を使用します。ファイルを公開したい場合は `access: .public` を指定し、制限する場合は `FileUpload` 内に `onAccess` を定義してください。

**`pickFile()` でファイルを選択したのに `null` が返りました。**
以下のいずれかが原因である可能性があります。
- ユーザーがファイル選択ダイアログをキャンセルした。
- 拡張子が `allowedExtensions` に含まれていないか、`blockedExtensions` に含まれている。
- サイズが `maxFileSize` の上限を超えている。
- サーバーで `fileUpload` が設定されていないか、`onAuthorize` / `onApprove` が拒否した。

**`allowedExtensions` と `blockedExtensions` を同時に指定したところ、ピッカーが開きませんでした。**
許可したすべての拡張子が同時にブロックリストにも含まれている場合、選択できる種類がなくなり、`pickFile()` は即座に `null` を返します。

**`.uploads` フォルダを `assets/` の中に置いたら、サーバーが起動しませんでした。**
セキュリティ上の理由から、アップロードディレクトリは公開されている `assets` フォルダと競合できません。`.uploads` のような別のフォルダ名を使用してください。

## まとめ

| 用途 | 使用する機能 |
|---|---|
| サーバーでアップロード機能を有効にする | `Tutisella().init(pages, fileUpload: FileUpload(...))` |
| 誰がアップロードできるかを決める | `onAuthorize` |
| ファイルを検査してアクセス種別を選ぶ | `onApprove` と `UploadApproval` |
| 条件付きダウンロード権限を与える | `onAccess` |
| ブラウザからファイルを選択してアップロードする | `pickFile()` |
| ブラウザ内だけでファイルを読み取る | `showFilePicker()`, `showImagePicker()` |
| 保存されたファイルを読み取るまたは削除する | `get`, `openRead`, `remove`, `removeWhere` |
