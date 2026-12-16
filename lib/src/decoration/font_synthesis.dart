part of '../decoration.dart';

final class FontSynthesis extends PageDecorationValue {
  const FontSynthesis._(super.value) : super._();
  static const none = FontSynthesis._('none');
  static const weight = FontSynthesis._('weight');
  static const style = FontSynthesis._('style');
  static const smallCaps = FontSynthesis._('small-caps');
  static const position = FontSynthesis._('position');
  static const inherit = FontSynthesis._('inherit');
  static const initial = FontSynthesis._('initial');
  static const unset = FontSynthesis._('unset');
  static const revert = FontSynthesis._('revert');
  static const revertLayer = FontSynthesis._('revert-layer');
}
