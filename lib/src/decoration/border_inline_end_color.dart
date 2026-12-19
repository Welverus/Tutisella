part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-inline-end-color` style property.
///
/// [🇹🇷] `border-inline-end-color` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-inline-end-color` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderInlineEndColor: BorderInlineEndColor.inherit)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderInlineEndColor extends PageDecorationValue {
  const BorderInlineEndColor._(super.value) : super._();
  static const inherit = BorderInlineEndColor._('inherit');
  static const initial = BorderInlineEndColor._('initial');
  static const unset = BorderInlineEndColor._('unset');
  static const revert = BorderInlineEndColor._('revert');
  static const revertLayer = BorderInlineEndColor._('revert-layer');
}
