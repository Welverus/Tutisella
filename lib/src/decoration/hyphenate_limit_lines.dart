part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `hyphenate-limit-lines` style property.
///
/// [🇹🇷] `hyphenate-limit-lines` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `hyphenate-limit-lines` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(hyphenateLimitLines: HyphenateLimitLines.noLimit)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HyphenateLimitLines extends PageDecorationValue {
  const HyphenateLimitLines._(super.value) : super._();
  static const noLimit = HyphenateLimitLines._('no-limit');
  static const inherit = HyphenateLimitLines._('inherit');
  static const initial = HyphenateLimitLines._('initial');
  static const unset = HyphenateLimitLines._('unset');
  static const revert = HyphenateLimitLines._('revert');
  static const revertLayer = HyphenateLimitLines._('revert-layer');

  factory HyphenateLimitLines.number(int value) =>
      HyphenateLimitLines._(_cssNumber(value, min: 0, integer: true));
}
