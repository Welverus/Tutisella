part of '../attributes.dart';

final class HtmlReferrerPolicy extends HtmlAttributeValue {
  const HtmlReferrerPolicy._(super.value) : super._();
  static const noReferrer = HtmlReferrerPolicy._("no-referrer");
  static const noReferrerWhenDowngrade = HtmlReferrerPolicy._(
    "no-referrer-when-downgrade",
  );
  static const origin = HtmlReferrerPolicy._("origin");
  static const originWhenCrossOrigin = HtmlReferrerPolicy._(
    "origin-when-cross-origin",
  );
  static const sameOrigin = HtmlReferrerPolicy._("same-origin");
  static const strictOrigin = HtmlReferrerPolicy._("strict-origin");
  static const strictOriginWhenCrossOrigin = HtmlReferrerPolicy._(
    "strict-origin-when-cross-origin",
  );
  static const unsafeUrl = HtmlReferrerPolicy._("unsafe-url");
}
