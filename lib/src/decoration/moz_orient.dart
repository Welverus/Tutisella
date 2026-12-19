part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `moz-orient` style property.
///
/// [🇹🇷] `moz-orient` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `moz-orient` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(mozOrient: MozOrient.inline)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MozOrient extends PageDecorationValue {
  const MozOrient._(super.value) : super._();
  static const inline = MozOrient._('inline');
  static const block = MozOrient._('block');
  static const horizontal = MozOrient._('horizontal');
  static const vertical = MozOrient._('vertical');
  static const inherit = MozOrient._('inherit');
  static const initial = MozOrient._('initial');
  static const unset = MozOrient._('unset');
  static const revert = MozOrient._('revert');
  static const revertLayer = MozOrient._('revert-layer');
}
