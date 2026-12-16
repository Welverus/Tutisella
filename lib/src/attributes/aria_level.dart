part of '../attributes.dart';

final class HtmlAriaLevel extends HtmlAttributeValue {
  HtmlAriaLevel(int value) : super._(_htmlNumber(value, min: 1));
  HtmlAriaLevel.number(int value) : this(value);
}
