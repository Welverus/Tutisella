import 'dart:convert';
import 'dart:io';

import 'package:shelf/shelf.dart';

import '../core/page.dart';
import '../core/seo.dart';
import '../helpers/print.dart' as log;

class DeploymentFiles {
  static Future<bool> generate({
    required Seo seo,
    required List<Page> pages,
    required bool isDebugMode,
    Map<String, dynamic> manifestData = const {},
    bool generateDocker = true,
    String? dockerImage,
    String? uploadDirectory,
    List<String> languages = const [],
  }) async {
    try {
      await Directory("build").create(recursive: true);
      await File("build/robots.txt")
          .writeAsString(seo.robotsTxt(isDebugMode: isDebugMode));
      await File("build/sitemap.xml").writeAsString(
        seo.sitemapXml(
          pages
              .where((page) => !page.isDynamic)
              .map((page) => (page.path, page.seo)),
          languages: languages,
        ),
      );
      await File("build/manifest.json")
          .writeAsString(_manifest(seo, manifestData));
      log.success(
        "robots.txt, sitemap.xml ve manifest.json üretildi.",
        sender: "BUILD",
      );
      if (generateDocker &&
          Platform.environment["TUTISELLA_CONTAINER"] != "1") {
        await _generateDocker(dockerImage, uploadDirectory);
      }
      return true;
    } catch (e) {
      log.error("Dağıtım dosyaları üretilemedi: $e", sender: "BUILD");
      return false;
    }
  }

  static String _manifest(Seo seo, Map<String, dynamic> custom) {
    final name =
        seo.applicationName ?? seo.siteName ?? seo.title ?? "Tutisella";
    final icons = <Map<String, dynamic>>[];
    final favicon = seo.favicon;
    if (favicon != null && favicon.isNotEmpty) {
      final isSvg =
          seo.faviconType == "image/svg+xml" ||
          (Uri.tryParse(favicon)?.path.endsWith(".svg") ?? false);
      icons.add({
        "src": favicon,
        if (seo.faviconSizes != null)
          "sizes": seo.faviconSizes
        else if (isSvg)
          "sizes": "any",
        if (seo.faviconType != null)
          "type": seo.faviconType
        else if (isSvg)
          "type": "image/svg+xml",
        "purpose": "any",
      });
    }
    for (final entry in seo.favicons.entries) {
      icons.add({"src": entry.value, "sizes": entry.key});
    }
    return const JsonEncoder.withIndent("  ").convert({
      "id": "/",
      "name": name,
      "short_name": seo.siteName ?? name,
      "description": seo.description ?? "",
      "lang": seo.language ?? "en",
      "start_url": "/",
      "scope": "/",
      "display": "standalone",
      if (seo.themeColor != null) "theme_color": seo.themeColor,
      "icons": icons,
      ...custom,
    });
  }

  static String? _relativePath(Uri root, Uri target) {
    final base = root.pathSegments.where((value) => value.isNotEmpty).toList();
    final parts = target.pathSegments
        .where((value) => value.isNotEmpty)
        .toList();
    if (root.authority != target.authority || parts.length <= base.length) {
      return null;
    }
    for (int i = 0; i < base.length; i++) {
      if (parts[i] != base[i]) return null;
    }
    final relative = parts.sublist(base.length);
    if (relative.any((value) {
      return value == "." ||
          value == ".." ||
          !RegExp(r"^[a-zA-Z0-9_.-]+$").hasMatch(value);
    })) {
      return null;
    }
    return relative.join("/");
  }

