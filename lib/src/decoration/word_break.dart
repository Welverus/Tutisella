part of '../decoration.dart';

final class WordBreak extends PageDecorationValue {
  const WordBreak._(super.value) : super._();
  static const normal = WordBreak._('normal');
  static const breakAll = WordBreak._('break-all');
  static const keepAll = WordBreak._('keep-all');
  static const breakWord = WordBreak._('break-word');
  static const autoPhrase = WordBreak._('auto-phrase');
  static const inherit = WordBreak._('inherit');
  static const initial = WordBreak._('initial');
  static const unset = WordBreak._('unset');
  static const revert = WordBreak._('revert');
  static const revertLayer = WordBreak._('revert-layer');
}
