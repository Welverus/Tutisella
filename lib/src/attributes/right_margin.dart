part of '../attributes.dart';

final class HtmlRightMargin extends HtmlAttributeValue {
  HtmlRightMargin(int value) : super._(_htmlNumber(value, min: 0));
  HtmlRightMargin.number(int value) : this(value);
}
