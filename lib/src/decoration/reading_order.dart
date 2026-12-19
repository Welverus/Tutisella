part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `reading-order` style property.
///
/// [🇹🇷] `reading-order` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `reading-order` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(readingOrder: ReadingOrder.inherit)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ReadingOrder extends PageDecorationValue {
  const ReadingOrder._(super.value) : super._();
  static const inherit = ReadingOrder._('inherit');
  static const initial = ReadingOrder._('initial');
  static const unset = ReadingOrder._('unset');
  static const revert = ReadingOrder._('revert');
  static const revertLayer = ReadingOrder._('revert-layer');

  factory ReadingOrder.number(int value) =>
      ReadingOrder._(_cssNumber(value, integer: true));
}
