import 'dart:convert';

import '../helpers/print.dart' as log;
import '../lang/lang_core.dart';

class Seo {
  final String? siteUrl;
  final String? siteName;
  final String? title;
  final String? description;
  final String? language;
  final String? locale;
  final String? author;
  final String? publisher;
  final String? copyright;
  final String? generator;
  final String? applicationName;
  final List<String>? keywords;
  final String? canonical;
  final bool? noIndex;
  final bool? noFollow;
  final bool? noArchive;
  final bool? noSnippet;
  final bool? noTranslate;
  final bool? noImageIndex;
  final bool? indexIfEmbedded;
  final int? maxSnippet;
  final int? maxVideoPreview;
  final String? maxImagePreview;
  final String? unavailableAfter;
  final String? favicon;
  final String? faviconType;
  final String? faviconSizes;
  final String? appleTouchIcon;
  final String? maskIcon;
  final String? maskIconColor;
  final String? manifest;
  final String? themeColor;
  final String? ogTitle;
  final String? ogDescription;
  final String? ogType;
  final String? ogImage;
  final String? ogImageAlt;
  final String? ogImageType;
  final int? ogImageWidth;
  final int? ogImageHeight;
  final String? ogVideo;
  final String? ogAudio;
  final String? twitterCard;
  final String? twitterTitle;
  final String? twitterDescription;
  final String? twitterImage;
  final String? twitterImageAlt;
  final String? twitterSite;
  final String? twitterCreator;
  final String? googleVerification;
  final String? bingVerification;
  final String? yandexVerification;
  final String? facebookVerification;
  final String? pinterestVerification;
  final bool? includeInSitemap;
  final DateTime? lastModified;
  final List<String>? robotsAllow;
  final List<String>? robotsDisallow;
  final List<String>? robotsDirectives;
  final List<Map<String, dynamic>>? jsonLd;
  final Map<String, String> favicons;
  final Map<String, String> alternateLanguages;
  final Map<String, String> botRules;
  final Map<String, String> meta;
  final Map<String, String> openGraph;
  final Map<String, String> twitter;
  const Seo({
    this.siteUrl,
    this.siteName,
    this.title,
    this.description,
    this.language,
    this.locale,
    this.author,
    this.publisher,
    this.copyright,
    this.generator,
    this.applicationName,
    this.keywords,
    this.canonical,
    this.noIndex,
    this.noFollow,
    this.noArchive,
    this.noSnippet,
    this.noTranslate,
    this.noImageIndex,
    this.indexIfEmbedded,
    this.maxSnippet,
    this.maxVideoPreview,
    this.maxImagePreview,
    this.unavailableAfter,
    this.favicon,
    this.faviconType,
    this.faviconSizes,
    this.appleTouchIcon,
    this.maskIcon,
    this.maskIconColor,
    this.manifest,
    this.themeColor,
    this.ogTitle,
    this.ogDescription,
    this.ogType,
    this.ogImage,
    this.ogImageAlt,
    this.ogImageType,
    this.ogImageWidth,
    this.ogImageHeight,
    this.ogVideo,
    this.ogAudio,
    this.twitterCard,
    this.twitterTitle,
    this.twitterDescription,
    this.twitterImage,
    this.twitterImageAlt,
    this.twitterSite,
    this.twitterCreator,
    this.googleVerification,
    this.bingVerification,
    this.yandexVerification,
    this.facebookVerification,
    this.pinterestVerification,
    this.includeInSitemap,
    this.lastModified,
    this.robotsAllow,
    this.robotsDisallow,
    this.robotsDirectives,
    this.jsonLd,
    this.favicons = const {},
    this.alternateLanguages = const {},
    this.botRules = const {},
    this.meta = const {},
    this.openGraph = const {},
    this.twitter = const {},
  });
  Seo merge(Seo? other) {
    if (other == null) return this;
    return Seo(
      siteUrl: other.siteUrl ?? siteUrl,
      siteName: other.siteName ?? siteName,
      title: other.title ?? title,
      description: other.description ?? description,
      language: other.language ?? language,
      locale: other.locale ?? locale,
      author: other.author ?? author,
      publisher: other.publisher ?? publisher,
      copyright: other.copyright ?? copyright,
      generator: other.generator ?? generator,
      applicationName: other.applicationName ?? applicationName,
      keywords: other.keywords ?? keywords,
      canonical: other.canonical ?? canonical,
      noIndex: other.noIndex ?? noIndex,
      noFollow: other.noFollow ?? noFollow,
      noArchive: other.noArchive ?? noArchive,
      noSnippet: other.noSnippet ?? noSnippet,
      noTranslate: other.noTranslate ?? noTranslate,
      noImageIndex: other.noImageIndex ?? noImageIndex,
      indexIfEmbedded: other.indexIfEmbedded ?? indexIfEmbedded,
      maxSnippet: other.maxSnippet ?? maxSnippet,
      maxVideoPreview: other.maxVideoPreview ?? maxVideoPreview,
      maxImagePreview: other.maxImagePreview ?? maxImagePreview,
      unavailableAfter: other.unavailableAfter ?? unavailableAfter,
      favicon: other.favicon ?? favicon,
      faviconType:
          other.faviconType ?? (other.favicon == null ? faviconType : null),
      faviconSizes:
          other.faviconSizes ?? (other.favicon == null ? faviconSizes : null),
      appleTouchIcon: other.appleTouchIcon ?? appleTouchIcon,
      maskIcon: other.maskIcon ?? maskIcon,
      maskIconColor: other.maskIconColor ?? maskIconColor,
      manifest: other.manifest ?? manifest,
      themeColor: other.themeColor ?? themeColor,
      ogTitle: other.ogTitle ?? (other.title == null ? ogTitle : null),
      ogDescription:
          other.ogDescription ??
          (other.description == null ? ogDescription : null),
      ogType: other.ogType ?? ogType,
      ogImage: other.ogImage ?? ogImage,
      ogImageAlt:
          other.ogImageAlt ?? (other.ogImage == null ? ogImageAlt : null),
      ogImageType:
          other.ogImageType ?? (other.ogImage == null ? ogImageType : null),
      ogImageWidth:
          other.ogImageWidth ?? (other.ogImage == null ? ogImageWidth : null),
      ogImageHeight:
          other.ogImageHeight ?? (other.ogImage == null ? ogImageHeight : null),
      ogVideo: other.ogVideo ?? ogVideo,
      ogAudio: other.ogAudio ?? ogAudio,
      twitterCard: other.twitterCard ?? twitterCard,
      twitterTitle:
          other.twitterTitle ??
          (other.title == null && other.ogTitle == null ? twitterTitle : null),
      twitterDescription:
          other.twitterDescription ??
          (other.description == null && other.ogDescription == null
              ? twitterDescription
              : null),
      twitterImage:
          other.twitterImage ?? (other.ogImage == null ? twitterImage : null),
      twitterImageAlt:
          other.twitterImageAlt ??
          (other.twitterImage == null && other.ogImage == null
              ? twitterImageAlt
              : null),
      twitterSite: other.twitterSite ?? twitterSite,
      twitterCreator: other.twitterCreator ?? twitterCreator,
      googleVerification: other.googleVerification ?? googleVerification,
      bingVerification: other.bingVerification ?? bingVerification,
      yandexVerification: other.yandexVerification ?? yandexVerification,
      facebookVerification: other.facebookVerification ?? facebookVerification,
      pinterestVerification:
          other.pinterestVerification ?? pinterestVerification,
      includeInSitemap: other.includeInSitemap ?? includeInSitemap,
      lastModified: other.lastModified ?? lastModified,
      robotsAllow: other.robotsAllow ?? robotsAllow,
      robotsDisallow: other.robotsDisallow ?? robotsDisallow,
      robotsDirectives: other.robotsDirectives ?? robotsDirectives,
      jsonLd: other.jsonLd ?? jsonLd,
      favicons: {...favicons, ...other.favicons},
      alternateLanguages: {...alternateLanguages, ...other.alternateLanguages},
      botRules: {...botRules, ...other.botRules},
      meta: {...meta, ...other.meta},
      openGraph: {...openGraph, ...other.openGraph},
      twitter: {...twitter, ...other.twitter},
    );
  }

