part of '../attributes.dart';

final class HtmlLow extends HtmlAttributeValue {
  HtmlLow(num value) : super._(_htmlNumber(value));
  HtmlLow.number(num value) : this(value);
}
