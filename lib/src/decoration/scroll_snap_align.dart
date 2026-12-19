part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `scroll-snap-align` style property.
///
/// [🇹🇷] `scroll-snap-align` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `scroll-snap-align` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(scrollSnapAlign: ScrollSnapAlign.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ScrollSnapAlign extends PageDecorationValue {
  const ScrollSnapAlign._(super.value) : super._();
  static const none = ScrollSnapAlign._('none');
  static const start = ScrollSnapAlign._('start');
  static const end = ScrollSnapAlign._('end');
  static const center = ScrollSnapAlign._('center');
  static const centerCenter = ScrollSnapAlign._('center center');
  static const inherit = ScrollSnapAlign._('inherit');
  static const initial = ScrollSnapAlign._('initial');
  static const unset = ScrollSnapAlign._('unset');
  static const revert = ScrollSnapAlign._('revert');
  static const revertLayer = ScrollSnapAlign._('revert-layer');
}
