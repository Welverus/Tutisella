part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `overflow-wrap` style property.
///
/// [🇹🇷] `overflow-wrap` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `overflow-wrap` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(overflowWrap: OverflowWrap.normal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class OverflowWrap extends PageDecorationValue {
  const OverflowWrap._(super.value) : super._();
  static const normal = OverflowWrap._('normal');
  static const breakWord = OverflowWrap._('break-word');
  static const anywhere = OverflowWrap._('anywhere');
  static const inherit = OverflowWrap._('inherit');
  static const initial = OverflowWrap._('initial');
  static const unset = OverflowWrap._('unset');
  static const revert = OverflowWrap._('revert');
  static const revertLayer = OverflowWrap._('revert-layer');
}
