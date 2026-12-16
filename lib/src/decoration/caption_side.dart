part of '../decoration.dart';

final class CaptionSide extends PageDecorationValue {
  const CaptionSide._(super.value) : super._();
  static const top = CaptionSide._('top');
  static const bottom = CaptionSide._('bottom');
  static const inherit = CaptionSide._('inherit');
  static const initial = CaptionSide._('initial');
  static const unset = CaptionSide._('unset');
  static const revert = CaptionSide._('revert');
  static const revertLayer = CaptionSide._('revert-layer');
}
