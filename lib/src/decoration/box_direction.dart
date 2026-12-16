part of '../decoration.dart';

final class BoxDirection extends PageDecorationValue {
  const BoxDirection._(super.value) : super._();
  static const normal = BoxDirection._('normal');
  static const reverse = BoxDirection._('reverse');
  static const inherit = BoxDirection._('inherit');
  static const initial = BoxDirection._('initial');
  static const unset = BoxDirection._('unset');
  static const revert = BoxDirection._('revert');
  static const revertLayer = BoxDirection._('revert-layer');
}
