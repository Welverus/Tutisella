part of '../attributes.dart';

final class HtmlAriaPosInSet extends HtmlAttributeValue {
  HtmlAriaPosInSet(int value) : super._(_htmlNumber(value, min: 1));
  HtmlAriaPosInSet.number(int value) : this(value);
}
