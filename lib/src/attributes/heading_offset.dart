part of '../attributes.dart';

final class HtmlHeadingOffset extends HtmlAttributeValue {
  HtmlHeadingOffset(int value) : super._(_htmlNumber(value, min: 0, max: 8));
  HtmlHeadingOffset.number(int value) : this(value);
}
