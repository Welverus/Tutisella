import 'dart:convert';
import 'dart:io';
import 'dart:isolate';

import '../assets/local_asset.dart';
import '../core/page.dart';
import '../core/seo.dart';
import '../helpers/print.dart' as log;
import 'page_renderer.dart';
import '../lang/lang_server.dart';

class StaticExport {
  static Future<bool> generate({
    required Seo seo,
    required bool isDebugMode,
    required String buildId,
    List<String> languages = const [],
    String? defaultLanguage,
  }) async {
    Directory? temp;
    Directory? stage;
    Isolate? worker;
    final port = ReceivePort();
    try {
      final build = Directory("build").absolute;
      await build.create(recursive: true);
      final output = Directory("${build.path}/static");
      final type = await FileSystemEntity.type(output.path, followLinks: false);
      if (type == FileSystemEntityType.directory) {
        await output.delete(recursive: true);
      } else if (type != FileSystemEntityType.notFound) {
        log.error("Geçersiz statik çıktı dizini.", sender: "STATIC");
        return false;
      }
      final staging = await build.createTemp(".static-");
      stage = staging;
      temp = await File.fromUri(Platform.script).parent
          .createTemp(".tutisella_static_");
      final entry = File("${temp.path}/main.dart");
      await entry.writeAsString("""
import 'dart:isolate';
import 'package:tutisella/src/utils/build/static_export.dart';
import 'package:tutisella/src/utils/helpers/print.dart' as log;
import '../app.dart';
Future<void> main(List<String> args, SendPort reply) async {
  log.setPrintLang(log.PrintLang.${log.currentPrintLang.name});
  reply.send(await StaticExport.render(pages(), args));
}
""");
      worker = await Isolate.spawnUri(
        entry.uri,
        [
          staging.path,
          jsonEncode(_seoData(seo)),
          isDebugMode ? "1" : "0",
          buildId,
          jsonEncode(languages),
          defaultLanguage ?? "",
        ],
        port.sendPort,
        packageConfig: await Isolate.packageConfig,
        onError: port.sendPort,
        onExit: port.sendPort,
      );
      final result = await port.first.timeout(const Duration(minutes: 2));
      if (result is! int) {
        log.error("Statik site üretilemedi: $result", sender: "STATIC");
        return false;
      }
      if (result == 0) {
        log.info("Statik sayfa tanımlanmamış.", sender: "STATIC");
        return true;
      }
      await File("build/main.js").copy("${staging.path}/main.js");
      await File("build/manifest.json").copy("${staging.path}/manifest.json");
      final assets = Directory("assets");
      if (await assets.exists()) {
        await _copyDirectory(assets, Directory("${staging.path}/assets"));
      }
      final packageAssets = await getTutisellaAsset("");
      if (packageAssets == null || !await Directory(packageAssets).exists()) {
        log.error("Tutisella dosyaları bulunamadı.", sender: "STATIC");
        return false;
      }
      await _copyDirectory(
        Directory(packageAssets),
        Directory("${staging.path}/_tutisella/assets"),
      );
      await File("${staging.path}/_tutisella/navigation-version.txt")
          .writeAsString(buildId);
      await staging.rename(output.path);
      log.success(
        "$result statik sayfa üretildi: build/static",
        sender: "STATIC",
      );
      return true;
    } catch (e) {
      log.error("Statik site üretilemedi: $e", sender: "STATIC");
      return false;
    } finally {
      worker?.kill(priority: Isolate.immediate);
      port.close();
      try {
        if (temp != null && await temp.exists()) {
          await temp.delete(recursive: true);
        }
        if (stage != null && await stage.exists()) {
          await stage.delete(recursive: true);
        }
      } catch (e) {
        log.warning("Geçici dosyalar temizlenemedi: $e", sender: "STATIC");
      }
    }
  }

