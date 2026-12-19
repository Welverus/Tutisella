part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `fill-rule` style property.
///
/// [🇹🇷] `fill-rule` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `fill-rule` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(fillRule: FillRule.nonzero)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class FillRule extends PageDecorationValue {
  const FillRule._(super.value) : super._();
  static const nonzero = FillRule._('nonzero');
  static const evenodd = FillRule._('evenodd');
  static const inherit = FillRule._('inherit');
  static const initial = FillRule._('initial');
  static const unset = FillRule._('unset');
  static const revert = FillRule._('revert');
  static const revertLayer = FillRule._('revert-layer');
}
