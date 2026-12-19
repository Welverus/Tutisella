part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `text-transform` style property.
///
/// [🇹🇷] `text-transform` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `text-transform` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(textTransform: TextTransform.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class TextTransform extends PageDecorationValue {
  const TextTransform._(super.value) : super._();
  static const none = TextTransform._('none');
  static const capitalize = TextTransform._('capitalize');
  static const uppercase = TextTransform._('uppercase');
  static const lowercase = TextTransform._('lowercase');
  static const fullWidth = TextTransform._('full-width');
  static const fullSizeKana = TextTransform._('full-size-kana');
  static const mathAuto = TextTransform._('math-auto');
  static const inherit = TextTransform._('inherit');
  static const initial = TextTransform._('initial');
  static const unset = TextTransform._('unset');
  static const revert = TextTransform._('revert');
  static const revertLayer = TextTransform._('revert-layer');
}
