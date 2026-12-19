# 部署上线

开发期间你会希望快速测试页面；而部署上线时，速度、安全性、压缩、高并发防护以及可移植性则更为关键。

Tutisella! 通过 `Tutisella().init()` 的参数将开发模式与生产模式区分开来，并自动准备编译、静态导出、压缩、请求队列和 Docker 文件。

## 1. 开发模式与生产模式（isDebugMode）

`isDebugMode` 默认值为 `false`。两种模式的主要区别如下：

| 特性 | `isDebugMode: true` | `isDebugMode: false` |
|---|---|---|
| 监听地址 | `127.0.0.1:8884` | `0.0.0.0:8884` |
| 客户端编译 | 监听更改、实时刷新 | 生成完全优化的 JS（`build/main.js`） |
| `robots.txt` | 禁止所有抓取（`Disallow: /`） | 根据 `Seo` 规则生成 |
| `/sitemap.xml` | 返回 `404` | 若设置了 `siteUrl` 则提供访问 |
| `Session` Cookie | 在 HTTP 上工作 | 受 `Secure` 和 `__Host-` 保护 |
| Docker 生成 | 不生成 | 若 `generateDocker: true` 则生成 |
| 静态导出 | 不执行 | 生成 `exportStatic: true` 的页面 |

> 如果环境变量中定义了 `TUTISELLA_CONTAINER=1`，即使代码中写着 `isDebugMode: true`，Tutisella! 也会自动切换到生产模式。

## 2. 生产启动示例

```dart
import 'package:tutisella/tutisella.dart';
import 'app.dart';

void main(List<String> arguments) {
  Tutisella().init(
    pages,
    isDebugMode: false,
    seo: const Seo(
      siteUrl: 'https://ornek.com',
      siteName: '我的应用',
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

服务器在两种模式下均通过 `8884` 端口提供服务，并提供一个独立于请求队列的健康检查接口：`GET /_tutisella/health`（响应：`200 OK`）。

## 3. 编译与 sharedFiles

在生产模式下启动 `Tutisella().init()` 时，`app.dart` 中的代码会被编译为 JavaScript 并写入 `build/main.js` 文件。

编译前 Tutisella! 会执行依赖检查。如果你将仅限服务器使用的包（如 `dart:io`、`shelf`、数据库驱动等）引入到客户端页面中，编译会出于安全原因而中止。

如果你有需要服务器与客户端共同使用的辅助文件，必须通过 `sharedFiles` 声明。

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'app/shared/models.dart',
  ],
);
```

路径相对于入口文件所在目录解析。如果入口文件为 `bin/my_app.dart`，则应使用 `app/shared/models.dart` 指向 `bin/app/shared/models.dart`。

## 4. 静态导出（build/static）

针对无服务器托管环境（CDN 或静态文件服务器），你可以将页面预先生成为 HTML。只需在对应页面上设置 `exportStatic: true` 即可。

```dart
Page(
  path: '/about',
  exportStatic: true,
  seo: const Seo(
    title: '关于我们',
    includeInSitemap: true,
  ),
  builder: (_) => [
    .h1('关于我们'),
  ],
)
```

在生产模式（`isDebugMode: false`）下启动服务器时，会自动创建 `build/static/` 目录，并在其中放置以下内容：

- 每个所选页面的 `index.html`（例如 `/about/index.html`）
- `main.js`、`manifest.json`、`robots.txt`、`sitemap.xml`
- `assets/` 与 `/_tutisella/assets/` 目录

### 限制说明

- 诸如 `/docs/:id` 的动态路由无法静态导出。
- 以 `/assets` 或 `/_tutisella` 开头的页面路径无法静态导出。
- 在静态页面中，基于服务器的 `handle`、`Session`、`Client.send()` 和 `FileUpload` 无法工作；但浏览器端交互（`setState`、`State`、动画、`Navigator`）仍可正常使用。

你可以将生成的 `build/static` 目录直接上传到任意静态托管服务。

## 5. 使用 Docker 部署

当 `isDebugMode: false` 且 `generateDocker: true`（默认）时，Tutisella! 会在项目根目录自动生成以下三个文件：

- `.dockerignore`
- `Dockerfile`
- `docker-compose.yml`

> 如果这些文件已经存在，Tutisella! 不会覆盖它们，你自己的修改会被保留。

