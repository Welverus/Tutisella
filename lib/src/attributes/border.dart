part of '../attributes.dart';

final class HtmlBorder extends HtmlAttributeValue {
  HtmlBorder(int value) : super._(_htmlNumber(value, min: 0));
  HtmlBorder.number(int value) : this(value);
}
