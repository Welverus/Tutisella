part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `scroll-timeline-axis` style property.
///
/// [🇹🇷] `scroll-timeline-axis` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `scroll-timeline-axis` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(scrollTimelineAxis: ScrollTimelineAxis.block)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ScrollTimelineAxis extends PageDecorationValue {
  const ScrollTimelineAxis._(super.value) : super._();
  static const block = ScrollTimelineAxis._('block');
  static const inline = ScrollTimelineAxis._('inline');
  static const x = ScrollTimelineAxis._('x');
  static const y = ScrollTimelineAxis._('y');
  static const inherit = ScrollTimelineAxis._('inherit');
  static const initial = ScrollTimelineAxis._('initial');
  static const unset = ScrollTimelineAxis._('unset');
  static const revert = ScrollTimelineAxis._('revert');
  static const revertLayer = ScrollTimelineAxis._('revert-layer');
}
