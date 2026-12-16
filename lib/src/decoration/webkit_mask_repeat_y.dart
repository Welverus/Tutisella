part of '../decoration.dart';

final class WebkitMaskRepeatY extends PageDecorationValue {
  const WebkitMaskRepeatY._(super.value) : super._();
  static const repeat = WebkitMaskRepeatY._('repeat');
  static const noRepeat = WebkitMaskRepeatY._('no-repeat');
  static const space = WebkitMaskRepeatY._('space');
  static const round = WebkitMaskRepeatY._('round');
  static const inherit = WebkitMaskRepeatY._('inherit');
  static const initial = WebkitMaskRepeatY._('initial');
  static const unset = WebkitMaskRepeatY._('unset');
  static const revert = WebkitMaskRepeatY._('revert');
  static const revertLayer = WebkitMaskRepeatY._('revert-layer');
}
