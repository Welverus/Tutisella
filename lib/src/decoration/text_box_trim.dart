part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `text-box-trim` style property.
///
/// [🇹🇷] `text-box-trim` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `text-box-trim` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(textBoxTrim: TextBoxTrim.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class TextBoxTrim extends PageDecorationValue {
  const TextBoxTrim._(super.value) : super._();
  static const none = TextBoxTrim._('none');
  static const trimStart = TextBoxTrim._('trim-start');
  static const trimEnd = TextBoxTrim._('trim-end');
  static const trimBoth = TextBoxTrim._('trim-both');
  static const inherit = TextBoxTrim._('inherit');
  static const initial = TextBoxTrim._('initial');
  static const unset = TextBoxTrim._('unset');
  static const revert = TextBoxTrim._('revert');
  static const revertLayer = TextBoxTrim._('revert-layer');
}
