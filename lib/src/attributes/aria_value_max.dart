part of '../attributes.dart';

final class HtmlAriaValueMax extends HtmlAttributeValue {
  HtmlAriaValueMax(num value) : super._(_htmlNumber(value));
  HtmlAriaValueMax.number(num value) : this(value);
}
