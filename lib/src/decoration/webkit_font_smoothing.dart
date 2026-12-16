part of '../decoration.dart';

final class WebkitFontSmoothing extends PageDecorationValue {
  const WebkitFontSmoothing._(super.value) : super._();
  static const auto = WebkitFontSmoothing._('auto');
  static const none = WebkitFontSmoothing._('none');
  static const antialiased = WebkitFontSmoothing._('antialiased');
  static const subpixelAntialiased = WebkitFontSmoothing._(
    'subpixel-antialiased',
  );
  static const inherit = WebkitFontSmoothing._('inherit');
  static const initial = WebkitFontSmoothing._('initial');
  static const unset = WebkitFontSmoothing._('unset');
  static const revert = WebkitFontSmoothing._('revert');
  static const revertLayer = WebkitFontSmoothing._('revert-layer');
}
