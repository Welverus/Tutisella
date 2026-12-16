part of '../decoration.dart';

final class SpeakAs extends PageDecorationValue {
  const SpeakAs._(super.value) : super._();
  static const normal = SpeakAs._('normal');
  static const spellOut = SpeakAs._('spell-out');
  static const digits = SpeakAs._('digits');
  static const literalPunctuation = SpeakAs._('literal-punctuation');
  static const noPunctuation = SpeakAs._('no-punctuation');
  static const inherit = SpeakAs._('inherit');
  static const initial = SpeakAs._('initial');
  static const unset = SpeakAs._('unset');
  static const revert = SpeakAs._('revert');
  static const revertLayer = SpeakAs._('revert-layer');
}
