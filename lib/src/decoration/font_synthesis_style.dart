part of '../decoration.dart';

final class FontSynthesisStyle extends PageDecorationValue {
  const FontSynthesisStyle._(super.value) : super._();
  static const auto = FontSynthesisStyle._('auto');
  static const none = FontSynthesisStyle._('none');
  static const inherit = FontSynthesisStyle._('inherit');
  static const initial = FontSynthesisStyle._('initial');
  static const unset = FontSynthesisStyle._('unset');
  static const revert = FontSynthesisStyle._('revert');
  static const revertLayer = FontSynthesisStyle._('revert-layer');
}
