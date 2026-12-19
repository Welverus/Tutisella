part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `font-optical-sizing` style property.
///
/// [🇹🇷] `font-optical-sizing` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `font-optical-sizing` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(fontOpticalSizing: FontOpticalSizing.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class FontOpticalSizing extends PageDecorationValue {
  const FontOpticalSizing._(super.value) : super._();
  static const auto = FontOpticalSizing._('auto');
  static const none = FontOpticalSizing._('none');
  static const inherit = FontOpticalSizing._('inherit');
  static const initial = FontOpticalSizing._('initial');
  static const unset = FontOpticalSizing._('unset');
  static const revert = FontOpticalSizing._('revert');
  static const revertLayer = FontOpticalSizing._('revert-layer');
}
