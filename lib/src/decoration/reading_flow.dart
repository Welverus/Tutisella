part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `reading-flow` style property.
///
/// [🇹🇷] `reading-flow` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `reading-flow` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(readingFlow: ReadingFlow.normal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ReadingFlow extends PageDecorationValue {
  const ReadingFlow._(super.value) : super._();
  static const normal = ReadingFlow._('normal');
  static const sourceOrder = ReadingFlow._('source-order');
  static const flexVisual = ReadingFlow._('flex-visual');
  static const flexFlow = ReadingFlow._('flex-flow');
  static const gridRows = ReadingFlow._('grid-rows');
  static const gridColumns = ReadingFlow._('grid-columns');
  static const gridOrder = ReadingFlow._('grid-order');
  static const inherit = ReadingFlow._('inherit');
  static const initial = ReadingFlow._('initial');
  static const unset = ReadingFlow._('unset');
  static const revert = ReadingFlow._('revert');
  static const revertLayer = ReadingFlow._('revert-layer');
}
