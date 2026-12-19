part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `font-variant-numeric` style property.
///
/// [🇹🇷] `font-variant-numeric` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `font-variant-numeric` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(fontVariantNumeric: FontVariantNumeric.normal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class FontVariantNumeric extends PageDecorationValue {
  const FontVariantNumeric._(super.value) : super._();
  static const normal = FontVariantNumeric._('normal');
  static const liningNums = FontVariantNumeric._('lining-nums');
  static const oldstyleNums = FontVariantNumeric._('oldstyle-nums');
  static const proportionalNums = FontVariantNumeric._('proportional-nums');
  static const tabularNums = FontVariantNumeric._('tabular-nums');
  static const diagonalFractions = FontVariantNumeric._('diagonal-fractions');
  static const stackedFractions = FontVariantNumeric._('stacked-fractions');
  static const ordinal = FontVariantNumeric._('ordinal');
  static const slashedZero = FontVariantNumeric._('slashed-zero');
  static const inherit = FontVariantNumeric._('inherit');
  static const initial = FontVariantNumeric._('initial');
  static const unset = FontVariantNumeric._('unset');
  static const revert = FontVariantNumeric._('revert');
  static const revertLayer = FontVariantNumeric._('revert-layer');
}
