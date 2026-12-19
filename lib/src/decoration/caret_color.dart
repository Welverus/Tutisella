part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `caret-color` style property.
///
/// [🇹🇷] `caret-color` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `caret-color` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(caretColor: CaretColor.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class CaretColor extends PageDecorationValue {
  const CaretColor._(super.value) : super._();
  static const auto = CaretColor._('auto');
  static const inherit = CaretColor._('inherit');
  static const initial = CaretColor._('initial');
  static const unset = CaretColor._('unset');
  static const revert = CaretColor._('revert');
  static const revertLayer = CaretColor._('revert-layer');
}
