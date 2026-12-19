part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-inline-color` style property.
///
/// [🇹🇷] `border-inline-color` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-inline-color` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderInlineColor: BorderInlineColor.inherit)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderInlineColor extends PageDecorationValue {
  const BorderInlineColor._(super.value) : super._();
  static const inherit = BorderInlineColor._('inherit');
  static const initial = BorderInlineColor._('initial');
  static const unset = BorderInlineColor._('unset');
  static const revert = BorderInlineColor._('revert');
  static const revertLayer = BorderInlineColor._('revert-layer');
}
