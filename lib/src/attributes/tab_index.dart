part of '../attributes.dart';

final class HtmlTabIndex extends HtmlAttributeValue {
  HtmlTabIndex(int value) : super._(_htmlNumber(value));
  HtmlTabIndex.number(int value) : this(value);
}
