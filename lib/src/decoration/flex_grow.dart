part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `flex-grow` style property.
///
/// [🇹🇷] `flex-grow` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `flex-grow` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(flexGrow: FlexGrow.number(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class FlexGrow extends PageDecorationValue {
  const FlexGrow._(super.value) : super._();
  static const inherit = FlexGrow._('inherit');
  static const initial = FlexGrow._('initial');
  static const unset = FlexGrow._('unset');
  static const revert = FlexGrow._('revert');
  static const revertLayer = FlexGrow._('revert-layer');

  factory FlexGrow.number(num value) => FlexGrow._(_cssNumber(value));
}
