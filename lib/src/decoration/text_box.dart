part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `text-box` style property.
///
/// [🇹🇷] `text-box` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `text-box` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(textBox: TextBox.normal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class TextBox extends PageDecorationValue {
  const TextBox._(super.value) : super._();
  static const normal = TextBox._('normal');
  static const none = TextBox._('none');
  static const trimStart = TextBox._('trim-start');
  static const trimEnd = TextBox._('trim-end');
  static const trimBoth = TextBox._('trim-both');
  static const auto = TextBox._('auto');
  static const text = TextBox._('text');
  static const cap = TextBox._('cap');
  static const ex = TextBox._('ex');
  static const ideographic = TextBox._('ideographic');
  static const ideographicInk = TextBox._('ideographic-ink');
  static const inherit = TextBox._('inherit');
  static const initial = TextBox._('initial');
  static const unset = TextBox._('unset');
  static const revert = TextBox._('revert');
  static const revertLayer = TextBox._('revert-layer');
}
