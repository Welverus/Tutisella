import 'dart:convert';

import 'package:tutisella/src/utils/core/default_home.dart';
import 'package:tutisella/src/utils/core/default_not_found.dart';
import 'package:tutisella/tutisella.dart';

import '../helpers/print.dart';
import '../lang/lang_core.dart';
import '../navigator/navigation_response.dart';

Response renderPage(
  List<Page> pages,
  String path, {
  Seo seo = const Seo(),
  Map<String, dynamic> data = const {},
  int? debugVersion,
  bool staticExport = false,
  bool forceNoIndex = false,
  String buildId = "",
  Request? request,
  String? activeLang,
  String? defaultLanguage,
  List<String> supportedLanguages = const [],
  Map<String, String> langStrings = const {},
}) {
  try {
    final requestedPage =
        Page.find(pages, path) ?? (path == "/" ? defaultHomePage : null);
    final page =
        requestedPage ?? Page.find(pages, "/404") ?? defaultNotFoundPage;
    final isNotFound = requestedPage == null || page.path == "/404";
    final langPath = activeLang != null && activeLang.isNotEmpty
        ? joinLangPath(activeLang, isNotFound ? page.path : path)
        : path;
    final autoAlternates = <String, String>{
      if (activeLang != null && activeLang.isNotEmpty && !isNotFound)
        for (final code in supportedLanguages) code: joinLangPath(code, path),
    };
    final langSeo = activeLang != null && activeLang.isNotEmpty
        ? Seo(
            language: page.seo?.language ?? activeLang,
            canonical: page.seo?.canonical ?? langPath,
            alternateLanguages: autoAlternates,
          )
        : null;
    final pageSeo = seo.merge(langSeo).merge(page.seo);
    final noIndex = forceNoIndex || debugVersion != null || isNotFound;
    final seoHTML = pageSeo.toHTML(path: langPath, forceNoIndex: noIndex);
    final escape = const HtmlEscape();
    final language = escape.convert(pageSeo.language ?? "tr");
    final robots = pageSeo.robotsValue(forceNoIndex: noIndex);
    final json = jsonEncode({
      ...data,
      if (page.isDynamic)
        "routeParams": page.matchPath(path) ?? <String, String>{},
    });
    final pageData = jsonDecode(json) as Map<String, dynamic>;
    final encodedData = base64Encode(utf8.encode(json));
    final blocks = page.buildContents(
      pageData,
      effectiveSeo: pageSeo,
      staticExport: staticExport,
      isDebugMode: debugVersion != null || (staticExport && forceNoIndex),
      actualPath: isNotFound ? page.path : path,
    );
    final contents = StringBuffer();
    for (int i = 0; i < blocks.length; i++) {
      contents.write(blocks[i].toHTML(path: "$i"));
    }
    final imports = page.imports?.map((e) => e.toHTML()).join("\n") ?? "";
    final bodyStyle = escape.convert(page.decoration?.toStyle() ?? "");
    final encodedLang = activeLang != null && activeLang.isNotEmpty
        ? base64Encode(
            utf8.encode(
              jsonEncode({
                "current": activeLang,
                "default": defaultLanguage ?? activeLang,
                "supported": supportedLanguages,
                "strings": langStrings,
              }),
            ),
          )
        : null;
    final staticMeta = [
      if (activeLang != null && activeLang.isNotEmpty)
        '<meta name="tutisella-lang" content="${escape.convert(activeLang)}">',
      if (encodedLang != null)
        '<meta name="tutisella-lang-data" content="$encodedLang">',
      if (buildId.isNotEmpty)
        '<meta name="tutisella-build" content="${escape.convert(buildId)}">',
      '<meta name="tutisella-route" content="${escape.convert(page.path)}">',
      if (!isNotFound &&
          page.cacheEnabled &&
          page.cacheDuration.inMilliseconds > 0)
        '<meta name="tutisella-cache" content="${page.cacheDuration.inMilliseconds}">',
      if (!isNotFound && page.preloadEnabled)
        '<meta name="tutisella-preload" content="1">',
      if (staticExport)
        '<meta name="tutisella-static-page" content="${escape.convert(page.path)}">',
      if (debugVersion != null || (staticExport && forceNoIndex))
        '<meta name="tutisella-debug" content="1">',
    ].join("\n");
    final isDarkMode = page.isDarkTheme == true
        ? '<meta name="darkreader-lock"><meta name="color-scheme" content="dark">'
        : "";
    final debugScript = debugVersion == null
        ? ""
        : """
<script data-tutisella-live-reload>
(() => {
  const version = "$debugVersion";
  async function check() {
    try {
      const response = await fetch("/_tutisella/version", {
        cache: "no-store"
      });
      if (response.ok && await response.text() !== version) {
        location.reload();
        return;
      }
    } catch (_) {}
    setTimeout(check, 500);
  }
  setTimeout(check, 500);
})();
</script>
""";
    final html =
        """
<!DOCTYPE html>
<html lang="$language">
  <head>
    <meta charset="UTF-8">
    $isDarkMode
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="tutisella-page-data" content="$encodedData">
    $staticMeta
    $seoHTML
    $imports
    ${(page.theme ?? TutisellaTheme()).toHTML()}
    <style id="tutisella-page-scrollbar">${page.decoration?.scrollBar?.toRootCSS() ?? ""}</style>
    <style>
      @media (prefers-reduced-motion: reduce) {
        [data-tutisella-motion] {
          transition-duration: 0ms !important;
        }
      }
    </style>
    $debugScript
    <script defer src="/main.js${buildId.isEmpty ? "" : "?v=${Uri.encodeComponent(buildId)}"}"></script>
  </head>
  <body style="$bodyStyle">$contents</body>
</html>
"""
            .trim();
    final headers = {
      "Content-Type": "text/html; charset=utf-8",
      "Cache-Control": "private, no-store",
      if (robots.isNotEmpty) "X-Robots-Tag": robots,
    };
    if (isNotFound && !staticExport) {
      return Response.notFound(html, headers: headers);
    }
    return NavigationResponse.html(
      page,
      html,
      request: request,
      headers: headers,
    );
  } catch (e) {
    error("Sayfa oluşturulamadı: $e", sender: "SERVER");
    return Response.internalServerError(body: "Sayfa oluşturulamadı.");
  }
}
