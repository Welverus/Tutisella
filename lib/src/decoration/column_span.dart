part of '../decoration.dart';

final class ColumnSpan extends PageDecorationValue {
  const ColumnSpan._(super.value) : super._();
  static const none = ColumnSpan._('none');
  static const all = ColumnSpan._('all');
  static const inherit = ColumnSpan._('inherit');
  static const initial = ColumnSpan._('initial');
  static const unset = ColumnSpan._('unset');
  static const revert = ColumnSpan._('revert');
  static const revertLayer = ColumnSpan._('revert-layer');
}
