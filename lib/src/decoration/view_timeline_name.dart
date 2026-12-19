part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `view-timeline-name` style property.
///
/// [🇹🇷] `view-timeline-name` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `view-timeline-name` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(viewTimelineName: ViewTimelineName.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ViewTimelineName extends PageDecorationValue {
  const ViewTimelineName._(super.value) : super._();
  static const none = ViewTimelineName._('none');
  static const inherit = ViewTimelineName._('inherit');
  static const initial = ViewTimelineName._('initial');
  static const unset = ViewTimelineName._('unset');
  static const revert = ViewTimelineName._('revert');
  static const revertLayer = ViewTimelineName._('revert-layer');
}
