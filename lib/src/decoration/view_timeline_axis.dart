part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `view-timeline-axis` style property.
///
/// [🇹🇷] `view-timeline-axis` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `view-timeline-axis` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(viewTimelineAxis: ViewTimelineAxis.block)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ViewTimelineAxis extends PageDecorationValue {
  const ViewTimelineAxis._(super.value) : super._();
  static const block = ViewTimelineAxis._('block');
  static const inline = ViewTimelineAxis._('inline');
  static const x = ViewTimelineAxis._('x');
  static const y = ViewTimelineAxis._('y');
  static const inherit = ViewTimelineAxis._('inherit');
  static const initial = ViewTimelineAxis._('initial');
  static const unset = ViewTimelineAxis._('unset');
  static const revert = ViewTimelineAxis._('revert');
  static const revertLayer = ViewTimelineAxis._('revert-layer');
}
