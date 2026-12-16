part of '../decoration.dart';

final class GridAutoFlow extends PageDecorationValue {
  const GridAutoFlow._(super.value) : super._();
  static const row = GridAutoFlow._('row');
  static const column = GridAutoFlow._('column');
  static const dense = GridAutoFlow._('dense');
  static const rowDense = GridAutoFlow._('row dense');
  static const columnDense = GridAutoFlow._('column dense');
  static const inherit = GridAutoFlow._('inherit');
  static const initial = GridAutoFlow._('initial');
  static const unset = GridAutoFlow._('unset');
  static const revert = GridAutoFlow._('revert');
  static const revertLayer = GridAutoFlow._('revert-layer');
}
