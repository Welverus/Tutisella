part of '../decoration.dart';

final class BorderCollapse extends PageDecorationValue {
  const BorderCollapse._(super.value) : super._();
  static const separate = BorderCollapse._('separate');
  static const collapse = BorderCollapse._('collapse');
  static const inherit = BorderCollapse._('inherit');
  static const initial = BorderCollapse._('initial');
  static const unset = BorderCollapse._('unset');
  static const revert = BorderCollapse._('revert');
  static const revertLayer = BorderCollapse._('revert-layer');
}
