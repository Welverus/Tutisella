part of '../attributes.dart';

final class HtmlLeftMargin extends HtmlAttributeValue {
  HtmlLeftMargin(int value) : super._(_htmlNumber(value, min: 0));
  HtmlLeftMargin.number(int value) : this(value);
}
