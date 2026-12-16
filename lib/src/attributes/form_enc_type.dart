part of '../attributes.dart';

final class HtmlFormEncType extends HtmlAttributeValue {
  const HtmlFormEncType._(super.value) : super._();
  static const applicationXWwwFormUrlencoded = HtmlFormEncType._(
    "application/x-www-form-urlencoded",
  );
  static const multipartFormData = HtmlFormEncType._("multipart/form-data");
  static const textPlain = HtmlFormEncType._("text/plain");
}
