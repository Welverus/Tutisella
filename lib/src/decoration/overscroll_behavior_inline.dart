part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `overscroll-behavior-inline` style property.
///
/// [🇹🇷] `overscroll-behavior-inline` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `overscroll-behavior-inline` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(overscrollBehaviorInline: OverscrollBehaviorInline.contain)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class OverscrollBehaviorInline extends PageDecorationValue {
  const OverscrollBehaviorInline._(super.value) : super._();
  static const contain = OverscrollBehaviorInline._('contain');
  static const none = OverscrollBehaviorInline._('none');
  static const auto = OverscrollBehaviorInline._('auto');
  static const inherit = OverscrollBehaviorInline._('inherit');
  static const initial = OverscrollBehaviorInline._('initial');
  static const unset = OverscrollBehaviorInline._('unset');
  static const revert = OverscrollBehaviorInline._('revert');
  static const revertLayer = OverscrollBehaviorInline._('revert-layer');
}
