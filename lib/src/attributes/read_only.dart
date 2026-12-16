part of '../attributes.dart';

final class HtmlReadOnly extends HtmlAttributeValue {
  const HtmlReadOnly(bool super.value) : super._();
  static const yes = HtmlReadOnly(true);
  static const no = HtmlReadOnly(false);
}