  static Future<Object> render(List<Page> pages, List<String> args) async {
    try {
      final directory = Directory(args[0]);
      final seo = _readSeo(args[1]);
      final isDebugMode = args[2] == "1";
      final selected = pages
          .where((page) => page.exportStatic == true)
          .toList();
      if (selected.isEmpty) return 0;
      final languages = args.length > 4
          ? List<String>.from(jsonDecode(args[4]) as List)
          : <String>[];
      final defaultLang = args.length > 5 ? args[5] : "";
      final store = await LangStore.load(
        languages,
        defaultLanguage: defaultLang.isEmpty ? null : defaultLang,
      );
      final targets = store.isEnabled ? store.languages : <String>[""];
      final paths = <String>{};
      var generated = 0;
      for (final page in selected) {
        final path = page.path;
        if (path != "/" &&
            !RegExp(r"^/(?:[a-zA-Z0-9_-]+/)*[a-zA-Z0-9_-]+/?$")
                .hasMatch(path)) {
          return "Geçersiz statik sayfa adresi: $path";
        }
        final relative = path == "/"
            ? ""
            : path.substring(1).replaceFirst(RegExp(r"/$"), "");
        final first = relative.split("/").first.toLowerCase();
        if (const {"assets", "_tutisella"}.contains(first)) {
          return "Ayrılmış sayfa adresi: $path";
        }
        if (!paths.add(relative.toLowerCase()) ||
            pages.where((e) => e.path == path).length != 1) {
          return "Çakışan statik sayfa adresi: $path";
        }
        for (final lang in targets) {
          final outRel = lang.isEmpty
              ? relative
              : (relative.isEmpty ? lang : "$lang/$relative");
          final response = store.runWith(
            lang.isEmpty ? null : lang,
            () => renderPage(
              [page],
              path,
              seo: seo,
              staticExport: true,
              forceNoIndex: isDebugMode,
              buildId: args[3],
              activeLang: lang.isEmpty ? null : lang,
              defaultLanguage: store.isEnabled ? store.defaultCode : null,
              supportedLanguages: store.languages,
              langStrings: store.isEnabled ? store.mergedStrings(lang) : const {},
            ),
          );
          if (response.statusCode != 200) {
            return "Sayfa oluşturulamadı: $path";
          }
          final folder = outRel.isEmpty
              ? directory
              : Directory("${directory.path}/$outRel");
          await folder.create(recursive: true);
          await File("${folder.path}/index.html")
              .writeAsString(await response.readAsString());
          generated++;
        }
      }
      if (store.isEnabled) {
        final fallback = store.defaultCode;
        await File("${directory.path}/index.html").writeAsString(
          '<!DOCTYPE html><html><head><meta charset="UTF-8"><meta http-equiv="refresh" content="0; url=/$fallback"><link rel="canonical" href="/$fallback"></head><body></body></html>',
        );
      }
      await File("${directory.path}/robots.txt")
          .writeAsString(seo.robotsTxt(isDebugMode: isDebugMode));
      await File("${directory.path}/sitemap.xml").writeAsString(
        seo.sitemapXml(
          isDebugMode
              ? <(String, Seo?)>[]
              : selected.map((page) => (page.path, page.seo)),
          languages: store.languages,
        ),
      );
      return generated;
    } catch (e) {
      return e.toString();
    }
  }

  static Future<void> _copyDirectory(Directory source, Directory target) async {
    if (await FileSystemEntity.type(source.path, followLinks: false) !=
        FileSystemEntityType.directory) {
      return;
    }
    await target.create(recursive: true);
    await for (final entity in source.list(followLinks: false)) {
      final name = entity.uri.pathSegments
          .where((value) => value.isNotEmpty)
          .last;
      final path = "${target.path}/$name";
      if (entity is File) {
        await entity.copy(path);
      } else if (entity is Directory) {
        await _copyDirectory(entity, Directory(path));
      }
    }
  }

