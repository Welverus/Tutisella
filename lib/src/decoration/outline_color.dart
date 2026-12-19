part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `outline-color` style property.
///
/// [🇹🇷] `outline-color` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `outline-color` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(outlineColor: OutlineColor.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class OutlineColor extends PageDecorationValue {
  const OutlineColor._(super.value) : super._();
  static const auto = OutlineColor._('auto');
  static const inherit = OutlineColor._('inherit');
  static const initial = OutlineColor._('initial');
  static const unset = OutlineColor._('unset');
  static const revert = OutlineColor._('revert');
  static const revertLayer = OutlineColor._('revert-layer');
}
