part of '../decoration.dart';

final class TransformStyle extends PageDecorationValue {
  const TransformStyle._(super.value) : super._();
  static const flat = TransformStyle._('flat');
  static const preserve3d = TransformStyle._('preserve-3d');
  static const inherit = TransformStyle._('inherit');
  static const initial = TransformStyle._('initial');
  static const unset = TransformStyle._('unset');
  static const revert = TransformStyle._('revert');
  static const revertLayer = TransformStyle._('revert-layer');
}
