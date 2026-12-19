part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `scroll-timeline-name` style property.
///
/// [🇹🇷] `scroll-timeline-name` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `scroll-timeline-name` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(scrollTimelineName: ScrollTimelineName.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ScrollTimelineName extends PageDecorationValue {
  const ScrollTimelineName._(super.value) : super._();
  static const none = ScrollTimelineName._('none');
  static const inherit = ScrollTimelineName._('inherit');
  static const initial = ScrollTimelineName._('initial');
  static const unset = ScrollTimelineName._('unset');
  static const revert = ScrollTimelineName._('revert');
  static const revertLayer = ScrollTimelineName._('revert-layer');
}
