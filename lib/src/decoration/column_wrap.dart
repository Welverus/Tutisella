part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `column-wrap` style property.
///
/// [🇹🇷] `column-wrap` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `column-wrap` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(columnWrap: ColumnWrap.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ColumnWrap extends PageDecorationValue {
  const ColumnWrap._(super.value) : super._();
  static const auto = ColumnWrap._('auto');
  static const nowrap = ColumnWrap._('nowrap');
  static const wrap = ColumnWrap._('wrap');
  static const inherit = ColumnWrap._('inherit');
  static const initial = ColumnWrap._('initial');
  static const unset = ColumnWrap._('unset');
  static const revert = ColumnWrap._('revert');
  static const revertLayer = ColumnWrap._('revert-layer');
}
