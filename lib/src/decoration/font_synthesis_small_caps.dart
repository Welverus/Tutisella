part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `font-synthesis-small-caps` style property.
///
/// [🇹🇷] `font-synthesis-small-caps` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `font-synthesis-small-caps` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(fontSynthesisSmallCaps: FontSynthesisSmallCaps.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class FontSynthesisSmallCaps extends PageDecorationValue {
  const FontSynthesisSmallCaps._(super.value) : super._();
  static const auto = FontSynthesisSmallCaps._('auto');
  static const none = FontSynthesisSmallCaps._('none');
  static const inherit = FontSynthesisSmallCaps._('inherit');
  static const initial = FontSynthesisSmallCaps._('initial');
  static const unset = FontSynthesisSmallCaps._('unset');
  static const revert = FontSynthesisSmallCaps._('revert');
  static const revertLayer = FontSynthesisSmallCaps._('revert-layer');
}
