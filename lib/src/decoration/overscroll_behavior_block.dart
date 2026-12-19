part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `overscroll-behavior-block` style property.
///
/// [🇹🇷] `overscroll-behavior-block` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `overscroll-behavior-block` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(overscrollBehaviorBlock: OverscrollBehaviorBlock.contain)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class OverscrollBehaviorBlock extends PageDecorationValue {
  const OverscrollBehaviorBlock._(super.value) : super._();
  static const contain = OverscrollBehaviorBlock._('contain');
  static const none = OverscrollBehaviorBlock._('none');
  static const auto = OverscrollBehaviorBlock._('auto');
  static const inherit = OverscrollBehaviorBlock._('inherit');
  static const initial = OverscrollBehaviorBlock._('initial');
  static const unset = OverscrollBehaviorBlock._('unset');
  static const revert = OverscrollBehaviorBlock._('revert');
  static const revertLayer = OverscrollBehaviorBlock._('revert-layer');
}
