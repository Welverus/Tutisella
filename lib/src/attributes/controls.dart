part of '../attributes.dart';

final class HtmlControls extends HtmlAttributeValue {
  const HtmlControls(bool super.value) : super._();
  static const yes = HtmlControls(true);
  static const no = HtmlControls(false);
}
