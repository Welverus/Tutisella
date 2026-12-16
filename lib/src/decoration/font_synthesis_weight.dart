part of '../decoration.dart';

final class FontSynthesisWeight extends PageDecorationValue {
  const FontSynthesisWeight._(super.value) : super._();
  static const auto = FontSynthesisWeight._('auto');
  static const none = FontSynthesisWeight._('none');
  static const inherit = FontSynthesisWeight._('inherit');
  static const initial = FontSynthesisWeight._('initial');
  static const unset = FontSynthesisWeight._('unset');
  static const revert = FontSynthesisWeight._('revert');
  static const revertLayer = FontSynthesisWeight._('revert-layer');
}
