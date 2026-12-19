part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `text-underline-position` style property.
///
/// [🇹🇷] `text-underline-position` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `text-underline-position` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(textUnderlinePosition: TextUnderlinePosition.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class TextUnderlinePosition extends PageDecorationValue {
  const TextUnderlinePosition._(super.value) : super._();
  static const auto = TextUnderlinePosition._('auto');
  static const fromFont = TextUnderlinePosition._('from-font');
  static const under = TextUnderlinePosition._('under');
  static const left = TextUnderlinePosition._('left');
  static const right = TextUnderlinePosition._('right');
  static const inherit = TextUnderlinePosition._('inherit');
  static const initial = TextUnderlinePosition._('initial');
  static const unset = TextUnderlinePosition._('unset');
  static const revert = TextUnderlinePosition._('revert');
  static const revertLayer = TextUnderlinePosition._('revert-layer');
}
