part of '../decoration.dart';

final class FontVariantCaps extends PageDecorationValue {
  const FontVariantCaps._(super.value) : super._();
  static const normal = FontVariantCaps._('normal');
  static const smallCaps = FontVariantCaps._('small-caps');
  static const allSmallCaps = FontVariantCaps._('all-small-caps');
  static const petiteCaps = FontVariantCaps._('petite-caps');
  static const allPetiteCaps = FontVariantCaps._('all-petite-caps');
  static const unicase = FontVariantCaps._('unicase');
  static const titlingCaps = FontVariantCaps._('titling-caps');
  static const inherit = FontVariantCaps._('inherit');
  static const initial = FontVariantCaps._('initial');
  static const unset = FontVariantCaps._('unset');
  static const revert = FontVariantCaps._('revert');
  static const revertLayer = FontVariantCaps._('revert-layer');
}
