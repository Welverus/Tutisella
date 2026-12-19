part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `orphans` style property.
///
/// [🇹🇷] `orphans` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `orphans` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(orphans: Orphans.inherit)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Orphans extends PageDecorationValue {
  const Orphans._(super.value) : super._();
  static const inherit = Orphans._('inherit');
  static const initial = Orphans._('initial');
  static const unset = Orphans._('unset');
  static const revert = Orphans._('revert');
  static const revertLayer = Orphans._('revert-layer');

  factory Orphans.number(int value) =>
      Orphans._(_cssNumber(value, integer: true));
}
