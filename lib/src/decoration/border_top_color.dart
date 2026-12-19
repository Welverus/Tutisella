part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-top-color` style property.
///
/// [🇹🇷] `border-top-color` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-top-color` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderTopColor: BorderTopColor.inherit)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderTopColor extends PageDecorationValue {
  const BorderTopColor._(super.value) : super._();
  static const inherit = BorderTopColor._('inherit');
  static const initial = BorderTopColor._('initial');
  static const unset = BorderTopColor._('unset');
  static const revert = BorderTopColor._('revert');
  static const revertLayer = BorderTopColor._('revert-layer');
}