自动生成的 `Dockerfile`：
- 默认使用与系统 Dart SDK 版本匹配的 `dart:<sdk>-sdk` 镜像（如有需要可通过 `dockerImage` 更改）。
- 设置 `TUTISELLA_CONTAINER=1` 环境变量。
- 以非 root 用户 `tutisella` 运行应用并暴露 `8884` 端口。

自动生成的 `docker-compose.yml`：
- 将 `8884` 端口定义为可对外暴露的形式（`expose`）。
- 如果使用了 `FileUpload`，会将上传目录挂载到持久化 `uploads` 卷（`volume`）。
- 通过 `/_tutisella/health` 接口执行自动健康检查。

```bash
docker compose up -d --build
```

如果你有自己的反向代理服务器（如 Nginx、Caddy 等），可以将其转发到 `8884` 端口，或者在 `docker-compose.yml` 中添加 `ports: ["8884:8884"]` 直接对外开放。

### 自定义镜像与上传目录规则

```dart
Tutisella().init(
  pages,
  generateDocker: true,
  dockerImage: 'dart:3.14.2-sdk',
);
```

要启用自动 Docker 生成，入口文件必须位于项目目录内部。此外，`FileUpload.directory` 路径不能位于 `bin`、`lib`、`assets`、`build` 等系统目录中。

## 6. 压缩（Gzip）

Tutisella! 会自动压缩响应内容，以减少网络流量并加快页面加载速度。

| 参数 | 默认值 | 说明 |
|---|---|---|
| `gzipEnabled` | `true` | 开启或关闭压缩。 |
| `gzipLevel` | `6` | 压缩级别。 |
| `gzipMinSize` | `1024` | 小于此字节大小的响应不会被压缩。 |

出于安全与兼容性考虑，包含 `cookie`、`set-cookie`、`authorization` 或 `range` 请求/响应头的响应以及 `HEAD` 请求不会被压缩。

## 7. 请求队列

为防止突发流量高峰导致服务器崩溃，传入请求会经过队列层处理。

| 参数 | 默认值 | 说明 |
|---|---|---|
| `maxConcurrentRequests` | `100` | 同时处理的最大请求数。 |
| `maxQueuedRequests` | `1000` | 可在队列中等待的最大请求数。 |
| `requestQueueTimeout` | `5 秒` | 单个请求在队列中等待的最长时间。 |

如果队列已满或等待超时，客户端将收到 `503` 状态码和 `Retry-After: 1` 响应头。如果这三个参数中的任意一个配置无效（例如 `maxConcurrentRequests < 1`），服务器将无法启动。

## 8. 上线前检查清单

- 将 `isDebugMode` 设置为 `false`（或使用 `TUTISELLA_CONTAINER=1`）。
- 在全局 `Seo` 中配置有效的 `siteUrl`。
- 如果使用了 `FileUpload`，请检查 `origin` 与访问控制设置（`onAuthorize`、`onApprove`、`onAccess`）。
- 将应用部署在提供 HTTPS 的反向代理之后（尤其是针对 `Session` 和 `__Host-` Cookie）。

## 9. 常见问题

**我启动了服务器，但无法从外部访问。**
可能是 `isDebugMode: true` 仍处于开启状态。开发模式下服务器仅监听 `127.0.0.1`。用于生产环境时请设置 `isDebugMode: false`。

**我修改了 Docker 文件，重启后会被重置吗？**
不会。`DeploymentFiles` 仅在文件不存在时创建文件，不会修改已存在的 `.dockerignore`、`Dockerfile` 或 `docker-compose.yml`。

**没有生成 `build/static` 目录。**
请确认已设置 `isDebugMode: false`，并且至少在一个页面中配置了 `exportStatic: true`。

**编译 `app.dart` 时出现依赖错误。**
服务器端的文件或包泄露到了客户端。请将仅限服务器的代码放在单独文件中，并将共享数据模型添加到 `sharedFiles` 列表。

## 总结

| 需求 | 使用方式 |
|---|---|
| 切换到生产模式 | `isDebugMode: false` |
| 将共享文件纳入编译 | `sharedFiles: [...]` |
| 生成静态 HTML 输出 | 在页面中设置 `exportStatic: true` |
| 生成 Docker 文件 | `generateDocker: true`、`dockerImage` |
| 响应压缩 | `gzipEnabled`、`gzipLevel`、`gzipMinSize` |
| 流量与负载防护 | `maxConcurrentRequests`、`maxQueuedRequests`、`requestQueueTimeout` |