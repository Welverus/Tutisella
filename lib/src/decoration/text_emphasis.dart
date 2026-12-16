part of '../decoration.dart';

final class TextEmphasis extends PageDecorationValue {
  const TextEmphasis._(super.value) : super._();
  static const none = TextEmphasis._('none');
  static const filled = TextEmphasis._('filled');
  static const open = TextEmphasis._('open');
  static const dot = TextEmphasis._('dot');
  static const circle = TextEmphasis._('circle');
  static const doubleCircle = TextEmphasis._('double-circle');
  static const triangle = TextEmphasis._('triangle');
  static const sesame = TextEmphasis._('sesame');
  static const inherit = TextEmphasis._('inherit');
  static const initial = TextEmphasis._('initial');
  static const unset = TextEmphasis._('unset');
  static const revert = TextEmphasis._('revert');
  static const revertLayer = TextEmphasis._('revert-layer');
}
