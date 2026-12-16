part of '../attributes.dart';

final class HtmlDisablePictureInPicture extends HtmlAttributeValue {
  const HtmlDisablePictureInPicture(bool super.value) : super._();
  static const yes = HtmlDisablePictureInPicture(true);
  static const no = HtmlDisablePictureInPicture(false);
}
