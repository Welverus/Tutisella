part of '../attributes.dart';

final class HtmlTopMargin extends HtmlAttributeValue {
  HtmlTopMargin(int value) : super._(_htmlNumber(value, min: 0));
  HtmlTopMargin.number(int value) : this(value);
}
