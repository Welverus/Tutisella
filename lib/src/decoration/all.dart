part of '../decoration.dart';

final class All extends PageDecorationValue {
  const All._(super.value) : super._();
  static const initial = All._('initial');
  static const inherit = All._('inherit');
  static const unset = All._('unset');
  static const revert = All._('revert');
  static const revertLayer = All._('revert-layer');
}
