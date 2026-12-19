part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-color` style property.
///
/// [🇹🇷] `border-color` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-color` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderColor: BorderColor.inherit)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderColor extends PageDecorationValue {
  const BorderColor._(super.value) : super._();
  static const inherit = BorderColor._('inherit');
  static const initial = BorderColor._('initial');
  static const unset = BorderColor._('unset');
  static const revert = BorderColor._('revert');
  static const revertLayer = BorderColor._('revert-layer');
}
