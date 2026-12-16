part of '../decoration.dart';

final class WebkitMaskBoxImage extends PageDecorationValue {
  const WebkitMaskBoxImage._(super.value) : super._();
  static const none = WebkitMaskBoxImage._('none');
  static const inherit = WebkitMaskBoxImage._('inherit');
  static const initial = WebkitMaskBoxImage._('initial');
  static const unset = WebkitMaskBoxImage._('unset');
  static const revert = WebkitMaskBoxImage._('revert');
  static const revertLayer = WebkitMaskBoxImage._('revert-layer');

  factory WebkitMaskBoxImage.url(String url) =>
      WebkitMaskBoxImage._(_cssUrl(url));
}
