part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `mask-border-slice` style property.
///
/// [🇹🇷] `mask-border-slice` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `mask-border-slice` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(maskBorderSlice: MaskBorderSlice.number(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MaskBorderSlice extends PageDecorationValue {
  const MaskBorderSlice._(super.value) : super._();
  static const inherit = MaskBorderSlice._('inherit');
  static const initial = MaskBorderSlice._('initial');
  static const unset = MaskBorderSlice._('unset');
  static const revert = MaskBorderSlice._('revert');
  static const revertLayer = MaskBorderSlice._('revert-layer');

  factory MaskBorderSlice.number(num value) =>
      MaskBorderSlice._(_cssNumber(value));

  factory MaskBorderSlice.percent(num value) =>
      MaskBorderSlice._('${_cssNumber(value)}%');
}
