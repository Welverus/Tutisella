part of '../attributes.dart';

final class HtmlAriaRowSpan extends HtmlAttributeValue {
  HtmlAriaRowSpan(int value) : super._(_htmlNumber(value, min: 1));
  HtmlAriaRowSpan.number(int value) : this(value);
}
