part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `flex-shrink` style property.
///
/// [🇹🇷] `flex-shrink` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `flex-shrink` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(flexShrink: FlexShrink.number(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class FlexShrink extends PageDecorationValue {
  const FlexShrink._(super.value) : super._();
  static const inherit = FlexShrink._('inherit');
  static const initial = FlexShrink._('initial');
  static const unset = FlexShrink._('unset');
  static const revert = FlexShrink._('revert');
  static const revertLayer = FlexShrink._('revert-layer');

  factory FlexShrink.number(num value) => FlexShrink._(_cssNumber(value));
}
