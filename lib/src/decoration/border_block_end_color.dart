part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-block-end-color` style property.
///
/// [🇹🇷] `border-block-end-color` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-block-end-color` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderBlockEndColor: BorderBlockEndColor.inherit)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderBlockEndColor extends PageDecorationValue {
  const BorderBlockEndColor._(super.value) : super._();
  static const inherit = BorderBlockEndColor._('inherit');
  static const initial = BorderBlockEndColor._('initial');
  static const unset = BorderBlockEndColor._('unset');
  static const revert = BorderBlockEndColor._('revert');
  static const revertLayer = BorderBlockEndColor._('revert-layer');
}
