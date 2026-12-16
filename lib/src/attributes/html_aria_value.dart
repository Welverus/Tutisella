part of '../attributes.dart';

final class HtmlAriaValue extends HtmlAttributeValue {
  const HtmlAriaValue.text(String super.value) : super._();
  HtmlAriaValue.number(num value) : super._(_htmlNumber(value));
  const HtmlAriaValue.boolean(bool value) : super._(value ? 'true' : 'false');
}
