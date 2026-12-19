part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `caret-animation` style property.
///
/// [🇹🇷] `caret-animation` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `caret-animation` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(caretAnimation: CaretAnimation.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class CaretAnimation extends PageDecorationValue {
  const CaretAnimation._(super.value) : super._();
  static const auto = CaretAnimation._('auto');
  static const manual = CaretAnimation._('manual');
  static const inherit = CaretAnimation._('inherit');
  static const initial = CaretAnimation._('initial');
  static const unset = CaretAnimation._('unset');
  static const revert = CaretAnimation._('revert');
  static const revertLayer = CaretAnimation._('revert-layer');
}
