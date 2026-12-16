part of '../decoration.dart';

final class EmptyCells extends PageDecorationValue {
  const EmptyCells._(super.value) : super._();
  static const show = EmptyCells._('show');
  static const hide = EmptyCells._('hide');
  static const inherit = EmptyCells._('inherit');
  static const initial = EmptyCells._('initial');
  static const unset = EmptyCells._('unset');
  static const revert = EmptyCells._('revert');
  static const revertLayer = EmptyCells._('revert-layer');
}
