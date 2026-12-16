part of '../decoration.dart';

final class TextEmphasisPosition extends PageDecorationValue {
  const TextEmphasisPosition._(super.value) : super._();
  static const auto = TextEmphasisPosition._('auto');
  static const over = TextEmphasisPosition._('over');
  static const under = TextEmphasisPosition._('under');
  static const inherit = TextEmphasisPosition._('inherit');
  static const initial = TextEmphasisPosition._('initial');
  static const unset = TextEmphasisPosition._('unset');
  static const revert = TextEmphasisPosition._('revert');
  static const revertLayer = TextEmphasisPosition._('revert-layer');
}
