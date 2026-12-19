part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `line-clamp` style property.
///
/// [🇹🇷] `line-clamp` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `line-clamp` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(lineClamp: LineClamp.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class LineClamp extends PageDecorationValue {
  const LineClamp._(super.value) : super._();
  static const none = LineClamp._('none');
  static const inherit = LineClamp._('inherit');
  static const initial = LineClamp._('initial');
  static const unset = LineClamp._('unset');
  static const revert = LineClamp._('revert');
  static const revertLayer = LineClamp._('revert-layer');

  factory LineClamp.number(int value) =>
      LineClamp._(_cssNumber(value, integer: true));
}
