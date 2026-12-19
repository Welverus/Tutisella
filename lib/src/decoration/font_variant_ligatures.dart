part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `font-variant-ligatures` style property.
///
/// [🇹🇷] `font-variant-ligatures` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `font-variant-ligatures` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(fontVariantLigatures: FontVariantLigatures.normal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class FontVariantLigatures extends PageDecorationValue {
  const FontVariantLigatures._(super.value) : super._();
  static const normal = FontVariantLigatures._('normal');
  static const none = FontVariantLigatures._('none');
  static const commonLigatures = FontVariantLigatures._('common-ligatures');
  static const noCommonLigatures = FontVariantLigatures._(
    'no-common-ligatures',
  );
  static const discretionaryLigatures = FontVariantLigatures._(
    'discretionary-ligatures',
  );
  static const noDiscretionaryLigatures = FontVariantLigatures._(
    'no-discretionary-ligatures',
  );
  static const historicalLigatures = FontVariantLigatures._(
    'historical-ligatures',
  );
  static const noHistoricalLigatures = FontVariantLigatures._(
    'no-historical-ligatures',
  );
  static const contextual = FontVariantLigatures._('contextual');
  static const noContextual = FontVariantLigatures._('no-contextual');
  static const inherit = FontVariantLigatures._('inherit');
  static const initial = FontVariantLigatures._('initial');
  static const unset = FontVariantLigatures._('unset');
  static const revert = FontVariantLigatures._('revert');
  static const revertLayer = FontVariantLigatures._('revert-layer');
}
