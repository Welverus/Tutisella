part of '../attributes.dart';

final class HtmlRowSpan extends HtmlAttributeValue {
  HtmlRowSpan(int value) : super._(_htmlNumber(value, min: 0));
  HtmlRowSpan.number(int value) : this(value);
}
