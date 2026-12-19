part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `font-variant` style property.
///
/// [🇹🇷] `font-variant` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `font-variant` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(fontVariant: FontVariant.normal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class FontVariant extends PageDecorationValue {
  const FontVariant._(super.value) : super._();
  static const normal = FontVariant._('normal');
  static const none = FontVariant._('none');
  static const commonLigatures = FontVariant._('common-ligatures');
  static const noCommonLigatures = FontVariant._('no-common-ligatures');
  static const discretionaryLigatures = FontVariant._(
    'discretionary-ligatures',
  );
  static const noDiscretionaryLigatures = FontVariant._(
    'no-discretionary-ligatures',
  );
  static const historicalLigatures = FontVariant._('historical-ligatures');
  static const noHistoricalLigatures = FontVariant._('no-historical-ligatures');
  static const contextual = FontVariant._('contextual');
  static const noContextual = FontVariant._('no-contextual');
  static const historicalForms = FontVariant._('historical-forms');
  static const smallCaps = FontVariant._('small-caps');
  static const allSmallCaps = FontVariant._('all-small-caps');
  static const petiteCaps = FontVariant._('petite-caps');
  static const allPetiteCaps = FontVariant._('all-petite-caps');
  static const unicase = FontVariant._('unicase');
  static const titlingCaps = FontVariant._('titling-caps');
  static const liningNums = FontVariant._('lining-nums');
  static const oldstyleNums = FontVariant._('oldstyle-nums');
  static const proportionalNums = FontVariant._('proportional-nums');
  static const tabularNums = FontVariant._('tabular-nums');
  static const diagonalFractions = FontVariant._('diagonal-fractions');
  static const stackedFractions = FontVariant._('stacked-fractions');
  static const ordinal = FontVariant._('ordinal');
  static const slashedZero = FontVariant._('slashed-zero');
  static const jis78 = FontVariant._('jis78');
  static const jis83 = FontVariant._('jis83');
  static const jis90 = FontVariant._('jis90');
  static const jis04 = FontVariant._('jis04');
  static const simplified = FontVariant._('simplified');
  static const traditional = FontVariant._('traditional');
  static const fullWidth = FontVariant._('full-width');
  static const proportionalWidth = FontVariant._('proportional-width');
  static const ruby = FontVariant._('ruby');
  static const inherit = FontVariant._('inherit');
  static const initial = FontVariant._('initial');
  static const unset = FontVariant._('unset');
  static const revert = FontVariant._('revert');
  static const revertLayer = FontVariant._('revert-layer');
}
