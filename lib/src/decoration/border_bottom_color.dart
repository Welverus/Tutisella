part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-bottom-color` style property.
///
/// [🇹🇷] `border-bottom-color` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-bottom-color` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderBottomColor: BorderBottomColor.inherit)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderBottomColor extends PageDecorationValue {
  const BorderBottomColor._(super.value) : super._();
  static const inherit = BorderBottomColor._('inherit');
  static const initial = BorderBottomColor._('initial');
  static const unset = BorderBottomColor._('unset');
  static const revert = BorderBottomColor._('revert');
  static const revertLayer = BorderBottomColor._('revert-layer');
}
