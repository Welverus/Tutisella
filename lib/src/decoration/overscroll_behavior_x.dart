part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `overscroll-behavior-x` style property.
///
/// [🇹🇷] `overscroll-behavior-x` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `overscroll-behavior-x` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(overscrollBehaviorX: OverscrollBehaviorX.contain)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class OverscrollBehaviorX extends PageDecorationValue {
  const OverscrollBehaviorX._(super.value) : super._();
  static const contain = OverscrollBehaviorX._('contain');
  static const none = OverscrollBehaviorX._('none');
  static const auto = OverscrollBehaviorX._('auto');
  static const inherit = OverscrollBehaviorX._('inherit');
  static const initial = OverscrollBehaviorX._('initial');
  static const unset = OverscrollBehaviorX._('unset');
  static const revert = OverscrollBehaviorX._('revert');
  static const revertLayer = OverscrollBehaviorX._('revert-layer');
}
