part of '../decoration.dart';

final class BorderImageRepeat extends PageDecorationValue {
  const BorderImageRepeat._(super.value) : super._();
  static const stretch = BorderImageRepeat._('stretch');
  static const repeat = BorderImageRepeat._('repeat');
  static const round = BorderImageRepeat._('round');
  static const space = BorderImageRepeat._('space');
  static const inherit = BorderImageRepeat._('inherit');
  static const initial = BorderImageRepeat._('initial');
  static const unset = BorderImageRepeat._('unset');
  static const revert = BorderImageRepeat._('revert');
  static const revertLayer = BorderImageRepeat._('revert-layer');
}
