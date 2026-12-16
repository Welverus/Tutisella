part of '../attributes.dart';

final class HtmlMinLength extends HtmlAttributeValue {
  HtmlMinLength(int value) : super._(_htmlNumber(value, min: 0));
  HtmlMinLength.number(int value) : this(value);
}
