part of '../decoration.dart';

final class FontSizeAdjust extends PageDecorationValue {
  const FontSizeAdjust._(super.value) : super._();
  static const none = FontSizeAdjust._('none');
  static const fromFont = FontSizeAdjust._('from-font');
  static const inherit = FontSizeAdjust._('inherit');
  static const initial = FontSizeAdjust._('initial');
  static const unset = FontSizeAdjust._('unset');
  static const revert = FontSizeAdjust._('revert');
  static const revertLayer = FontSizeAdjust._('revert-layer');

  factory FontSizeAdjust.number(num value) =>
      FontSizeAdjust._(_cssNumber(value));
}
