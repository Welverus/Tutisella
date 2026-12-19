part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `z-index` style property.
///
/// [🇹🇷] `z-index` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `z-index` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(zIndex: ZIndex.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ZIndex extends PageDecorationValue {
  const ZIndex._(super.value) : super._();
  static const auto = ZIndex._('auto');
  static const inherit = ZIndex._('inherit');
  static const initial = ZIndex._('initial');
  static const unset = ZIndex._('unset');
  static const revert = ZIndex._('revert');
  static const revertLayer = ZIndex._('revert-layer');

  factory ZIndex.number(int value) =>
      ZIndex._(_cssNumber(value, integer: true));
}
