import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:tutisella/src/utils/build/deployment_files.dart';
import 'package:tutisella/src/utils/network/file_rules.dart';
import 'package:tutisella/src/utils/network/gzip.dart';
import 'package:tutisella/src/utils/network/request_queue.dart';
import 'package:shelf_static/shelf_static.dart';
import 'package:ansicolor/ansicolor.dart';
import 'package:shelf/shelf_io.dart';
import 'package:tutisella/src/utils/build/compile.dart';
import 'package:tutisella/src/utils/build/compile_debug.dart';
import 'package:tutisella/src/utils/helpers/print.dart';
import 'package:tutisella/src/utils/session/session_server.dart';
import 'package:tutisella/tutisella.dart';
import 'package:tutisella/src/utils/build/static_export.dart';
import 'package:tutisella/src/utils/build/page_renderer.dart';
import 'package:tutisella/src/utils/lang/lang_core.dart';
import 'package:tutisella/src/utils/lang/lang_server.dart';

/// [🇬🇧] Main entry point used to start and configure a Tutisella web server and client build.
///
/// [🇹🇷] Tutisella web sunucusunu ve istemci derlemesini başlatıp yapılandırmak için kullanılan ana sınıftır.
///
/// [🇮🇳] Tutisella वेब सर्वर और क्लाइंट बिल्ड को शुरू और कॉन्फ़िगर करने के लिए उपयोग किया जाने वाला मुख्य वर्ग है।
///
/// Example:
/// ```dart
/// Tutisella().init(pages, isDebugMode: true);
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class Tutisella {
  final Stopwatch _clientLogWindow = Stopwatch()..start();
  int _clientLogCount = 0;
  /// [🇬🇧] Initializes routes, assets, languages, SEO, and starts the HTTP server.
  ///
  /// [🇹🇷] Sayfa yollarını, varlıkları, dilleri, SEO ayarlarını hazırlar ve HTTP sunucusunu başlatır.
  ///
  /// [🇮🇳] रूट्स, एसेट्स, भाषाओं और SEO को तैयार करता है तथा HTTP सर्वर शुरू करता है।
  ///
  /// Example:
  /// ```dart
  /// await Tutisella().init(
  ///   pages,
  ///   languages: ["en", "tr"],
  ///   defaultLanguage: "en",
  /// );
  /// ```
  ///
  /// Reference: https://github.com/Welverus/Tutisella
  Future<void> init(
    List<Page> Function() pages, {
    PrintLang systemLanguage = PrintLang.enEN,
    List<String> languages = const [],
    String? defaultLanguage,
    bool iWorkJustDesign = false,
    bool isDebugMode = false,
    List<String> sharedFiles = const [],
    Seo seo = const Seo(),
    Map<String, dynamic> manifestData = const {},
    bool generateDocker = true,
    String? dockerImage,
    FileUpload? fileUpload,
    int maxConcurrentRequests = 100,
    int maxQueuedRequests = 1000,
    Duration requestQueueTimeout = const Duration(seconds: 5),
    bool gzipEnabled = true,
    int gzipLevel = 6,
    int gzipMinSize = 1024,
    FutureOr<Response?> Function(Request request)? handle,
    Function(String e)? onClientError,
    Function(String log)? onClientLOG,
  }) async {
    setPrintLang(systemLanguage);
    if (Platform.environment["TUTISELLA_CONTAINER"] == "1") {
      isDebugMode = false;
    }
    if (maxConcurrentRequests < 1 ||
        maxQueuedRequests < 0 ||
        requestQueueTimeout.inMicroseconds <= 0) {
      error("Geçersiz istek kuyruğu ayarları.", sender: "SERVER");
      return;
    }
    final queue = RequestQueue(
      maxConcurrent: maxConcurrentRequests,
      maxPending: maxQueuedRequests,
      maxWait: requestQueueTimeout,
    );
    seo = const Seo(
      title: "Tutisella Framework!",
      description: "Hello, developer! Tutisella brings everything you need together in one package, taking web development to a whole new level!",
      generator: "Tutisella",
      favicon: "/_tutisella/assets/images/logo/tutisella-logo-4096x4096.svg",
      faviconType: "image/svg+xml",
      manifest: "/manifest.json",
      language: "en",
      noIndex: false,
      noFollow: false,
    ).merge(seo);
    ansiColorDisabled = false;
    info("Merhaba geliştirici!", sender: "TUTISELLA", bold: true);
    final assetsHandler = await _initAssets();
    final tutisellaAssetsHandler = await _initTutisellaAssets();
    final langStore = await LangStore.load(
      languages,
      defaultLanguage: defaultLanguage,
    );
    if (fileUpload != null) {
      final packageAssets = await getTutisellaAsset("");
      final ready = await fileUpload.initialize(
        publicDirectories: [?packageAssets],
      );
      if (!ready) return;
    }
    final random = Random.secure();
    final buildId = List.generate(
      16,
      (_) => random.nextInt(256).toRadixString(16).padLeft(2, "0"),
    ).join();
    Future<bool> generateFiles() async {
      final ready = await DeploymentFiles.generate(
        seo: seo,
        pages: pages(),
        isDebugMode: isDebugMode,
        manifestData: manifestData,
        generateDocker: generateDocker && !isDebugMode,
        dockerImage: dockerImage,
        uploadDirectory: fileUpload?.directory,
        languages: langStore.languages,
      );
      if (!ready) return false;
      if (isDebugMode) return true;
      return StaticExport.generate(
        seo: seo,
        isDebugMode: false,
        buildId: buildId,
        languages: langStore.languages,
        defaultLanguage: langStore.defaultCode,
      );
    }

    final jsFile = File("build/main.js");
    final debug = isDebugMode ? DebugCompiler(sharedFiles: sharedFiles) : null;
    if (debug != null) {
      info("Geliştirme modu etkinleştirildi.", bold: true);
      if (!await debug.start()) return;
      if (!await generateFiles()) return;
    } else {
      if (iWorkJustDesign) {
        warning("Güvenlik nedeniyle önceki derleme kullanılmayacak.");
      }
      warning("app.dart derlenmeye hazırlanıyor...", bold: true);
      final stopwatch = Stopwatch()..start();
      final result = await compileClient(
        (e) => error(e, bold: true),
        buildId: buildId,
        sharedFiles: sharedFiles,
      );
      if (!result) return;
      if (!await generateFiles()) return;
      stopwatch.stop();
      warning("Derleyici işini bitirdi. ${stopwatch.elapsedMilliseconds} ms");
      info("Dosya: ${jsFile.absolute.path}");
    }
    final requestHandler = queue.wrap(
      SessionMiddleware.wrap((Request request) async {
        final path = "/${request.url.path}";
        if (path == FileRules.uploadPath ||
            path == "/_tutisella/files" ||
            path.startsWith(FileRules.filePath)) {
          if (fileUpload == null) {
            return Response.notFound("Dosya sistemi etkin değil.");
          }
          return fileUpload.handle(request);
        }
        if (path == "/_tutisella/version" && debug != null) {
          return Response.ok(
            debug.version.toString(),
            headers: {"Cache-Control": "no-store"},
          );
        }
        if (path == "/_tutisella/log") {
          return _handleClientLog(
            request,
            onClientError: onClientError,
            onClientLOG: onClientLOG,
          );
        }
        if (path == "/_tutisella/assets") {
          return Response.notFound("Dosya bulunamadı.");
        }
        if (path.startsWith("/_tutisella/assets/")) {
          if (tutisellaAssetsHandler == null) {
            return Response.notFound("Dosya bulunamadı.");
          }
          return tutisellaAssetsHandler(
            request.change(path: "_tutisella/assets"),
          );
        }
        final deployment = await DeploymentFiles.handle(
          request,
          seo: seo,
          isDebugMode: isDebugMode,
        );
        if (deployment != null) return deployment;
        if (path == "/assets") {
          return Response.notFound("Dosya bulunamadı.");
        }
        if (path.startsWith("/assets/")) {
          if (assetsHandler == null) {
            return Response.notFound("Dosya bulunamadı.");
          }
          return assetsHandler(request.change(path: "assets"));
        }
        if (path == "/main.js") {
          final source = debug?.source;
          if (debug != null && source == null) {
            return Response(
              503,
              body: "Onaylanmış JavaScript çıktısı bulunmuyor.",
            );
          }
          return Response.ok(
            source ?? jsFile.openRead(),
            headers: {
              "Content-Type": "application/javascript",
              "Cache-Control": "no-store",
            },
          );
        }
        var activeLang = "";
        var routePath = path;
        var routedRequest = request;
        if (langStore.isEnabled &&
            (request.method == "GET" || request.method == "HEAD") &&
            request.headers["x-tutisella-request"] != "1") {
          final split = splitLangPath(path, langStore.languages);
          if (split.lang == null) {
            final chosen = langStore.pickFromHeader(
              request.headers["accept-language"],
            );
            final targetPath = joinLangPath(chosen, path);
            final query = request.url.query;
            final location = query.isEmpty ? targetPath : "$targetPath?$query";
            return Response.found(location);
          }
          activeLang = split.lang!;
          routePath = split.path;
          routedRequest = request.change(path: activeLang);
        } else if (langStore.isEnabled) {
          activeLang = langStore.pickFromHeader(
            request.headers["accept-language"],
          );
        }
        return await langStore.runWith(
          langStore.isEnabled ? activeLang : null,
          () async {
            final response = await Server.dispatch(
              routedRequest,
              handle,
              pageHandler: (pagePath, data) {
                if (pagePath != routePath && pagePath != "/404") {
                  warning("İstek ve sayfa adresi uyuşmuyor.");
                  return Response(400, body: "Sayfa adresi uyuşmuyor.");
                }
                return _buildPage(
                  pages(),
                  pagePath,
                  seo: seo,
                  data: data,
                  debugVersion: debug?.version,
                  buildId: debug?.version.toString() ?? buildId,
                  request: routedRequest,
                  langStore: langStore,
                  activeLang: activeLang,
                );
              },
            );
            if (response != null) return response;
            return _buildPage(
              pages(),
              routePath,
              seo: seo,
              debugVersion: debug?.version,
              buildId: debug?.version.toString() ?? buildId,
              request: routedRequest,
              langStore: langStore,
              activeLang: activeLang,
            );
          },
        );
      }, secure: !isDebugMode),
    );
    final handler = gzipEnabled
        ? GzipMiddleware.wrap(
            requestHandler,
            level: gzipLevel,
            minSize: gzipMinSize,
          )
        : requestHandler;
    final server = await serve(
      (Request request) {
        if (request.url.path == "_tutisella/health") {
          if (request.method != "GET" && request.method != "HEAD") {
            return Response(405, headers: {"Allow": "GET, HEAD"});
          }
          return Response.ok(
            request.method == "HEAD" ? null : "OK",
            headers: {
              "Content-Type": "text/plain",
              "Cache-Control": "no-store",
            },
          );
        }
        return handler(request);
      },
      isDebugMode ? "127.0.0.1" : "0.0.0.0",
      8884,
      poweredByHeader: "Tutisella Web Framework",
    );
    success(
      "📌 Tutisella çalışıyor: http://localhost:${server.port}",
      bold: true,
    );
  }

  Future<Handler?> _initTutisellaAssets() async {
    final path = await getTutisellaAsset("");
    if (path == null) return null;
    final directory = Directory(path);
    if (!await directory.exists()) return null;
    return createStaticHandler(
      directory.path,
      serveFilesOutsidePath: false,
      listDirectories: false,
      maxAge: Duration.zero,
    );
  }

  Response _buildPage(
    List<Page> pages,
    String path, {
    Seo seo = const Seo(),
    Map<String, dynamic> data = const {},
    int? debugVersion,
    required String buildId,
    required Request request,
    LangStore? langStore,
    String activeLang = "",
  }) {
    final enabled = langStore != null && langStore.isEnabled;
    final resolved = enabled ? langStore.resolveCode(activeLang) : "";
    return renderPage(
      pages,
      path,
      seo: seo,
      data: data,
      debugVersion: debugVersion,
      buildId: buildId,
      request: request,
      activeLang: enabled ? resolved : null,
      defaultLanguage: enabled ? langStore.defaultCode : null,
      supportedLanguages: enabled ? langStore.languages : const [],
      langStrings: enabled ? langStore.mergedStrings(resolved) : const {},
    );
  }

  Future<Handler?> _initAssets() async {
    final directory = Directory("assets").absolute;
    if (!await directory.exists()) {
      info("0 dosya bulundu.", sender: "ASSETS");
      return null;
    }
    int count = 0;
    await for (final entity in directory.list(
      recursive: true,
      followLinks: false,
    )) {
      if (entity is File) count++;
    }
    success("$count dosya bulundu.", sender: "ASSETS");
    return createStaticHandler(
      directory.path,
      serveFilesOutsidePath: false,
      listDirectories: false,
      maxAge: Duration.zero,
    );
  }

  Future<Response> _handleClientLog(
    Request request, {
    Function(String e)? onClientError,
    Function(String log)? onClientLOG,
  }) async {
    const maxSize = 8192;
    const maxLogs = 100;
    const timeout = Duration(seconds: 3);
    if (request.method != "POST") {
      return Response(405, headers: {"Allow": "POST"});
    }
    final site = request.headers["sec-fetch-site"];
    if (site != null && site != "same-origin") {
      return Response(403);
    }
    if ((request.contentLength ?? 0) > maxSize) {
      return Response(413);
    }
    if (_clientLogWindow.elapsed >= const Duration(seconds: 1)) {
      _clientLogWindow.reset();
      _clientLogCount = 0;
    }
    if (_clientLogCount >= maxLogs) {
      return Response(429, headers: {"Retry-After": "1"});
    }
    _clientLogCount++;
    final watch = Stopwatch()..start();
    final reader = StreamIterator<List<int>>(request.read());
    final bytes = <int>[];
    String log;
    try {
      while (true) {
        final remaining = timeout - watch.elapsed;
        if (remaining.inMicroseconds <= 0) {
          return Response(408);
        }
        if (!await reader.moveNext().timeout(remaining)) break;
        final chunk = reader.current;
        if (chunk.length > maxSize - bytes.length) {
          return Response(413);
        }
        bytes.addAll(chunk);
      }
      log = utf8
          .decode(bytes)
          .replaceAll(RegExp(r"[\x00-\x1F\x7F-\x9F\u2028\u2029]"), " ")
          .trim();
    } on TimeoutException {
      return Response(408);
    } catch (_) {
      return Response(400);
    } finally {
      try {
        await reader.cancel();
      } catch (_) {}
    }
    if (log.isEmpty) return Response(400);
    if (log.startsWith("[ERROR] ")) {
      error(log.substring(8), bold: true, sender: "CLIENT");
      onClientError?.call(log.substring(8));
    } else {
      onClientLOG?.call(log);
      if (log.startsWith("[WARNING] ")) {
        warning(log.substring(10), sender: "CLIENT");
      } else if (log.startsWith("[INFO] ")) {
        info(log.substring(7), sender: "CLIENT");
      } else if (log.startsWith("[SUCCESS] ")) {
        success(log.substring(10), sender: "CLIENT");
      } else {
        client(log);
      }
    }
    return Response.ok("");
  }
}
