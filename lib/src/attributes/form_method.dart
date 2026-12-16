part of '../attributes.dart';

final class HtmlFormMethod extends HtmlAttributeValue {
  const HtmlFormMethod._(super.value) : super._();
  static const dialog = HtmlFormMethod._("dialog");
  static const get = HtmlFormMethod._("get");
  static const post = HtmlFormMethod._("post");
}
