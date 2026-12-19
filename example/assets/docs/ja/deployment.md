# デプロイ

開発中はページをすばやくテストしたいものですが、公開時には速度、セキュリティ、圧縮、高負荷対策、可搬性が重要になります。

Tutisella! は `Tutisella().init()` のパラメータによって開発モードと本番モードを分離し、ビルド、静的エクスポート、圧縮、リクエストキュー、Docker ファイルを自動で用意します。

## 1. 開発モードと本番モード（isDebugMode）

`isDebugMode` のデフォルト値は `false` です。両モードの主な違いは次のとおりです。

| 項目 | `isDebugMode: true` | `isDebugMode: false` |
|---|---|---|
| リッスンアドレス | `127.0.0.1:8884` | `0.0.0.0:8884` |
| クライアントビルド | 変更を監視し、ライブリロード | 完全に最適化された JS（`build/main.js`）を生成 |
| `robots.txt` | すべてのクロールを拒否（`Disallow: /`） | `Seo` ルールに従って生成 |
| `/sitemap.xml` | `404` を返す | `siteUrl` があれば配信 |
| `Session` Cookie | HTTP 上で動作 | `Secure` と `__Host-` で保護 |
| Docker 生成 | 行わない | `generateDocker: true` の場合に生成 |
| 静的エクスポート | 行わない | `exportStatic: true` のページを生成 |

> 環境変数 `TUTISELLA_CONTAINER=1` が定義されている場合、コード内で `isDebugMode: true` と書かれていても Tutisella! は自動的に本番モードへ切り替わります。

## 2. 本番起動の例

```dart
import 'package:tutisella/tutisella.dart';
import 'app.dart';

void main(List<String> arguments) {
  Tutisella().init(
    pages,
    isDebugMode: false,
    seo: const Seo(
      siteUrl: 'https://ornek.com',
      siteName: 'Uygulamam',
      language: 'tr',
    ),
    maxConcurrentRequests: 100,
    maxQueuedRequests: 1000,
    requestQueueTimeout: Duration(seconds: 5),
    gzipEnabled: true,
    gzipLevel: 6,
    gzipMinSize: 1024,
    generateDocker: true,
  );
}
```

サーバーはどちらのモードでも `8884` ポートで配信し、キューから独立したヘルスチェックエンドポイント `GET /_tutisella/health`（レスポンス: `200 OK`）を提供します。

## 3. ビルドと sharedFiles

本番モードで `Tutisella().init()` が開始されると、`app.dart` 内のコードは JavaScript にコンパイルされ、`build/main.js` ファイルに書き出されます。

コンパイル前に Tutisella! は依存関係チェックを行います。サーバー専用パッケージ（`dart:io`、`shelf`、データベースドライバなど）をクライアント側のページに接続すると、セキュリティ上の理由からビルドが停止されます。

