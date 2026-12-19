part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `hanging-punctuation` style property.
///
/// [🇹🇷] `hanging-punctuation` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `hanging-punctuation` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(hangingPunctuation: HangingPunctuation.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HangingPunctuation extends PageDecorationValue {
  const HangingPunctuation._(super.value) : super._();
  static const none = HangingPunctuation._('none');
  static const first = HangingPunctuation._('first');
  static const forceEnd = HangingPunctuation._('force-end');
  static const allowEnd = HangingPunctuation._('allow-end');
  static const last = HangingPunctuation._('last');
  static const inherit = HangingPunctuation._('inherit');
  static const initial = HangingPunctuation._('initial');
  static const unset = HangingPunctuation._('unset');
  static const revert = HangingPunctuation._('revert');
  static const revertLayer = HangingPunctuation._('revert-layer');
}
