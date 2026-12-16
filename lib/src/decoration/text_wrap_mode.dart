part of '../decoration.dart';

final class TextWrapMode extends PageDecorationValue {
  const TextWrapMode._(super.value) : super._();
  static const wrap = TextWrapMode._('wrap');
  static const nowrap = TextWrapMode._('nowrap');
  static const inherit = TextWrapMode._('inherit');
  static const initial = TextWrapMode._('initial');
  static const unset = TextWrapMode._('unset');
  static const revert = TextWrapMode._('revert');
  static const revertLayer = TextWrapMode._('revert-layer');
}
