part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `text-combine-upright` style property.
///
/// [🇹🇷] `text-combine-upright` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `text-combine-upright` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(textCombineUpright: TextCombineUpright.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class TextCombineUpright extends PageDecorationValue {
  const TextCombineUpright._(super.value) : super._();
  static const none = TextCombineUpright._('none');
  static const all = TextCombineUpright._('all');
  static const digits = TextCombineUpright._('digits');
  static const inherit = TextCombineUpright._('inherit');
  static const initial = TextCombineUpright._('initial');
  static const unset = TextCombineUpright._('unset');
  static const revert = TextCombineUpright._('revert');
  static const revertLayer = TextCombineUpright._('revert-layer');
}
