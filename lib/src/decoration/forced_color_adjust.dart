part of '../decoration.dart';

final class ForcedColorAdjust extends PageDecorationValue {
  const ForcedColorAdjust._(super.value) : super._();
  static const auto = ForcedColorAdjust._('auto');
  static const none = ForcedColorAdjust._('none');
  static const preserveParentColor = ForcedColorAdjust._(
    'preserve-parent-color',
  );
  static const inherit = ForcedColorAdjust._('inherit');
  static const initial = ForcedColorAdjust._('initial');
  static const unset = ForcedColorAdjust._('unset');
  static const revert = ForcedColorAdjust._('revert');
  static const revertLayer = ForcedColorAdjust._('revert-layer');
}
