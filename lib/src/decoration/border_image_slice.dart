part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-image-slice` style property.
///
/// [🇹🇷] `border-image-slice` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-image-slice` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderImageSlice: BorderImageSlice.number(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderImageSlice extends PageDecorationValue {
  const BorderImageSlice._(super.value) : super._();
  static const inherit = BorderImageSlice._('inherit');
  static const initial = BorderImageSlice._('initial');
  static const unset = BorderImageSlice._('unset');
  static const revert = BorderImageSlice._('revert');
  static const revertLayer = BorderImageSlice._('revert-layer');

  factory BorderImageSlice.number(num value) =>
      BorderImageSlice._(_cssNumber(value, min: 0));

  factory BorderImageSlice.percent(num value) =>
      BorderImageSlice._('${_cssNumber(value, min: 0)}%');
}
