part of '../decoration.dart';

final class WordWrap extends PageDecorationValue {
  const WordWrap._(super.value) : super._();
  static const normal = WordWrap._('normal');
  static const breakWord = WordWrap._('break-word');
  static const inherit = WordWrap._('inherit');
  static const initial = WordWrap._('initial');
  static const unset = WordWrap._('unset');
  static const revert = WordWrap._('revert');
  static const revertLayer = WordWrap._('revert-layer');
}
