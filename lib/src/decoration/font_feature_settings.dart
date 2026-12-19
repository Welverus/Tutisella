part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `font-feature-settings` style property.
///
/// [🇹🇷] `font-feature-settings` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `font-feature-settings` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(fontFeatureSettings: FontFeatureSettings.normal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class FontFeatureSettings extends PageDecorationValue {
  const FontFeatureSettings._(super.value) : super._();
  static const normal = FontFeatureSettings._('normal');
  static const inherit = FontFeatureSettings._('inherit');
  static const initial = FontFeatureSettings._('initial');
  static const unset = FontFeatureSettings._('unset');
  static const revert = FontFeatureSettings._('revert');
  static const revertLayer = FontFeatureSettings._('revert-layer');
}
