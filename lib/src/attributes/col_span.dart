part of '../attributes.dart';

final class HtmlColSpan extends HtmlAttributeValue {
  HtmlColSpan(int value) : super._(_htmlNumber(value, min: 1));
  HtmlColSpan.number(int value) : this(value);
}
