part of '../decoration.dart';

final class BorderImageSource extends PageDecorationValue {
  const BorderImageSource._(super.value) : super._();
  static const none = BorderImageSource._('none');
  static const inherit = BorderImageSource._('inherit');
  static const initial = BorderImageSource._('initial');
  static const unset = BorderImageSource._('unset');
  static const revert = BorderImageSource._('revert');
  static const revertLayer = BorderImageSource._('revert-layer');

  factory BorderImageSource.url(String url) =>
      BorderImageSource._(_cssUrl(url));
}
