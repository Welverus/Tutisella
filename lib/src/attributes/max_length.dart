part of '../attributes.dart';

final class HtmlMaxLength extends HtmlAttributeValue {
  HtmlMaxLength(int value) : super._(_htmlNumber(value, min: 0));
  HtmlMaxLength.number(int value) : this(value);
}
