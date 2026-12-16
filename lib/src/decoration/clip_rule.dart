part of '../decoration.dart';

final class ClipRule extends PageDecorationValue {
  const ClipRule._(super.value) : super._();
  static const nonzero = ClipRule._('nonzero');
  static const evenodd = ClipRule._('evenodd');
  static const inherit = ClipRule._('inherit');
  static const initial = ClipRule._('initial');
  static const unset = ClipRule._('unset');
  static const revert = ClipRule._('revert');
  static const revertLayer = ClipRule._('revert-layer');
}
