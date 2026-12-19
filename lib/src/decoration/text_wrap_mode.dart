part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `text-wrap-mode` style property.
///
/// [🇹🇷] `text-wrap-mode` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `text-wrap-mode` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(textWrapMode: TextWrapMode.wrap)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class TextWrapMode extends PageDecorationValue {
  const TextWrapMode._(super.value) : super._();
  static const wrap = TextWrapMode._('wrap');
  static const nowrap = TextWrapMode._('nowrap');
  static const inherit = TextWrapMode._('inherit');
  static const initial = TextWrapMode._('initial');
  static const unset = TextWrapMode._('unset');
  static const revert = TextWrapMode._('revert');
  static const revertLayer = TextWrapMode._('revert-layer');
}
