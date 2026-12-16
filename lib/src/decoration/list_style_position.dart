part of '../decoration.dart';

final class ListStylePosition extends PageDecorationValue {
  const ListStylePosition._(super.value) : super._();
  static const inside = ListStylePosition._('inside');
  static const outside = ListStylePosition._('outside');
  static const inherit = ListStylePosition._('inherit');
  static const initial = ListStylePosition._('initial');
  static const unset = ListStylePosition._('unset');
  static const revert = ListStylePosition._('revert');
  static const revertLayer = ListStylePosition._('revert-layer');
}