  static Map<String, dynamic> _seoData(Seo seo) {
    return {
      "siteUrl": seo.siteUrl,
      "siteName": seo.siteName,
      "title": seo.title,
      "description": seo.description,
      "language": seo.language,
      "locale": seo.locale,
      "author": seo.author,
      "publisher": seo.publisher,
      "copyright": seo.copyright,
      "generator": seo.generator,
      "applicationName": seo.applicationName,
      "keywords": seo.keywords,
      "canonical": seo.canonical,
      "noIndex": seo.noIndex,
      "noFollow": seo.noFollow,
      "noArchive": seo.noArchive,
      "noSnippet": seo.noSnippet,
      "noTranslate": seo.noTranslate,
      "noImageIndex": seo.noImageIndex,
      "indexIfEmbedded": seo.indexIfEmbedded,
      "maxSnippet": seo.maxSnippet,
      "maxVideoPreview": seo.maxVideoPreview,
      "maxImagePreview": seo.maxImagePreview,
      "unavailableAfter": seo.unavailableAfter,
      "favicon": seo.favicon,
      "faviconType": seo.faviconType,
      "faviconSizes": seo.faviconSizes,
      "appleTouchIcon": seo.appleTouchIcon,
      "maskIcon": seo.maskIcon,
      "maskIconColor": seo.maskIconColor,
      "manifest": seo.manifest,
      "themeColor": seo.themeColor,
      "ogTitle": seo.ogTitle,
      "ogDescription": seo.ogDescription,
      "ogType": seo.ogType,
      "ogImage": seo.ogImage,
      "ogImageAlt": seo.ogImageAlt,
      "ogImageType": seo.ogImageType,
      "ogImageWidth": seo.ogImageWidth,
      "ogImageHeight": seo.ogImageHeight,
      "ogVideo": seo.ogVideo,
      "ogAudio": seo.ogAudio,
      "twitterCard": seo.twitterCard,
      "twitterTitle": seo.twitterTitle,
      "twitterDescription": seo.twitterDescription,
      "twitterImage": seo.twitterImage,
      "twitterImageAlt": seo.twitterImageAlt,
      "twitterSite": seo.twitterSite,
      "twitterCreator": seo.twitterCreator,
      "googleVerification": seo.googleVerification,
      "bingVerification": seo.bingVerification,
      "yandexVerification": seo.yandexVerification,
      "facebookVerification": seo.facebookVerification,
      "pinterestVerification": seo.pinterestVerification,
      "includeInSitemap": seo.includeInSitemap,
      "lastModified": seo.lastModified?.toIso8601String(),
      "robotsAllow": seo.robotsAllow,
      "robotsDisallow": seo.robotsDisallow,
      "robotsDirectives": seo.robotsDirectives,
      "jsonLd": seo.jsonLd,
      "favicons": seo.favicons,
      "alternateLanguages": seo.alternateLanguages,
      "botRules": seo.botRules,
      "meta": seo.meta,
      "openGraph": seo.openGraph,
      "twitter": seo.twitter,
    };
  }

  static Seo _readSeo(String json) {
    final data = jsonDecode(json) as Map<String, dynamic>;
    for (final key in [
      "keywords",
      "robotsAllow",
      "robotsDisallow",
      "robotsDirectives",
    ]) {
      if (data[key] != null) {
        data[key] = List<String>.from(data[key]);
      }
    }
    for (final key in [
      "favicons",
      "alternateLanguages",
      "botRules",
      "meta",
      "openGraph",
      "twitter",
    ]) {
      data[key] = Map<String, String>.from(data[key]);
    }
    if (data["jsonLd"] != null) {
      data["jsonLd"] = (data["jsonLd"] as List)
          .map((value) => Map<String, dynamic>.from(value))
          .toList();
    }
    if (data["lastModified"] != null) {
      data["lastModified"] = DateTime.parse(data["lastModified"]);
    }
    return Function.apply(
      Seo.new,
      [],
      data.map((key, value) => MapEntry(Symbol(key), value)),
    ) as Seo;
  }
}
