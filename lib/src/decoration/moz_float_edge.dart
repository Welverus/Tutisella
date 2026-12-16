part of '../decoration.dart';

final class MozFloatEdge extends PageDecorationValue {
  const MozFloatEdge._(super.value) : super._();
  static const borderBox = MozFloatEdge._('border-box');
  static const contentBox = MozFloatEdge._('content-box');
  static const marginBox = MozFloatEdge._('margin-box');
  static const paddingBox = MozFloatEdge._('padding-box');
  static const inherit = MozFloatEdge._('inherit');
  static const initial = MozFloatEdge._('initial');
  static const unset = MozFloatEdge._('unset');
  static const revert = MozFloatEdge._('revert');
  static const revertLayer = MozFloatEdge._('revert-layer');
}
