# Deployment

During development you want to test your pages quickly; when deploying to production, speed, security, compression, load protection, and portability take priority.

Tutisella! separates development and production modes via `Tutisella().init()` parameters, and automatically prepares builds, static exports, compression, request queuing, and Docker files.

## 1. Development and production mode (isDebugMode)

By default, `isDebugMode` is `false`. The main differences between the two modes are:

| Feature | `isDebugMode: true` | `isDebugMode: false` |
|---|---|---|
| Listening address | `127.0.0.1:8884` | `0.0.0.0:8884` |
| Client compilation | Watches changes, live reloads | Produces fully optimized JS (`build/main.js`) |
| `robots.txt` | Blocks all crawling (`Disallow: /`) | Generated according to `Seo` rules |
| `/sitemap.xml` | Returns `404` | Served if `siteUrl` is set |
| `Session` cookies | Works over HTTP | Protected with `Secure` and `__Host-` |
| Docker generation | Not performed | Performed if `generateDocker: true` |
| Static export | Not performed | Pages with `exportStatic: true` are generated |

> If `TUTISELLA_CONTAINER=1` is defined as an environment variable, Tutisella! automatically switches to production mode even if `isDebugMode: true` is written in code.

## 2. Production initialization example

```dart
import 'package:tutisella/tutisella.dart';
import 'app.dart';

void main(List<String> arguments) {
  Tutisella().init(
    pages,
    isDebugMode: false,
    seo: const Seo(
      siteUrl: 'https://example.com',
      siteName: 'My App',
      language: 'en',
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

In both modes, the server listens on port `8884` and provides a health check endpoint independent of the queue: `GET /_tutisella/health` (response: `200 OK`).

## 3. Compilation and sharedFiles

When `Tutisella().init()` starts in production mode, the code inside `app.dart` is compiled to JavaScript and written to `build/main.js`.

Before compiling, Tutisella! runs a dependency check. If you link a server-only package (such as `dart:io`, `shelf`, or a database driver) to client-side pages, compilation is halted for security reasons.

If you have helper files that need to be shared by both the server and the client, you must declare them with `sharedFiles`.

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'app/shared/models.dart',
  ],
);
```

Paths are resolved relative to the entry file directory. With `bin/my_app.dart` as the entry file, use `app/shared/models.dart` for the file `bin/app/shared/models.dart`.

## 4. Static export (build/static)

For serverless hosting environments (CDNs or static file servers), you can pre-generate your pages as HTML. All you need to do is set `exportStatic: true` on the relevant pages.

```dart
Page(
  path: '/about',
  exportStatic: true,
  seo: const Seo(
    title: 'About Us',
    includeInSitemap: true,
  ),
  builder: (_) => [
    .h1('About Us'),
  ],
)
```

When the server starts in production mode (`isDebugMode: false`), the `build/static/` folder is created automatically and populated with:

- An `index.html` for each selected page (for example `/about/index.html`)
- `main.js`, `manifest.json`, `robots.txt`, `sitemap.xml`
- The `assets/` and `/_tutisella/assets/` folders

### Limitations

- Dynamic routes such as `/docs/:id` cannot be exported statically.
- Page paths starting with `/assets` or `/_tutisella` cannot be exported statically.
- Server-based `handle`, `Session`, `Client.send()`, and `FileUpload` do not work on static pages; however, in-browser interactions (`setState`, `State`, animations, `Navigator`) continue to work.

You can upload the generated `build/static` folder directly to any static hosting provider.

## 5. Deploying with Docker

When `isDebugMode: false` and `generateDocker: true` (default), Tutisella! automatically generates these three files in the project root:

- `.dockerignore`
- `Dockerfile`
- `docker-compose.yml`

> If these files already exist, Tutisella! does not overwrite them; your own edits are preserved.

