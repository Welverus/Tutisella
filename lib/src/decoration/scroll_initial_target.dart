part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `scroll-initial-target` style property.
///
/// [🇹🇷] `scroll-initial-target` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `scroll-initial-target` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(scrollInitialTarget: ScrollInitialTarget.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ScrollInitialTarget extends PageDecorationValue {
  const ScrollInitialTarget._(super.value) : super._();
  static const none = ScrollInitialTarget._('none');
  static const nearest = ScrollInitialTarget._('nearest');
  static const inherit = ScrollInitialTarget._('inherit');
  static const initial = ScrollInitialTarget._('initial');
  static const unset = ScrollInitialTarget._('unset');
  static const revert = ScrollInitialTarget._('revert');
  static const revertLayer = ScrollInitialTarget._('revert-layer');
}
