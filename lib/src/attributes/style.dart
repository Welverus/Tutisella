part of '../attributes.dart';

final class HtmlStyle extends HtmlAttributeValue {
  HtmlStyle(this.decoration) : super._(decoration.toStyle());
  final Decoration decoration;
}
