part of '../decoration.dart';

final class BoxLines extends PageDecorationValue {
  const BoxLines._(super.value) : super._();
  static const single = BoxLines._('single');
  static const multiple = BoxLines._('multiple');
  static const inherit = BoxLines._('inherit');
  static const initial = BoxLines._('initial');
  static const unset = BoxLines._('unset');
  static const revert = BoxLines._('revert');
  static const revertLayer = BoxLines._('revert-layer');
}
