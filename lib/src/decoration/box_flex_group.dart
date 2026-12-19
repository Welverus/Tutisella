part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `box-flex-group` style property.
///
/// [🇹🇷] `box-flex-group` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `box-flex-group` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(boxFlexGroup: BoxFlexGroup.inherit)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BoxFlexGroup extends PageDecorationValue {
  const BoxFlexGroup._(super.value) : super._();
  static const inherit = BoxFlexGroup._('inherit');
  static const initial = BoxFlexGroup._('initial');
  static const unset = BoxFlexGroup._('unset');
  static const revert = BoxFlexGroup._('revert');
  static const revertLayer = BoxFlexGroup._('revert-layer');

  factory BoxFlexGroup.number(int value) =>
      BoxFlexGroup._(_cssNumber(value, integer: true));
}
