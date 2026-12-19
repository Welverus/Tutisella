part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `text-wrap` style property.
///
/// [🇹🇷] `text-wrap` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `text-wrap` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(textWrap: TextWrap.wrap)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class TextWrap extends PageDecorationValue {
  const TextWrap._(super.value) : super._();
  static const wrap = TextWrap._('wrap');
  static const nowrap = TextWrap._('nowrap');
  static const auto = TextWrap._('auto');
  static const balance = TextWrap._('balance');
  static const stable = TextWrap._('stable');
  static const pretty = TextWrap._('pretty');
  static const inherit = TextWrap._('inherit');
  static const initial = TextWrap._('initial');
  static const unset = TextWrap._('unset');
  static const revert = TextWrap._('revert');
  static const revertLayer = TextWrap._('revert-layer');
}
