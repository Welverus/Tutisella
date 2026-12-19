part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `print-color-adjust` style property.
///
/// [🇹🇷] `print-color-adjust` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `print-color-adjust` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(printColorAdjust: PrintColorAdjust.economy)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class PrintColorAdjust extends PageDecorationValue {
  const PrintColorAdjust._(super.value) : super._();
  static const economy = PrintColorAdjust._('economy');
  static const exact = PrintColorAdjust._('exact');
  static const inherit = PrintColorAdjust._('inherit');
  static const initial = PrintColorAdjust._('initial');
  static const unset = PrintColorAdjust._('unset');
  static const revert = PrintColorAdjust._('revert');
  static const revertLayer = PrintColorAdjust._('revert-layer');
}
