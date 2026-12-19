part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `font-size-adjust` style property.
///
/// [🇹🇷] `font-size-adjust` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `font-size-adjust` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(fontSizeAdjust: FontSizeAdjust.number(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class FontSizeAdjust extends PageDecorationValue {
  const FontSizeAdjust._(super.value) : super._();
  static const none = FontSizeAdjust._('none');
  static const fromFont = FontSizeAdjust._('from-font');
  static const inherit = FontSizeAdjust._('inherit');
  static const initial = FontSizeAdjust._('initial');
  static const unset = FontSizeAdjust._('unset');
  static const revert = FontSizeAdjust._('revert');
  static const revertLayer = FontSizeAdjust._('revert-layer');

  factory FontSizeAdjust.number(num value) =>
      FontSizeAdjust._(_cssNumber(value));
}
