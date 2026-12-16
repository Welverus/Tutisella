part of '../decoration.dart';

final class BackfaceVisibility extends PageDecorationValue {
  const BackfaceVisibility._(super.value) : super._();
  static const visible = BackfaceVisibility._('visible');
  static const hidden = BackfaceVisibility._('hidden');
  static const inherit = BackfaceVisibility._('inherit');
  static const initial = BackfaceVisibility._('initial');
  static const unset = BackfaceVisibility._('unset');
  static const revert = BackfaceVisibility._('revert');
  static const revertLayer = BackfaceVisibility._('revert-layer');
}
