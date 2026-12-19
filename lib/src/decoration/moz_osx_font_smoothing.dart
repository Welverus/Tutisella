part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `moz-osx-font-smoothing` style property.
///
/// [🇹🇷] `moz-osx-font-smoothing` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `moz-osx-font-smoothing` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(mozOsxFontSmoothing: MozOsxFontSmoothing.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MozOsxFontSmoothing extends PageDecorationValue {
  const MozOsxFontSmoothing._(super.value) : super._();
  static const auto = MozOsxFontSmoothing._('auto');
  static const grayscale = MozOsxFontSmoothing._('grayscale');
  static const inherit = MozOsxFontSmoothing._('inherit');
  static const initial = MozOsxFontSmoothing._('initial');
  static const unset = MozOsxFontSmoothing._('unset');
  static const revert = MozOsxFontSmoothing._('revert');
  static const revertLayer = MozOsxFontSmoothing._('revert-layer');
}
