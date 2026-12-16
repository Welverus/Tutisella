part of '../attributes.dart';

final class HtmlSize extends HtmlAttributeValue {
  HtmlSize(int value) : super._(_htmlNumber(value, min: 1));
  HtmlSize.number(int value) : this(value);
}
