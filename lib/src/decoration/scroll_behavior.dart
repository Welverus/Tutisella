part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `scroll-behavior` style property.
///
/// [🇹🇷] `scroll-behavior` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `scroll-behavior` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(scrollBehavior: ScrollBehavior.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ScrollBehavior extends PageDecorationValue {
  const ScrollBehavior._(super.value) : super._();
  static const auto = ScrollBehavior._('auto');
  static const smooth = ScrollBehavior._('smooth');
  static const inherit = ScrollBehavior._('inherit');
  static const initial = ScrollBehavior._('initial');
  static const unset = ScrollBehavior._('unset');
  static const revert = ScrollBehavior._('revert');
  static const revertLayer = ScrollBehavior._('revert-layer');
}
