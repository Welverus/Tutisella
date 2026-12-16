part of '../decoration.dart';

final class TextBoxTrim extends PageDecorationValue {
  const TextBoxTrim._(super.value) : super._();
  static const none = TextBoxTrim._('none');
  static const trimStart = TextBoxTrim._('trim-start');
  static const trimEnd = TextBoxTrim._('trim-end');
  static const trimBoth = TextBoxTrim._('trim-both');
  static const inherit = TextBoxTrim._('inherit');
  static const initial = TextBoxTrim._('initial');
  static const unset = TextBoxTrim._('unset');
  static const revert = TextBoxTrim._('revert');
  static const revertLayer = TextBoxTrim._('revert-layer');
}
