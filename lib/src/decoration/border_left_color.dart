part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-left-color` style property.
///
/// [🇹🇷] `border-left-color` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-left-color` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderLeftColor: BorderLeftColor.inherit)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderLeftColor extends PageDecorationValue {
  const BorderLeftColor._(super.value) : super._();
  static const inherit = BorderLeftColor._('inherit');
  static const initial = BorderLeftColor._('initial');
  static const unset = BorderLeftColor._('unset');
  static const revert = BorderLeftColor._('revert');
  static const revertLayer = BorderLeftColor._('revert-layer');
}
