part of '../decoration.dart';

final class BackgroundOrigin extends PageDecorationValue {
  const BackgroundOrigin._(super.value) : super._();
  static const contentBox = BackgroundOrigin._('content-box');
  static const paddingBox = BackgroundOrigin._('padding-box');
  static const borderBox = BackgroundOrigin._('border-box');
  static const inherit = BackgroundOrigin._('inherit');
  static const initial = BackgroundOrigin._('initial');
  static const unset = BackgroundOrigin._('unset');
  static const revert = BackgroundOrigin._('revert');
  static const revertLayer = BackgroundOrigin._('revert-layer');
}
