part of '../decoration.dart';

final class GridTemplate extends PageDecorationValue {
  const GridTemplate._(super.value) : super._();
  static const none = GridTemplate._('none');
  static const inherit = GridTemplate._('inherit');
  static const initial = GridTemplate._('initial');
  static const unset = GridTemplate._('unset');
  static const revert = GridTemplate._('revert');
  static const revertLayer = GridTemplate._('revert-layer');
}
