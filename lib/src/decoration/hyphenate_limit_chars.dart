part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `hyphenate-limit-chars` style property.
///
/// [🇹🇷] `hyphenate-limit-chars` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `hyphenate-limit-chars` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(hyphenateLimitChars: HyphenateLimitChars.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HyphenateLimitChars extends PageDecorationValue {
  const HyphenateLimitChars._(super.value) : super._();
  static const auto = HyphenateLimitChars._('auto');
  static const inherit = HyphenateLimitChars._('inherit');
  static const initial = HyphenateLimitChars._('initial');
  static const unset = HyphenateLimitChars._('unset');
  static const revert = HyphenateLimitChars._('revert');
  static const revertLayer = HyphenateLimitChars._('revert-layer');

  factory HyphenateLimitChars.number(int value) =>
      HyphenateLimitChars._(_cssNumber(value, integer: true));
}