  static String _escape(String value) {
    return const HtmlEscape().convert(value);
  }

  static bool _hasValue(String? value) {
    return value != null && value.trim().isNotEmpty;
  }

  String? resolveUrl(String? value, {bool absolute = false}) {
    if (!_hasValue(value)) return null;
    final uri = Uri.tryParse(value!.trim());
    if (uri == null) return null;
    if (uri.hasScheme) {
      if (!const {"https", "http"}.contains(uri.scheme) ||
          uri.host.isEmpty ||
          uri.userInfo.isNotEmpty) {
        return null;
      }
      return uri.toString();
    }
    final base = Uri.tryParse(siteUrl ?? "");
    if (base != null &&
        const {"https", "http"}.contains(base.scheme) &&
        base.host.isNotEmpty &&
        base.userInfo.isEmpty) {
      final resolved = base.resolveUri(uri);
      if (resolved.host.isEmpty || resolved.userInfo.isNotEmpty) {
        return null;
      }
      return resolved.toString();
    }
    if (absolute || uri.hasAuthority) return null;
    return uri.toString();
  }

  String? canonicalUrl(String path) {
    final url = resolveUrl(canonical ?? path, absolute: true);
    if (url == null) return null;
    return Uri.parse(url).removeFragment().toString();
  }

  String robotsValue({bool forceNoIndex = false}) {
    final rules = <String>{
      if (forceNoIndex || noIndex == true) "noindex",
      if (forceNoIndex || noFollow == true) "nofollow",
      if (noArchive == true) "noarchive",
      if (noSnippet == true) "nosnippet",
      if (noTranslate == true) "notranslate",
      if (noImageIndex == true) "noimageindex",
      if (indexIfEmbedded == true && !forceNoIndex) "indexifembedded",
      if (maxSnippet != null) "max-snippet:$maxSnippet",
      if (maxVideoPreview != null) "max-video-preview:$maxVideoPreview",
      if (const {"none", "standard", "large"}.contains(maxImagePreview))
        "max-image-preview:$maxImagePreview",
      if (_hasValue(unavailableAfter)) "unavailable_after:$unavailableAfter",
      ...?robotsDirectives,
    };
    if (forceNoIndex) {
      rules.removeWhere(
        (rule) => rule.trim().toLowerCase() == "indexifembedded",
      );
    }
    return rules.join(", ");
  }

