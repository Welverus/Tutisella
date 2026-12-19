part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `scrollbar-color` style property.
///
/// [🇹🇷] `scrollbar-color` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `scrollbar-color` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(scrollbarColor: ScrollbarColor.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ScrollbarColor extends PageDecorationValue {
  const ScrollbarColor._(super.value) : super._();
  static const auto = ScrollbarColor._('auto');
  static const inherit = ScrollbarColor._('inherit');
  static const initial = ScrollbarColor._('initial');
  static const unset = ScrollbarColor._('unset');
  static const revert = ScrollbarColor._('revert');
  static const revertLayer = ScrollbarColor._('revert-layer');
}
