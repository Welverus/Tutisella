part of '../attributes.dart';

final class HtmlDataValue extends HtmlAttributeValue {
  const HtmlDataValue.text(String super.value) : super._();
  HtmlDataValue.number(num value) : super._(_htmlNumber(value));
  const HtmlDataValue.boolean(bool value) : super._(value ? 'true' : 'false');
  factory HtmlDataValue.json(Object? value) =>
      HtmlDataValue.text(jsonEncode(value));
}
