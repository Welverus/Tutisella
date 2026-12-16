part of '../decoration.dart';

final class FontSynthesisPosition extends PageDecorationValue {
  const FontSynthesisPosition._(super.value) : super._();
  static const auto = FontSynthesisPosition._('auto');
  static const none = FontSynthesisPosition._('none');
  static const inherit = FontSynthesisPosition._('inherit');
  static const initial = FontSynthesisPosition._('initial');
  static const unset = FontSynthesisPosition._('unset');
  static const revert = FontSynthesisPosition._('revert');
  static const revertLayer = FontSynthesisPosition._('revert-layer');
}
