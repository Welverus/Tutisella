part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-block-start-color` style property.
///
/// [🇹🇷] `border-block-start-color` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-block-start-color` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderBlockStartColor: BorderBlockStartColor.inherit)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderBlockStartColor extends PageDecorationValue {
  const BorderBlockStartColor._(super.value) : super._();
  static const inherit = BorderBlockStartColor._('inherit');
  static const initial = BorderBlockStartColor._('initial');
  static const unset = BorderBlockStartColor._('unset');
  static const revert = BorderBlockStartColor._('revert');
  static const revertLayer = BorderBlockStartColor._('revert-layer');
}
