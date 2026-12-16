part of '../decoration.dart';

final class TextEmphasisStyle extends PageDecorationValue {
  const TextEmphasisStyle._(super.value) : super._();
  static const none = TextEmphasisStyle._('none');
  static const filled = TextEmphasisStyle._('filled');
  static const open = TextEmphasisStyle._('open');
  static const dot = TextEmphasisStyle._('dot');
  static const circle = TextEmphasisStyle._('circle');
  static const doubleCircle = TextEmphasisStyle._('double-circle');
  static const triangle = TextEmphasisStyle._('triangle');
  static const sesame = TextEmphasisStyle._('sesame');
  static const inherit = TextEmphasisStyle._('inherit');
  static const initial = TextEmphasisStyle._('initial');
  static const unset = TextEmphasisStyle._('unset');
  static const revert = TextEmphasisStyle._('revert');
  static const revertLayer = TextEmphasisStyle._('revert-layer');
}
