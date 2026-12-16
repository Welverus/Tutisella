part of '../decoration.dart';

final class BoxOrient extends PageDecorationValue {
  const BoxOrient._(super.value) : super._();
  static const horizontal = BoxOrient._('horizontal');
  static const vertical = BoxOrient._('vertical');
  static const inlineAxis = BoxOrient._('inline-axis');
  static const blockAxis = BoxOrient._('block-axis');
  static const inherit = BoxOrient._('inherit');
  static const initial = BoxOrient._('initial');
  static const unset = BoxOrient._('unset');
  static const revert = BoxOrient._('revert');
  static const revertLayer = BoxOrient._('revert-layer');
}
