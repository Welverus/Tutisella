part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `moz-force-broken-image-icon` style property.
///
/// [🇹🇷] `moz-force-broken-image-icon` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `moz-force-broken-image-icon` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(mozForceBrokenImageIcon: MozForceBrokenImageIcon.inherit)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MozForceBrokenImageIcon extends PageDecorationValue {
  const MozForceBrokenImageIcon._(super.value) : super._();
  static const inherit = MozForceBrokenImageIcon._('inherit');
  static const initial = MozForceBrokenImageIcon._('initial');
  static const unset = MozForceBrokenImageIcon._('unset');
  static const revert = MozForceBrokenImageIcon._('revert');
  static const revertLayer = MozForceBrokenImageIcon._('revert-layer');

  factory MozForceBrokenImageIcon.number(int value) =>
      MozForceBrokenImageIcon._(_cssNumber(value, min: 0, integer: true));
}
