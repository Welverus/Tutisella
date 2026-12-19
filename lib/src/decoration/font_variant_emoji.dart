part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `font-variant-emoji` style property.
///
/// [🇹🇷] `font-variant-emoji` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `font-variant-emoji` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(fontVariantEmoji: FontVariantEmoji.normal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class FontVariantEmoji extends PageDecorationValue {
  const FontVariantEmoji._(super.value) : super._();
  static const normal = FontVariantEmoji._('normal');
  static const text = FontVariantEmoji._('text');
  static const emoji = FontVariantEmoji._('emoji');
  static const unicode = FontVariantEmoji._('unicode');
  static const inherit = FontVariantEmoji._('inherit');
  static const initial = FontVariantEmoji._('initial');
  static const unset = FontVariantEmoji._('unset');
  static const revert = FontVariantEmoji._('revert');
  static const revertLayer = FontVariantEmoji._('revert-layer');
}
