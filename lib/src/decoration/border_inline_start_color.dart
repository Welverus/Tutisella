part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-inline-start-color` style property.
///
/// [🇹🇷] `border-inline-start-color` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-inline-start-color` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderInlineStartColor: BorderInlineStartColor.inherit)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderInlineStartColor extends PageDecorationValue {
  const BorderInlineStartColor._(super.value) : super._();
  static const inherit = BorderInlineStartColor._('inherit');
  static const initial = BorderInlineStartColor._('initial');
  static const unset = BorderInlineStartColor._('unset');
  static const revert = BorderInlineStartColor._('revert');
  static const revertLayer = BorderInlineStartColor._('revert-layer');
}
