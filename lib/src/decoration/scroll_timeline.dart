part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `scroll-timeline` style property.
///
/// [🇹🇷] `scroll-timeline` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `scroll-timeline` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(scrollTimeline: ScrollTimeline.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ScrollTimeline extends PageDecorationValue {
  const ScrollTimeline._(super.value) : super._();
  static const none = ScrollTimeline._('none');
  static const inherit = ScrollTimeline._('inherit');
  static const initial = ScrollTimeline._('initial');
  static const unset = ScrollTimeline._('unset');
  static const revert = ScrollTimeline._('revert');
  static const revertLayer = ScrollTimeline._('revert-layer');
}
