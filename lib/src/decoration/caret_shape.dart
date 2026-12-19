part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `caret-shape` style property.
///
/// [🇹🇷] `caret-shape` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `caret-shape` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(caretShape: CaretShape.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class CaretShape extends PageDecorationValue {
  const CaretShape._(super.value) : super._();
  static const auto = CaretShape._('auto');
  static const bar = CaretShape._('bar');
  static const block = CaretShape._('block');
  static const underscore = CaretShape._('underscore');
  static const inherit = CaretShape._('inherit');
  static const initial = CaretShape._('initial');
  static const unset = CaretShape._('unset');
  static const revert = CaretShape._('revert');
  static const revertLayer = CaretShape._('revert-layer');
}
