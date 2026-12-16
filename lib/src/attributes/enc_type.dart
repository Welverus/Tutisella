part of '../attributes.dart';

final class HtmlEncType extends HtmlAttributeValue {
  const HtmlEncType._(super.value) : super._();
  static const applicationXWwwFormUrlencoded = HtmlEncType._(
    "application/x-www-form-urlencoded",
  );
  static const multipartFormData = HtmlEncType._("multipart/form-data");
  static const textPlain = HtmlEncType._("text/plain");
}