  String toHTML({String path = "/", bool forceNoIndex = false}) {
    final html = StringBuffer();
    final pageTitle = title ?? siteName ?? "Tutisella";
    final pageUrl = canonicalUrl(path);
    final image = resolveUrl(ogImage, absolute: true);
    final socialTitle = ogTitle ?? pageTitle;
    final socialDescription = ogDescription ?? description;
    final xImage = resolveUrl(twitterImage, absolute: true) ?? image;
    final robots = robotsValue(forceNoIndex: forceNoIndex);
    void addMeta(String name, String? value, {bool property = false}) {
      if (!_hasValue(value)) return;
      final attr = property ? "property" : "name";
      html.writeln(
        '<meta $attr="${_escape(name)}" content="${_escape(value!)}">',
      );
    }

    void addLink(
      String rel,
      String? url, {
      String? type,
      String? sizes,
      String? hreflang,
      String? color,
    }) {
      if (!_hasValue(url)) return;
      final attributes = <String, String>{
        "rel": rel,
        "href": url!,
        if (_hasValue(type)) "type": type!,
        if (_hasValue(sizes)) "sizes": sizes!,
        if (_hasValue(hreflang)) "hreflang": hreflang!,
        if (_hasValue(color)) "color": color!,
      };
      final text = attributes.entries
          .map((entry) => '${entry.key}="${_escape(entry.value)}"')
          .join(" ");
      html.writeln('<link $text>');
    }

    html.writeln("<title>${_escape(pageTitle)}</title>");
    final metadata = <String, String?>{
      for (final entry in meta.entries) entry.key.toLowerCase(): entry.value,
      "description": description ?? meta["description"],
      "keywords": keywords?.join(", ") ?? meta["keywords"],
      "author": author ?? meta["author"],
      "publisher": publisher ?? meta["publisher"],
      "copyright": copyright ?? meta["copyright"],
      "generator": generator ?? meta["generator"] ?? "Tutisella",
      "application-name": applicationName,
      "apple-mobile-web-app-title": applicationName ?? siteName,
      "theme-color": themeColor ?? meta["theme-color"],
      "google-site-verification": googleVerification,
      "msvalidate.01": bingVerification,
      "yandex-verification": yandexVerification,
      "facebook-domain-verification": facebookVerification,
      "p:domain_verify": pinterestVerification,
    };
    metadata.removeWhere((key, value) => key.startsWith("twitter:"));
    final generalRobots = [
      if (_hasValue(meta["robots"])) meta["robots"]!,
      if (robots.isNotEmpty) robots,
    ].join(", ");
    metadata["robots"] = generalRobots;
    for (final entry in metadata.entries) {
      addMeta(entry.key, entry.value);
    }
    for (final entry in botRules.entries) {
      addMeta(entry.key, entry.value);
    }
    addLink("canonical", pageUrl);
    addLink(
      "icon",
      resolveUrl(favicon),
      type: faviconType,
      sizes: faviconSizes,
    );
    for (final entry in favicons.entries) {
      addLink("icon", resolveUrl(entry.value), sizes: entry.key);
    }
    addLink("apple-touch-icon", resolveUrl(appleTouchIcon));
    addLink("mask-icon", resolveUrl(maskIcon), color: maskIconColor);
    addLink("manifest", resolveUrl(manifest));
    for (final entry in alternateLanguages.entries) {
      addLink(
        "alternate",
        resolveUrl(entry.value, absolute: true),
        hreflang: entry.key,
      );
    }
    final graph = <String, String?>{
      "og:title": socialTitle,
      "og:description": socialDescription,
      "og:type": ogType ?? "website",
      "og:site_name": siteName,
      "og:locale": locale,
      "og:url": pageUrl,
      "og:image": image,
      "og:image:alt": image == null ? null : ogImageAlt,
      "og:image:type": image == null ? null : ogImageType,
      "og:image:width": image == null ? null : ogImageWidth?.toString(),
      "og:image:height": image == null ? null : ogImageHeight?.toString(),
      "og:video": resolveUrl(ogVideo, absolute: true),
      "og:audio": resolveUrl(ogAudio, absolute: true),
      ...openGraph,
    };
    for (final entry in graph.entries) {
      addMeta(entry.key, entry.value, property: true);
    }
    final cards = <String, String?>{
      "twitter:card":
          twitterCard ?? (xImage == null ? "summary" : "summary_large_image"),
      "twitter:title": twitterTitle ?? socialTitle,
      "twitter:description": twitterDescription ?? socialDescription,
      "twitter:image": xImage,
      "twitter:image:alt": xImage == null
          ? null
          : twitterImageAlt ?? (twitterImage == null ? ogImageAlt : null),
      "twitter:site": twitterSite,
      "twitter:creator": twitterCreator,
      ...twitter,
    };
    for (final entry in cards.entries) {
      addMeta(entry.key, entry.value);
    }
    for (final data in jsonLd ?? <Map<String, dynamic>>[]) {
      try {
        final json = jsonEncode(data)
            .replaceAll("<", r"\u003c")
            .replaceAll(">", r"\u003e")
            .replaceAll("&", r"\u0026");
        html.writeln('<script type="application/ld+json">$json</script>');
      } catch (e) {
        log.warning("JSON-LD oluşturulamadı: $e", sender: "SEO");
      }
    }
    return html.toString();
  }

