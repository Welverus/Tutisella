part of '../attributes.dart';

/// [🇬🇧] Typed HTML `rel` attribute value.
///
/// [🇹🇷] HTML `rel` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `rel` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(rel: HtmlRel.alternate)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlRel extends HtmlAttributeValue {
  const HtmlRel._(super.value) : super._();
  static const alternate = HtmlRel._("alternate");
  static const author = HtmlRel._("author");
  static const bookmark = HtmlRel._("bookmark");
  static const canonical = HtmlRel._("canonical");
  static const dnsPrefetch = HtmlRel._("dns-prefetch");
  static const external = HtmlRel._("external");
  static const help = HtmlRel._("help");
  static const icon = HtmlRel._("icon");
  static const license = HtmlRel._("license");
  static const manifest = HtmlRel._("manifest");
  static const me = HtmlRel._("me");
  static const modulepreload = HtmlRel._("modulepreload");
  static const next = HtmlRel._("next");
  static const nofollow = HtmlRel._("nofollow");
  static const noopener = HtmlRel._("noopener");
  static const noreferrer = HtmlRel._("noreferrer");
  static const opener = HtmlRel._("opener");
  static const pingback = HtmlRel._("pingback");
  static const preconnect = HtmlRel._("preconnect");
  static const prefetch = HtmlRel._("prefetch");
  static const preload = HtmlRel._("preload");
  static const prev = HtmlRel._("prev");
  static const privacyPolicy = HtmlRel._("privacy-policy");
  static const search = HtmlRel._("search");
  static const stylesheet = HtmlRel._("stylesheet");
  static const tag = HtmlRel._("tag");
  static const termsOfService = HtmlRel._("terms-of-service");
  factory HtmlRel.combine(List<HtmlRel> values) =>
      HtmlRel._(values.map((value) => value.value.toString()).join(" "));
}
