part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `stop-color` style property.
///
/// [🇹🇷] `stop-color` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `stop-color` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(stopColor: StopColor.inherit)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class StopColor extends PageDecorationValue {
  const StopColor._(super.value) : super._();
  static const inherit = StopColor._('inherit');
  static const initial = StopColor._('initial');
  static const unset = StopColor._('unset');
  static const revert = StopColor._('revert');
  static const revertLayer = StopColor._('revert-layer');
}
