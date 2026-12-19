part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `overscroll-behavior` style property.
///
/// [🇹🇷] `overscroll-behavior` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `overscroll-behavior` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(overscrollBehavior: OverscrollBehavior.contain)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class OverscrollBehavior extends PageDecorationValue {
  const OverscrollBehavior._(super.value) : super._();
  static const contain = OverscrollBehavior._('contain');
  static const none = OverscrollBehavior._('none');
  static const auto = OverscrollBehavior._('auto');
  static const inherit = OverscrollBehavior._('inherit');
  static const initial = OverscrollBehavior._('initial');
  static const unset = OverscrollBehavior._('unset');
  static const revert = OverscrollBehavior._('revert');
  static const revertLayer = OverscrollBehavior._('revert-layer');
}
