part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `scrollbar-width` style property.
///
/// [🇹🇷] `scrollbar-width` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `scrollbar-width` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(scrollbarWidth: ScrollbarWidth.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ScrollbarWidth extends PageDecorationValue {
  const ScrollbarWidth._(super.value) : super._();
  static const auto = ScrollbarWidth._('auto');
  static const thin = ScrollbarWidth._('thin');
  static const none = ScrollbarWidth._('none');
  static const inherit = ScrollbarWidth._('inherit');
  static const initial = ScrollbarWidth._('initial');
  static const unset = ScrollbarWidth._('unset');
  static const revert = ScrollbarWidth._('revert');
  static const revertLayer = ScrollbarWidth._('revert-layer');
}