サーバーとクライアントの双方で共有する必要があるヘルパーファイルがある場合は、`sharedFiles` で指定する必要があります。

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'app/shared/models.dart',
  ],
);
```

パスはエントリーファイルが存在するディレクトリを基準に解決されます。エントリーファイルが `bin/my_app.dart` の場合、`bin/app/shared/models.dart` に対して `app/shared/models.dart` と記述します。

## 4. 静的エクスポート（build/static）

サーバーレスホスティング環境（CDN や静的ファイルサーバー）向けに、ページを事前に HTML として生成できます。対象ページで `exportStatic: true` を指定するだけです。

```dart
Page(
  path: '/about',
  exportStatic: true,
  seo: const Seo(
    title: 'Hakkımızda',
    includeInSitemap: true,
  ),
  builder: (_) => [
    .h1('Hakkımızda'),
  ],
)
```

本番モード（`isDebugMode: false`）でサーバーが起動すると、`build/static/` フォルダが自動的に作成され、その中に次のファイルが配置されます。

- 選択された各ページの `index.html`（例: `/about/index.html`）
- `main.js`、`manifest.json`、`robots.txt`、`sitemap.xml`
- `assets/` および `/_tutisella/assets/` フォルダ

### 制限事項

- `/docs/:id` のような動的ルートは静的エクスポートできません。
- `/assets` または `/_tutisella` で始まるページパスは静的エクスポートできません。
- 静的ページではサーバー側の `handle`、`Session`、`Client.send()`、`FileUpload` は動作しません。ただし、ブラウザ内のインタラクション（`setState`、`State`、アニメーション、`Navigator`）は引き続き動作します。

生成された `build/static` フォルダは、そのまま任意の静的ホスティングサービスへアップロードできます。

## 5. Docker でのデプロイ

`isDebugMode: false` かつ `generateDocker: true`（デフォルト）のとき、Tutisella! はプロジェクトルートに次の 3 つのファイルを自動生成します。

- `.dockerignore`
- `Dockerfile`
- `docker-compose.yml`

> これらのファイルがすでに存在する場合、Tutisella! は上書きしません。独自の編集内容は保持されます。

自動生成される `Dockerfile`:
- デフォルトではシステム上の Dart SDK バージョンに合った `dart:<sdk>-sdk` イメージを使用します（必要に応じて `dockerImage` で変更できます）。
- `TUTISELLA_CONTAINER=1` 環境変数を設定します。
- root 以外の `tutisella` ユーザーでアプリケーションを実行し、`8884` ポートを公開します。

自動生成される `docker-compose.yml`:
- `8884` ポートを外部公開できる状態（`expose`）で定義します。
- `FileUpload` を使用している場合、アップロードフォルダを永続ボリューム `uploads`（`volume`）にマウントします。
- `/_tutisella/health` エンドポイントを通じて自動ヘルスチェックを行います。

```bash
docker compose up -d --build
```

独自のリバースプロキシサーバー（Nginx、Caddy など）がある場合は `8884` ポートへ転送するか、`docker-compose.yml` に `ports: ["8884:8884"]` 行を追加して直接公開できます。

### カスタムイメージとアップロードディレクトリのルール

```dart
Tutisella().init(
  pages,
  generateDocker: true,
  dockerImage: 'dart:3.14.2-sdk',
);
```

Docker ファイルの自動生成を行うには、エントリーファイルがプロジェクトフォルダ内にある必要があります。また、`FileUpload.directory` のパスは `bin`、`lib`、`assets`、`build` などのシステムフォルダ内に配置してはいけません。

## 6. 圧縮（Gzip）

Tutisella! はネットワークトラフィックを削減し、ページの読み込みを高速化するためにレスポンスを自動圧縮します。

| パラメータ | デフォルト | 説明 |
|---|---|---|
| `gzipEnabled` | `true` | 圧縮の有効・無効を切り替えます。 |
| `gzipLevel` | `6` | 圧縮レベル。 |
| `gzipMinSize` | `1024` | このバイトサイズ未満のレスポンスは圧縮されません。 |

セキュリティと互換性のため、`cookie`、`set-cookie`、`authorization`、`range` ヘッダーを含むレスポンスおよび `HEAD` リクエストは圧縮されません。

## 7. リクエストキュー

急激なトラフィック増加時にサーバーがダウンするのを防ぐため、受信リクエストはキューレイヤーを通過します。

| パラメータ | デフォルト | 説明 |
|---|---|---|
| `maxConcurrentRequests` | `100` | 同時に処理できる最大リクエスト数。 |
| `maxQueuedRequests` | `1000` | キュー内で待機できる最大リクエスト数。 |
| `requestQueueTimeout` | `5秒` | 1 つのリクエストがキューで待機できる最大時間。 |

キューが満杯になるか待機時間を超過すると、クライアントにステータスコード `503` と `Retry-After: 1` ヘッダーが返されます。これら 3 つの値のいずれかに無効な値（`maxConcurrentRequests < 1` など）が指定された場合、サーバーは起動しません。

## 8. 公開前チェックリスト

- `isDebugMode` を `false` に設定する（または `TUTISELLA_CONTAINER=1` を使用する）。
- グローバル `Seo` 内に有効な `siteUrl` を定義する。
- `FileUpload` を使用している場合は、`origin` とアクセス制御（`onAuthorize`、`onApprove`、`onAccess`）を確認する。
- アプリケーションを HTTPS を提供するリバースプロキシの背後に配置する（特に `Session` と `__Host-` Cookie のため）。

## 9. よくあるエラー

**サーバーを起動したのに外部からアクセスできません。**
`isDebugMode: true` が有効のままになっている可能性があります。開発モードではサーバーは `127.0.0.1` のみでリッスンします。本番環境では `isDebugMode: false` に設定してください。

**Docker ファイルを編集しましたが、再起動するとリセットされますか？**
いいえ。`DeploymentFiles` はファイルが存在しない場合にのみ生成します。既存の `.dockerignore`、`Dockerfile`、`docker-compose.yml` には触れません。

**`build/static` フォルダが作成されません。**
`isDebugMode: false` になっていること、および少なくとも 1 つのページに `exportStatic: true` が設定されていることを確認してください。

**`app.dart` のコンパイル時に依存関係エラーが発生します。**
クライアント側にサーバー専用のファイルまたはパッケージが混入しています。サーバー専用コードは別ファイルに分け、共通のデータモデルは `sharedFiles` リストに追加してください。

## まとめ

| 目的 | 使用する設定 |
|---|---|
| 本番モードに切り替える | `isDebugMode: false` |
| 共通ファイルをビルドに含める | `sharedFiles: [...]` |
| 静的 HTML 出力を生成する | ページで `exportStatic: true` |
| Docker ファイルを生成する | `generateDocker: true`、`dockerImage` |
| レスポンス圧縮 | `gzipEnabled`、`gzipLevel`、`gzipMinSize` |
| トラフィックと負荷保護 | `maxConcurrentRequests`、`maxQueuedRequests`、`requestQueueTimeout` |
