part of '../decoration.dart';

final class FontVariantPosition extends PageDecorationValue {
  const FontVariantPosition._(super.value) : super._();
  static const normal = FontVariantPosition._('normal');
  static const sub = FontVariantPosition._('sub');
  static const superValue = FontVariantPosition._('super');
  static const inherit = FontVariantPosition._('inherit');
  static const initial = FontVariantPosition._('initial');
  static const unset = FontVariantPosition._('unset');
  static const revert = FontVariantPosition._('revert');
  static const revertLayer = FontVariantPosition._('revert-layer');
}
