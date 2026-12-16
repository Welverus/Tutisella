part of '../decoration.dart';

final class BackgroundRepeatY extends PageDecorationValue {
  const BackgroundRepeatY._(super.value) : super._();
  static const repeat = BackgroundRepeatY._('repeat');
  static const noRepeat = BackgroundRepeatY._('no-repeat');
  static const space = BackgroundRepeatY._('space');
  static const round = BackgroundRepeatY._('round');
  static const inherit = BackgroundRepeatY._('inherit');
  static const initial = BackgroundRepeatY._('initial');
  static const unset = BackgroundRepeatY._('unset');
  static const revert = BackgroundRepeatY._('revert');
  static const revertLayer = BackgroundRepeatY._('revert-layer');
}
