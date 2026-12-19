part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `font-stretch` style property.
///
/// [🇹🇷] `font-stretch` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `font-stretch` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(fontStretch: FontStretch.percent(100))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class FontStretch extends PageDecorationValue {
  const FontStretch._(super.value) : super._();
  static const normal = FontStretch._('normal');
  static const ultraCondensed = FontStretch._('ultra-condensed');
  static const extraCondensed = FontStretch._('extra-condensed');
  static const condensed = FontStretch._('condensed');
  static const semiCondensed = FontStretch._('semi-condensed');
  static const semiExpanded = FontStretch._('semi-expanded');
  static const expanded = FontStretch._('expanded');
  static const extraExpanded = FontStretch._('extra-expanded');
  static const ultraExpanded = FontStretch._('ultra-expanded');
  static const inherit = FontStretch._('inherit');
  static const initial = FontStretch._('initial');
  static const unset = FontStretch._('unset');
  static const revert = FontStretch._('revert');
  static const revertLayer = FontStretch._('revert-layer');

  factory FontStretch.percent(num value) =>
      FontStretch._('${_cssNumber(value)}%');
}
