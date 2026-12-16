part of '../decoration.dart';

final class BoxSizing extends PageDecorationValue {
  const BoxSizing._(super.value) : super._();
  static const contentBox = BoxSizing._('content-box');
  static const borderBox = BoxSizing._('border-box');
  static const inherit = BoxSizing._('inherit');
  static const initial = BoxSizing._('initial');
  static const unset = BoxSizing._('unset');
  static const revert = BoxSizing._('revert');
  static const revertLayer = BoxSizing._('revert-layer');
}
