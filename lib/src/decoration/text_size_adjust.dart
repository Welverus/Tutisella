part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `text-size-adjust` style property.
///
/// [🇹🇷] `text-size-adjust` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `text-size-adjust` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(textSizeAdjust: TextSizeAdjust.percent(100))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class TextSizeAdjust extends PageDecorationValue {
  const TextSizeAdjust._(super.value) : super._();
  static const none = TextSizeAdjust._('none');
  static const auto = TextSizeAdjust._('auto');
  static const inherit = TextSizeAdjust._('inherit');
  static const initial = TextSizeAdjust._('initial');
  static const unset = TextSizeAdjust._('unset');
  static const revert = TextSizeAdjust._('revert');
  static const revertLayer = TextSizeAdjust._('revert-layer');

  factory TextSizeAdjust.percent(num value) =>
      TextSizeAdjust._('${_cssNumber(value)}%');
}
