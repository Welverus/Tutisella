part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `direction` style property.
///
/// [🇹🇷] `direction` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `direction` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(direction: Direction.ltr)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Direction extends PageDecorationValue {
  const Direction._(super.value) : super._();
  static const ltr = Direction._('ltr');
  static const rtl = Direction._('rtl');
  static const inherit = Direction._('inherit');
  static const initial = Direction._('initial');
  static const unset = Direction._('unset');
  static const revert = Direction._('revert');
  static const revertLayer = Direction._('revert-layer');
}
