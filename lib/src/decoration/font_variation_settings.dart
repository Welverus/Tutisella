part of '../decoration.dart';

final class FontVariationSettings extends PageDecorationValue {
  const FontVariationSettings._(super.value) : super._();
  static const normal = FontVariationSettings._('normal');
  static const inherit = FontVariationSettings._('inherit');
  static const initial = FontVariationSettings._('initial');
  static const unset = FontVariationSettings._('unset');
  static const revert = FontVariationSettings._('revert');
  static const revertLayer = FontVariationSettings._('revert-layer');
}