  static Future<void> _generateDocker(
    String? dockerImage,
    String? uploadDirectory,
  ) async {
    final root = Uri.directory(await Directory.current.resolveSymbolicLinks());
    final script = Uri.file(
      await File.fromUri(Platform.script).resolveSymbolicLinks(),
    );
    final entry = _relativePath(root, script);
    if (entry == null) {
      log.warning(
        "Docker üretimi için giriş dosyası proje içinde olmalı.",
        sender: "DOCKER",
      );
      return;
    }
    String uploads = ".uploads";
    if (uploadDirectory != null) {
      final relative = _relativePath(
        root,
        Uri.directory(await Directory(uploadDirectory).resolveSymbolicLinks()),
      );
      if (relative == null ||
          entry.startsWith("$relative/") ||
          const {
            "bin",
            "lib",
            "assets",
            "build",
            ".dart_tool",
            ".git",
          }.contains(relative.split("/").first)) {
        log.warning(
          "Yükleme dizini otomatik Docker üretimine uygun değil.",
          sender: "DOCKER",
        );
        return;
      }
      uploads = relative;
    }
    final sdkVersion = Platform.version.split(" ").first;
    final image = dockerImage ?? "dart:$sdkVersion-sdk";
    if (!RegExp(r"^[a-zA-Z0-9][a-zA-Z0-9./:_@-]*$").hasMatch(image)) {
      log.warning("Geçersiz Docker imajı.", sender: "DOCKER");
      return;
    }
    await _createIfMissing(
      ".dockerignore",
      """
.git
.dart_tool
.packages
build
coverage
.env*
**/.env*
*.pem
*.key
*.log
.uploads
$uploads
"""
          .trim(),
    );
    await _createIfMissing(
      "Dockerfile",
      """
FROM $image
RUN apt-get update && apt-get install -y --no-install-recommends curl && rm -rf /var/lib/apt/lists/*
RUN useradd --create-home tutisella && mkdir -p /app && chown tutisella:tutisella /app
WORKDIR /app
ENV PUB_CACHE=/home/tutisella/.pub-cache
ENV TUTISELLA_CONTAINER=1
COPY --chown=tutisella:tutisella . .
USER tutisella
RUN dart pub get
RUN mkdir -p /app/$uploads
EXPOSE 8884
CMD ${jsonEncode(["dart", "run", entry])}
"""
          .trim(),
    );
    await _createIfMissing(
      "docker-compose.yml",
      """
services:
  tutisella:
    build:
      context: .
      dockerfile: Dockerfile
    restart: unless-stopped
    init: true
    expose:
      - "8884"
    volumes:
      - uploads:/app/$uploads
    healthcheck:
      test: ["CMD", "curl", "--fail", "--silent", "http://127.0.0.1:8884/_tutisella/health"]
      interval: 30s
      timeout: 5s
      retries: 3
      start_period: 180s
volumes:
  uploads:
"""
          .trim(),
    );
  }

  static Future<void> _createIfMissing(String path, String content) async {
    final file = File(path);
    if (await file.exists()) return;
    await file.writeAsString("$content\n", flush: true);
    log.success("$path oluşturuldu.", sender: "DOCKER");
  }

  static Future<Response?> handle(
    Request request, {
    required Seo seo,
    required bool isDebugMode,
  }) async {
    final path = "/${request.url.path}";
    final types = {
      "/robots.txt": "text/plain; charset=utf-8",
      "/sitemap.xml": "application/xml; charset=utf-8",
      "/manifest.json": "application/manifest+json; charset=utf-8",
    };
    final type = types[path];
    if (type == null) return null;
    if (request.method != "GET" && request.method != "HEAD") {
      return Response(405, headers: {"Allow": "GET, HEAD"});
    }
    if (path == "/sitemap.xml" &&
        (isDebugMode || seo.resolveUrl("/", absolute: true) == null)) {
      return Response.notFound("Site haritası bulunamadı.");
    }
    final file = File("build$path");
    if (!await file.exists()) {
      return Response.notFound("Dosya bulunamadı.");
    }
    return Response.ok(
      request.method == "HEAD" ? null : await file.readAsString(),
      headers: {
        "Content-Type": type,
        "Cache-Control": "no-cache",
        "X-Content-Type-Options": "nosniff",
      },
    );
  }
}
