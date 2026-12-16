part of '../decoration.dart';

final class OverflowWrap extends PageDecorationValue {
  const OverflowWrap._(super.value) : super._();
  static const normal = OverflowWrap._('normal');
  static const breakWord = OverflowWrap._('break-word');
  static const anywhere = OverflowWrap._('anywhere');
  static const inherit = OverflowWrap._('inherit');
  static const initial = OverflowWrap._('initial');
  static const unset = OverflowWrap._('unset');
  static const revert = OverflowWrap._('revert');
  static const revertLayer = OverflowWrap._('revert-layer');
}
