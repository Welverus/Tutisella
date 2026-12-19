part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `flex-wrap` style property.
///
/// [🇹🇷] `flex-wrap` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `flex-wrap` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(flexWrap: FlexWrap.nowrap)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class FlexWrap extends PageDecorationValue {
  const FlexWrap._(super.value) : super._();
  static const nowrap = FlexWrap._('nowrap');
  static const wrap = FlexWrap._('wrap');
  static const wrapReverse = FlexWrap._('wrap-reverse');
  static const inherit = FlexWrap._('inherit');
  static const initial = FlexWrap._('initial');
  static const unset = FlexWrap._('unset');
  static const revert = FlexWrap._('revert');
  static const revertLayer = FlexWrap._('revert-layer');
}
