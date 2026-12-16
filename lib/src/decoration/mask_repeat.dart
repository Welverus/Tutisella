part of '../decoration.dart';

final class MaskRepeat extends PageDecorationValue {
  const MaskRepeat._(super.value) : super._();
  static const repeatX = MaskRepeat._('repeat-x');
  static const repeatY = MaskRepeat._('repeat-y');
  static const repeat = MaskRepeat._('repeat');
  static const space = MaskRepeat._('space');
  static const round = MaskRepeat._('round');
  static const noRepeat = MaskRepeat._('no-repeat');
  static const repeatNoRepeat = MaskRepeat._('repeat no-repeat');
  static const noRepeatRepeat = MaskRepeat._('no-repeat repeat');
  static const inherit = MaskRepeat._('inherit');
  static const initial = MaskRepeat._('initial');
  static const unset = MaskRepeat._('unset');
  static const revert = MaskRepeat._('revert');
  static const revertLayer = MaskRepeat._('revert-layer');
}
