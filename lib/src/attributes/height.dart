part of '../attributes.dart';

final class HtmlHeight extends HtmlAttributeValue {
  HtmlHeight(int value) : super._(_htmlNumber(value, min: 0));
  HtmlHeight.number(int value) : this(value);
}