  String robotsTxt({bool isDebugMode = false}) {
    if (isDebugMode) {
      return "User-agent: *\nDisallow: /\n";
    }
    final text = StringBuffer("User-agent: *\n");
    final disallow = robotsDisallow ?? [];
    for (final path in robotsAllow ?? <String>[]) {
      if (!path.contains(RegExp(r"[\r\n]"))) {
        text.writeln("Allow: $path");
      }
    }
    for (final path in disallow) {
      if (!path.contains(RegExp(r"[\r\n]"))) {
        text.writeln("Disallow: $path");
      }
    }
    if (disallow.isEmpty) text.writeln("Disallow:");
    final sitemap = resolveUrl("/sitemap.xml", absolute: true);
    if (sitemap != null) {
      text.writeln("\nSitemap: $sitemap");
    }
    return text.toString();
  }

  String sitemapXml(
    Iterable<(String, Seo?)> pages, {
    List<String> languages = const [],
  }) {
    final xml = StringBuffer(
      '<?xml version="1.0" encoding="UTF-8"?>\n'
      '<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n',
    );
    final urls = <String>{};
    final base = resolveUrl("/", absolute: true);
    final prefixes = languages.isEmpty ? <String?>[null] : languages;
    for (final (path, settings) in pages) {
      final seo = merge(settings);
      if (seo.includeInSitemap != true || seo.noIndex == true || base == null) {
        continue;
      }
      final rules = seo.robotsValue().toLowerCase().split(",");
      if (rules.any((rule) {
        final value = rule.trim();
        return value == "noindex" || value == "none";
      })) {
        continue;
      }
      for (final lang in prefixes) {
        final targetPath = lang == null ? path : joinLangPath(lang, path);
        final url = seo.canonicalUrl(targetPath);
        if (url == null ||
            Uri.parse(url).origin != Uri.parse(base).origin ||
            !urls.add(url)) {
          continue;
        }
        xml.writeln("  <url>");
        xml.writeln("    <loc>${_escape(url)}</loc>");
        if (seo.lastModified != null) {
          xml.writeln(
            "    <lastmod>${seo.lastModified!.toUtc().toIso8601String()}</lastmod>",
          );
        }
        xml.writeln("  </url>");
      }
    }
    xml.writeln("</urlset>");
    return xml.toString();
  }
}
