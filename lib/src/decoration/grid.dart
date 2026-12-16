part of '../decoration.dart';

final class Grid extends PageDecorationValue {
  const Grid._(super.value) : super._();
  static const none = Grid._('none');
  static const inherit = Grid._('inherit');
  static const initial = Grid._('initial');
  static const unset = Grid._('unset');
  static const revert = Grid._('revert');
  static const revertLayer = Grid._('revert-layer');
}
