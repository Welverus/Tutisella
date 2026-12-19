part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `lighting-color` style property.
///
/// [🇹🇷] `lighting-color` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `lighting-color` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(lightingColor: LightingColor.inherit)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class LightingColor extends PageDecorationValue {
  const LightingColor._(super.value) : super._();
  static const inherit = LightingColor._('inherit');
  static const initial = LightingColor._('initial');
  static const unset = LightingColor._('unset');
  static const revert = LightingColor._('revert');
  static const revertLayer = LightingColor._('revert-layer');
}
