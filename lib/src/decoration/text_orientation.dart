part of '../decoration.dart';

final class TextOrientation extends PageDecorationValue {
  const TextOrientation._(super.value) : super._();
  static const mixed = TextOrientation._('mixed');
  static const upright = TextOrientation._('upright');
  static const sideways = TextOrientation._('sideways');
  static const inherit = TextOrientation._('inherit');
  static const initial = TextOrientation._('initial');
  static const unset = TextOrientation._('unset');
  static const revert = TextOrientation._('revert');
  static const revertLayer = TextOrientation._('revert-layer');
}
