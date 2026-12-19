part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-right-color` style property.
///
/// [🇹🇷] `border-right-color` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-right-color` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderRightColor: BorderRightColor.inherit)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderRightColor extends PageDecorationValue {
  const BorderRightColor._(super.value) : super._();
  static const inherit = BorderRightColor._('inherit');
  static const initial = BorderRightColor._('initial');
  static const unset = BorderRightColor._('unset');
  static const revert = BorderRightColor._('revert');
  static const revertLayer = BorderRightColor._('revert-layer');
}
