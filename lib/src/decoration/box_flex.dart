part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `box-flex` style property.
///
/// [🇹🇷] `box-flex` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `box-flex` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(boxFlex: BoxFlex.number(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BoxFlex extends PageDecorationValue {
  const BoxFlex._(super.value) : super._();
  static const inherit = BoxFlex._('inherit');
  static const initial = BoxFlex._('initial');
  static const unset = BoxFlex._('unset');
  static const revert = BoxFlex._('revert');
  static const revertLayer = BoxFlex._('revert-layer');

  factory BoxFlex.number(num value) => BoxFlex._(_cssNumber(value));
}
