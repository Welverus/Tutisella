part of '../decoration.dart';

final class WebkitMaskRepeatX extends PageDecorationValue {
  const WebkitMaskRepeatX._(super.value) : super._();
  static const repeat = WebkitMaskRepeatX._('repeat');
  static const noRepeat = WebkitMaskRepeatX._('no-repeat');
  static const space = WebkitMaskRepeatX._('space');
  static const round = WebkitMaskRepeatX._('round');
  static const inherit = WebkitMaskRepeatX._('inherit');
  static const initial = WebkitMaskRepeatX._('initial');
  static const unset = WebkitMaskRepeatX._('unset');
  static const revert = WebkitMaskRepeatX._('revert');
  static const revertLayer = WebkitMaskRepeatX._('revert-layer');
}
