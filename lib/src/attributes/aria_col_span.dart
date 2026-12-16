part of '../attributes.dart';

final class HtmlAriaColSpan extends HtmlAttributeValue {
  HtmlAriaColSpan(int value) : super._(_htmlNumber(value, min: 1));
  HtmlAriaColSpan.number(int value) : this(value);
}
