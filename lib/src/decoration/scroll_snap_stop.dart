part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `scroll-snap-stop` style property.
///
/// [🇹🇷] `scroll-snap-stop` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `scroll-snap-stop` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(scrollSnapStop: ScrollSnapStop.normal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ScrollSnapStop extends PageDecorationValue {
  const ScrollSnapStop._(super.value) : super._();
  static const normal = ScrollSnapStop._('normal');
  static const always = ScrollSnapStop._('always');
  static const inherit = ScrollSnapStop._('inherit');
  static const initial = ScrollSnapStop._('initial');
  static const unset = ScrollSnapStop._('unset');
  static const revert = ScrollSnapStop._('revert');
  static const revertLayer = ScrollSnapStop._('revert-layer');
}