The automatically generated `Dockerfile`:
- By default, uses the `dart:<sdk>-sdk` image matching the system's Dart SDK version (you can override this with `dockerImage` if you wish).
- Sets the `TUTISELLA_CONTAINER=1` environment variable.
- Runs the application as the non-root `tutisella` user and exposes port `8884`.

The automatically generated `docker-compose.yml`:
- Defines port `8884` ready to be exposed (`expose`).
- If you used `FileUpload`, mounts the upload directory to a persistent `uploads` volume.
- Performs automatic health checks via the `/_tutisella/health` endpoint.

```bash
docker compose up -d --build
```

If you have your own reverse proxy (Nginx, Caddy, etc.), you can forward traffic to port `8884`, or expose it directly by adding `ports: ["8884:8884"]` inside `docker-compose.yml`.

### Custom image and upload directory rules

```dart
Tutisella().init(
  pages,
  generateDocker: true,
  dockerImage: 'dart:3.14.2-sdk',
);
```

For automatic Docker generation, your entry-point file must be inside the project directory. In addition, the `FileUpload.directory` path must not be inside system folders such as `bin`, `lib`, `assets`, or `build`.

## 6. Compression (Gzip)

Tutisella! automatically compresses responses to reduce network traffic and make pages load faster.

| Parameter | Default | Description |
|---|---|---|
| `gzipEnabled` | `true` | Enables or disables compression. |
| `gzipLevel` | `6` | Compression level. |
| `gzipMinSize` | `1024` | Responses smaller than this byte size are not compressed. |

For security and compatibility reasons, responses containing `cookie`, `set-cookie`, `authorization`, or `range` headers, as well as `HEAD` requests, are not compressed.

## 7. Request queue

Incoming requests pass through a queue layer to prevent the server from crashing during sudden traffic spikes.

| Parameter | Default | Description |
|---|---|---|
| `maxConcurrentRequests` | `100` | Maximum number of requests processed simultaneously. |
| `maxQueuedRequests` | `1000` | Maximum number of requests allowed to wait in the queue. |
| `requestQueueTimeout` | `5 seconds` | Maximum time a request can wait in the queue. |

If the queue is full or the wait timeout is exceeded, the client receives a `503` status code and a `Retry-After: 1` header. If any of these three values is invalid (such as `maxConcurrentRequests < 1`), the server will not start.

## 8. Pre-deployment checklist

- Set `isDebugMode` to `false` (or use `TUTISELLA_CONTAINER=1`).
- Define a valid `siteUrl` in the global `Seo` configuration.
- If you use `FileUpload`, review `origin` and access controls (`onAuthorize`, `onApprove`, `onAccess`).
- Place the application behind a reverse proxy that provides HTTPS (especially for `Session` and `__Host-` cookies).

## 9. Common mistakes

**I started the server, but I cannot access it externally.**
`isDebugMode: true` may still be enabled. In debug mode, the server only listens on `127.0.0.1`. Set `isDebugMode: false` for production.

**I edited the Docker files; will they be reset when I restart?**
No. `DeploymentFiles` only creates a file if it does not already exist. It does not touch existing `.dockerignore`, `Dockerfile`, or `docker-compose.yml` files.

**The `build/static` folder was not generated.**
Make sure `isDebugMode: false` is set and at least one page has `exportStatic: true`.

**I get a dependency error while compiling `app.dart`.**
A server-side file or package has leaked into the client side. Keep server-only code in a separate file, and add shared data models to the `sharedFiles` list.

## Summary

| Need | Use |
|---|---|
| Switch to production mode | `isDebugMode: false` |
| Include shared files in compilation | `sharedFiles: [...]` |
| Generate static HTML output | `exportStatic: true` on the page |
| Generate Docker files | `generateDocker: true`, `dockerImage` |
| Response compression | `gzipEnabled`, `gzipLevel`, `gzipMinSize` |
| Traffic and load protection | `maxConcurrentRequests`, `maxQueuedRequests`, `requestQueueTimeout` |