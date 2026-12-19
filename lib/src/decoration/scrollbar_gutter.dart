part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `scrollbar-gutter` style property.
///
/// [🇹🇷] `scrollbar-gutter` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `scrollbar-gutter` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(scrollbarGutter: ScrollbarGutter.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ScrollbarGutter extends PageDecorationValue {
  const ScrollbarGutter._(super.value) : super._();
  static const auto = ScrollbarGutter._('auto');
  static const stable = ScrollbarGutter._('stable');
  static const stableBothEdges = ScrollbarGutter._('stable both-edges');
  static const inherit = ScrollbarGutter._('inherit');
  static const initial = ScrollbarGutter._('initial');
  static const unset = ScrollbarGutter._('unset');
  static const revert = ScrollbarGutter._('revert');
  static const revertLayer = ScrollbarGutter._('revert-layer');
}
