part of '../decoration.dart';

final class TextWrapStyle extends PageDecorationValue {
  const TextWrapStyle._(super.value) : super._();
  static const auto = TextWrapStyle._('auto');
  static const balance = TextWrapStyle._('balance');
  static const stable = TextWrapStyle._('stable');
  static const pretty = TextWrapStyle._('pretty');
  static const inherit = TextWrapStyle._('inherit');
  static const initial = TextWrapStyle._('initial');
  static const unset = TextWrapStyle._('unset');
  static const revert = TextWrapStyle._('revert');
  static const revertLayer = TextWrapStyle._('revert-layer');
}
