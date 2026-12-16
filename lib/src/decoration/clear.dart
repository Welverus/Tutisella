part of '../decoration.dart';

final class Clear extends PageDecorationValue {
  const Clear._(super.value) : super._();
  static const none = Clear._('none');
  static const left = Clear._('left');
  static const right = Clear._('right');
  static const both = Clear._('both');
  static const inlineStart = Clear._('inline-start');
  static const inlineEnd = Clear._('inline-end');
  static const inherit = Clear._('inherit');
  static const initial = Clear._('initial');
  static const unset = Clear._('unset');
  static const revert = Clear._('revert');
  static const revertLayer = Clear._('revert-layer');
}
