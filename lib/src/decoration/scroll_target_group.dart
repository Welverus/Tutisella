part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `scroll-target-group` style property.
///
/// [🇹🇷] `scroll-target-group` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `scroll-target-group` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(scrollTargetGroup: ScrollTargetGroup.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ScrollTargetGroup extends PageDecorationValue {
  const ScrollTargetGroup._(super.value) : super._();
  static const none = ScrollTargetGroup._('none');
  static const auto = ScrollTargetGroup._('auto');
  static const inherit = ScrollTargetGroup._('inherit');
  static const initial = ScrollTargetGroup._('initial');
  static const unset = ScrollTargetGroup._('unset');
  static const revert = ScrollTargetGroup._('revert');
  static const revertLayer = ScrollTargetGroup._('revert-layer');
}
