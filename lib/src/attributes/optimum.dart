part of '../attributes.dart';

final class HtmlOptimum extends HtmlAttributeValue {
  HtmlOptimum(num value) : super._(_htmlNumber(value));
  HtmlOptimum.number(num value) : this(value);
}
