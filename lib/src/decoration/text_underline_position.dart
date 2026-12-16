part of '../decoration.dart';

final class TextUnderlinePosition extends PageDecorationValue {
  const TextUnderlinePosition._(super.value) : super._();
  static const auto = TextUnderlinePosition._('auto');
  static const fromFont = TextUnderlinePosition._('from-font');
  static const under = TextUnderlinePosition._('under');
  static const left = TextUnderlinePosition._('left');
  static const right = TextUnderlinePosition._('right');
  static const inherit = TextUnderlinePosition._('inherit');
  static const initial = TextUnderlinePosition._('initial');
  static const unset = TextUnderlinePosition._('unset');
  static const revert = TextUnderlinePosition._('revert');
  static const revertLayer = TextUnderlinePosition._('revert-layer');
}
