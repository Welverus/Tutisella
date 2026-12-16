part of '../attributes.dart';

final class HtmlTranslate extends HtmlAttributeValue {
  const HtmlTranslate._(super.value) : super._();
  static const no = HtmlTranslate._("no");
  static const yes = HtmlTranslate._("yes");
}
