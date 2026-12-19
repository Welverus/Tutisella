part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `box-ordinal-group` style property.
///
/// [🇹🇷] `box-ordinal-group` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `box-ordinal-group` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(boxOrdinalGroup: BoxOrdinalGroup.inherit)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BoxOrdinalGroup extends PageDecorationValue {
  const BoxOrdinalGroup._(super.value) : super._();
  static const inherit = BoxOrdinalGroup._('inherit');
  static const initial = BoxOrdinalGroup._('initial');
  static const unset = BoxOrdinalGroup._('unset');
  static const revert = BoxOrdinalGroup._('revert');
  static const revertLayer = BoxOrdinalGroup._('revert-layer');

  factory BoxOrdinalGroup.number(int value) =>
      BoxOrdinalGroup._(_cssNumber(value, integer: true));
}
