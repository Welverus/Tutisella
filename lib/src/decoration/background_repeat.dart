part of '../decoration.dart';

final class BackgroundRepeat extends PageDecorationValue {
  const BackgroundRepeat._(super.value) : super._();
  static const repeatX = BackgroundRepeat._('repeat-x');
  static const repeatY = BackgroundRepeat._('repeat-y');
  static const repeat = BackgroundRepeat._('repeat');
  static const space = BackgroundRepeat._('space');
  static const round = BackgroundRepeat._('round');
  static const noRepeat = BackgroundRepeat._('no-repeat');
  static const repeatNoRepeat = BackgroundRepeat._('repeat no-repeat');
  static const noRepeatRepeat = BackgroundRepeat._('no-repeat repeat');
  static const inherit = BackgroundRepeat._('inherit');
  static const initial = BackgroundRepeat._('initial');
  static const unset = BackgroundRepeat._('unset');
  static const revert = BackgroundRepeat._('revert');
  static const revertLayer = BackgroundRepeat._('revert-layer');
}
