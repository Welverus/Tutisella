part of '../attributes.dart';

final class HtmlDisableRemotePlayback extends HtmlAttributeValue {
  const HtmlDisableRemotePlayback(bool super.value) : super._();
  static const yes = HtmlDisableRemotePlayback(true);
  static const no = HtmlDisableRemotePlayback(false);
}
