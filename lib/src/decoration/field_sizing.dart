part of '../decoration.dart';

final class FieldSizing extends PageDecorationValue {
  const FieldSizing._(super.value) : super._();
  static const content = FieldSizing._('content');
  static const fixed = FieldSizing._('fixed');
  static const inherit = FieldSizing._('inherit');
  static const initial = FieldSizing._('initial');
  static const unset = FieldSizing._('unset');
  static const revert = FieldSizing._('revert');
  static const revertLayer = FieldSizing._('revert-layer');
}
