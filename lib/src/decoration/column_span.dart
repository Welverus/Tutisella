part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `column-span` style property.
///
/// [🇹🇷] `column-span` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `column-span` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(columnSpan: ColumnSpan.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ColumnSpan extends PageDecorationValue {
  const ColumnSpan._(super.value) : super._();
  static const none = ColumnSpan._('none');
  static const all = ColumnSpan._('all');
  static const inherit = ColumnSpan._('inherit');
  static const initial = ColumnSpan._('initial');
  static const unset = ColumnSpan._('unset');
  static const revert = ColumnSpan._('revert');
  static const revertLayer = ColumnSpan._('revert-layer');
}
