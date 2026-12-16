part of '../decoration.dart';

final class TextJustify extends PageDecorationValue {
  const TextJustify._(super.value) : super._();
  static const auto = TextJustify._('auto');
  static const interCharacter = TextJustify._('inter-character');
  static const interWord = TextJustify._('inter-word');
  static const none = TextJustify._('none');
  static const inherit = TextJustify._('inherit');
  static const initial = TextJustify._('initial');
  static const unset = TextJustify._('unset');
  static const revert = TextJustify._('revert');
  static const revertLayer = TextJustify._('revert-layer');
}
