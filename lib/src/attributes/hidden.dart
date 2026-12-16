part of '../attributes.dart';

final class HtmlHidden extends HtmlAttributeValue {
  const HtmlHidden(bool super.value) : super._();
  const HtmlHidden._(super.value) : super._();
  static const yes = HtmlHidden(true);
  static const no = HtmlHidden(false);
  static const untilFound = HtmlHidden._("until-found");
}
