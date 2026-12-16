part of '../attributes.dart';

final class HtmlControlsList extends HtmlAttributeValue {
  const HtmlControlsList._(super.value) : super._();
  static const nodownload = HtmlControlsList._("nodownload");
  static const nofullscreen = HtmlControlsList._("nofullscreen");
  static const noremoteplayback = HtmlControlsList._("noremoteplayback");
  factory HtmlControlsList.combine(List<HtmlControlsList> values) =>
      HtmlControlsList._(
        values.map((value) => value.value.toString()).join(" "),
      );
}
