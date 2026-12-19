part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `font-variant-position` style property.
///
/// [🇹🇷] `font-variant-position` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `font-variant-position` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(fontVariantPosition: FontVariantPosition.normal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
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
