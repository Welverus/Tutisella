part of '../decoration.dart';

final class MaskBorderSource extends PageDecorationValue {
  const MaskBorderSource._(super.value) : super._();
  static const none = MaskBorderSource._('none');
  static const inherit = MaskBorderSource._('inherit');
  static const initial = MaskBorderSource._('initial');
  static const unset = MaskBorderSource._('unset');
  static const revert = MaskBorderSource._('revert');
  static const revertLayer = MaskBorderSource._('revert-layer');

  factory MaskBorderSource.url(String url) => MaskBorderSource._(_cssUrl(url));
}
