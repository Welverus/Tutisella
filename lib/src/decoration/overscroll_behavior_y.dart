part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `overscroll-behavior-y` style property.
///
/// [🇹🇷] `overscroll-behavior-y` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `overscroll-behavior-y` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(overscrollBehaviorY: OverscrollBehaviorY.contain)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class OverscrollBehaviorY extends PageDecorationValue {
  const OverscrollBehaviorY._(super.value) : super._();
  static const contain = OverscrollBehaviorY._('contain');
  static const none = OverscrollBehaviorY._('none');
  static const auto = OverscrollBehaviorY._('auto');
  static const inherit = OverscrollBehaviorY._('inherit');
  static const initial = OverscrollBehaviorY._('initial');
  static const unset = OverscrollBehaviorY._('unset');
  static const revert = OverscrollBehaviorY._('revert');
  static const revertLayer = OverscrollBehaviorY._('revert-layer');
}
