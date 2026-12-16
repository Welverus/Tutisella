part of '../attributes.dart';

final class HtmlAriaValueMin extends HtmlAttributeValue {
  HtmlAriaValueMin(num value) : super._(_htmlNumber(value));
  HtmlAriaValueMin.number(num value) : this(value);
}
