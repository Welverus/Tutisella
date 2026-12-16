part of '../decoration.dart';

final class TextAlign extends PageDecorationValue {
  const TextAlign._(super.value) : super._();
  static const start = TextAlign._('start');
  static const end = TextAlign._('end');
  static const left = TextAlign._('left');
  static const right = TextAlign._('right');
  static const center = TextAlign._('center');
  static const justify = TextAlign._('justify');
  static const matchParent = TextAlign._('match-parent');
  static const inherit = TextAlign._('inherit');
  static const initial = TextAlign._('initial');
  static const unset = TextAlign._('unset');
  static const revert = TextAlign._('revert');
  static const revertLayer = TextAlign._('revert-layer');
}
