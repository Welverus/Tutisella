part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `text-align-last` style property.
///
/// [🇹🇷] `text-align-last` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `text-align-last` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(textAlignLast: TextAlignLast.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class TextAlignLast extends PageDecorationValue {
  const TextAlignLast._(super.value) : super._();
  static const auto = TextAlignLast._('auto');
  static const start = TextAlignLast._('start');
  static const end = TextAlignLast._('end');
  static const left = TextAlignLast._('left');
  static const right = TextAlignLast._('right');
  static const center = TextAlignLast._('center');
  static const justify = TextAlignLast._('justify');
  static const inherit = TextAlignLast._('inherit');
  static const initial = TextAlignLast._('initial');
  static const unset = TextAlignLast._('unset');
  static const revert = TextAlignLast._('revert');
  static const revertLayer = TextAlignLast._('revert-layer');
}
