part of '../decoration.dart';

final class TextDecorationLine extends PageDecorationValue {
  const TextDecorationLine._(super.value) : super._();
  static const none = TextDecorationLine._('none');
  static const underline = TextDecorationLine._('underline');
  static const overline = TextDecorationLine._('overline');
  static const lineThrough = TextDecorationLine._('line-through');
  static const blink = TextDecorationLine._('blink');
  static const spellingError = TextDecorationLine._('spelling-error');
  static const grammarError = TextDecorationLine._('grammar-error');
  static const underlineOverline = TextDecorationLine._('underline overline');
  static const inherit = TextDecorationLine._('inherit');
  static const initial = TextDecorationLine._('initial');
  static const unset = TextDecorationLine._('unset');
  static const revert = TextDecorationLine._('revert');
  static const revertLayer = TextDecorationLine._('revert-layer');
}
