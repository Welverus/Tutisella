part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-block-color` style property.
///
/// [🇹🇷] `border-block-color` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-block-color` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderBlockColor: BorderBlockColor.inherit)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderBlockColor extends PageDecorationValue {
  const BorderBlockColor._(super.value) : super._();
  static const inherit = BorderBlockColor._('inherit');
  static const initial = BorderBlockColor._('initial');
  static const unset = BorderBlockColor._('unset');
  static const revert = BorderBlockColor._('revert');
  static const revertLayer = BorderBlockColor._('revert-layer');
}
