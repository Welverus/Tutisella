part of '../attributes.dart';

final class HtmlSpan extends HtmlAttributeValue {
  HtmlSpan(int value) : super._(_htmlNumber(value, min: 1));
  HtmlSpan.number(int value) : this(value);
}
