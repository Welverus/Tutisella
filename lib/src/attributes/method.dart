part of '../attributes.dart';

final class HtmlMethod extends HtmlAttributeValue {
  const HtmlMethod._(super.value) : super._();
  static const dialog = HtmlMethod._("dialog");
  static const get = HtmlMethod._("get");
  static const post = HtmlMethod._("post");
}
