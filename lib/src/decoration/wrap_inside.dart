part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `wrap-inside` style property.
///
/// [🇹🇷] `wrap-inside` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `wrap-inside` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(wrapInside: WrapInside.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class WrapInside extends PageDecorationValue {
  const WrapInside._(super.value) : super._();
  static const auto = WrapInside._('auto');
  static const avoid = WrapInside._('avoid');
  static const inherit = WrapInside._('inherit');
  static const initial = WrapInside._('initial');
  static const unset = WrapInside._('unset');
  static const revert = WrapInside._('revert');
  static const revertLayer = WrapInside._('revert-layer');
}
