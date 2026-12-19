part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `flood-color` style property.
///
/// [🇹🇷] `flood-color` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `flood-color` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(floodColor: FloodColor.inherit)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class FloodColor extends PageDecorationValue {
  const FloodColor._(super.value) : super._();
  static const inherit = FloodColor._('inherit');
  static const initial = FloodColor._('initial');
  static const unset = FloodColor._('unset');
  static const revert = FloodColor._('revert');
  static const revertLayer = FloodColor._('revert-layer');
}
