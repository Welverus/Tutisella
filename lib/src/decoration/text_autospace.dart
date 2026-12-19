part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `text-autospace` style property.
///
/// [🇹🇷] `text-autospace` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `text-autospace` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(textAutospace: TextAutospace.normal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class TextAutospace extends PageDecorationValue {
  const TextAutospace._(super.value) : super._();
  static const normal = TextAutospace._('normal');
  static const noAutospace = TextAutospace._('no-autospace');
  static const ideographAlpha = TextAutospace._('ideograph-alpha');
  static const ideographNumeric = TextAutospace._('ideograph-numeric');
  static const punctuation = TextAutospace._('punctuation');
  static const insert = TextAutospace._('insert');
  static const replace = TextAutospace._('replace');
  static const auto = TextAutospace._('auto');
  static const inherit = TextAutospace._('inherit');
  static const initial = TextAutospace._('initial');
  static const unset = TextAutospace._('unset');
  static const revert = TextAutospace._('revert');
  static const revertLayer = TextAutospace._('revert-layer');
}
