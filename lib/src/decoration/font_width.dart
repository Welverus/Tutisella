part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `font-width` style property.
///
/// [🇹🇷] `font-width` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `font-width` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(fontWidth: FontWidth.percent(100))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class FontWidth extends PageDecorationValue {
  const FontWidth._(super.value) : super._();
  static const normal = FontWidth._('normal');
  static const ultraCondensed = FontWidth._('ultra-condensed');
  static const extraCondensed = FontWidth._('extra-condensed');
  static const condensed = FontWidth._('condensed');
  static const semiCondensed = FontWidth._('semi-condensed');
  static const semiExpanded = FontWidth._('semi-expanded');
  static const expanded = FontWidth._('expanded');
  static const extraExpanded = FontWidth._('extra-expanded');
  static const ultraExpanded = FontWidth._('ultra-expanded');
  static const inherit = FontWidth._('inherit');
  static const initial = FontWidth._('initial');
  static const unset = FontWidth._('unset');
  static const revert = FontWidth._('revert');
  static const revertLayer = FontWidth._('revert-layer');

  factory FontWidth.percent(num value) =>
      FontWidth._('${_cssNumber(value, min: 0)}%');
}
