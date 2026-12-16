import 'dart:async';

import 'seo.dart';

final Object _key = Object();
typedef _PageContext = ({
  String path,
  Seo seo,
  bool isStatic,
  bool isDebugMode,
});
T withPageInfo<T>(
  T Function() builder, {
  required String path,
  required Seo seo,
  required bool isStatic,
  required bool isDebugMode,
}) {
  final _PageContext context = (
    path: path,
    seo: seo,
    isStatic: isStatic,
    isDebugMode: isDebugMode,
  );
  return runZoned(builder, zoneValues: {_key: context});
}

Object? readInfo(String key) {
  final context = Zone.current[_key] as _PageContext?;
  final seo = context?.seo ?? const Seo();
  final path = context?.path ?? "/";
  final debug = context?.isDebugMode ?? false;
  final uri = Uri.tryParse(seo.resolveUrl(path) ?? path) ?? Uri(path: "/");
  if (key.startsWith("seo:meta:")) {
    return _meta(seo, key.substring(9), debug);
  }
  if (key.startsWith("seo:property:")) {
    return _property(seo, key.substring(13), path);
  }
  if (key.startsWith("seo:link:")) {
    return switch (key.substring(9)) {
      "canonical" => seo.canonicalUrl(path),
      "icon" => seo.resolveUrl(seo.favicon),
      "manifest" => seo.resolveUrl(seo.manifest),
      "apple-touch-icon" => seo.resolveUrl(seo.appleTouchIcon),
      "mask-icon" => seo.resolveUrl(seo.maskIcon),
      _ => null,
    };
  }
  return switch (key) {
    "screen:width" || "screen:screenWidth" => 1024,
    "screen:height" || "screen:screenHeight" => 768,
    "screen:pixelRatio" => 1.0,
    "screen:mobile" || "screen:tablet" => false,
    "screen:desktop" || "screen:landscape" => true,
    "screen:portrait" || "screen:touch" => false,
    "media:dark" || "media:reduced" => false,
    "browser:online" || "browser:visible" || "browser:focused" => false,
    "browser:language" => seo.language ?? "",
    "browser:userAgent" => "",
    "environment:browser" => false,
    "environment:static" => context?.isStatic ?? false,
    "environment:debug" => debug,
    "url:href" => uri.toString(),
    "url:path" => uri.path,
    "url:origin" => uri.hasAuthority ? uri.origin : "",
    "url:host" => uri.authority,
    "url:hash" => uri.hasFragment ? "#${uri.fragment}" : "",
    "url:query" => uri.query,
    "seo:title" => seo.title ?? seo.siteName ?? "Tutisella",
    "seo:language" => seo.language,
    _ => null,
  };
}

String? _meta(Seo seo, String name, bool debug) {
  final value = switch (name) {
    "description" => seo.description,
    "keywords" => seo.keywords?.join(", "),
    "author" => seo.author,
    "publisher" => seo.publisher,
    "copyright" => seo.copyright,
    "generator" => seo.generator ?? seo.meta["generator"] ?? "Tutisella",
    "application-name" => seo.applicationName,
    "theme-color" => seo.themeColor,
    "robots" => [
      if (seo.meta["robots"]?.isNotEmpty == true) seo.meta["robots"]!,
      if (seo.robotsValue(forceNoIndex: debug).isNotEmpty)
        seo.robotsValue(forceNoIndex: debug),
    ].join(", "),
    "twitter:title" =>
      seo.twitter[name] ??
          seo.twitterTitle ??
          seo.ogTitle ??
          seo.title ??
          seo.siteName ??
          "Tutisella",
    "twitter:description" =>
      seo.twitter[name] ??
          seo.twitterDescription ??
          seo.ogDescription ??
          seo.description,
    "twitter:image" =>
      seo.twitter[name] ??
          seo.resolveUrl(seo.twitterImage, absolute: true) ??
          seo.resolveUrl(seo.ogImage, absolute: true),
    _ => seo.twitter[name] ?? seo.botRules[name],
  };
  return value ?? seo.meta[name];
}

String? _property(Seo seo, String name, String path) {
  return seo.openGraph[name] ??
      switch (name) {
        "og:title" => seo.ogTitle ?? seo.title ?? seo.siteName ?? "Tutisella",
        "og:description" => seo.ogDescription ?? seo.description,
        "og:site_name" => seo.siteName,
        "og:type" => seo.ogType ?? "website",
        "og:locale" => seo.locale,
        "og:url" => seo.canonicalUrl(path),
        "og:image" => seo.resolveUrl(seo.ogImage, absolute: true),
        "og:image:alt" => seo.ogImageAlt,
        "og:image:type" => seo.ogImageType,
        "og:image:width" => seo.ogImageWidth?.toString(),
        "og:image:height" => seo.ogImageHeight?.toString(),
        _ => null,
      };
}
