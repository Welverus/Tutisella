part of '../attributes.dart';

final class HtmlAriaValueNow extends HtmlAttributeValue {
  HtmlAriaValueNow(num value) : super._(_htmlNumber(value));
  HtmlAriaValueNow.number(num value) : this(value);
}
