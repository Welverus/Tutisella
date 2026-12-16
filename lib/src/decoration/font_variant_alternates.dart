part of '../decoration.dart';

final class FontVariantAlternates extends PageDecorationValue {
  const FontVariantAlternates._(super.value) : super._();
  static const normal = FontVariantAlternates._('normal');
  static const historicalForms = FontVariantAlternates._('historical-forms');
  static const inherit = FontVariantAlternates._('inherit');
  static const initial = FontVariantAlternates._('initial');
  static const unset = FontVariantAlternates._('unset');
  static const revert = FontVariantAlternates._('revert');
  static const revertLayer = FontVariantAlternates._('revert-layer');
}
