part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `view-timeline` style property.
///
/// [🇹🇷] `view-timeline` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `view-timeline` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(viewTimeline: ViewTimeline.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ViewTimeline extends PageDecorationValue {
  const ViewTimeline._(super.value) : super._();
  static const none = ViewTimeline._('none');
  static const inherit = ViewTimeline._('inherit');
  static const initial = ViewTimeline._('initial');
  static const unset = ViewTimeline._('unset');
  static const revert = ViewTimeline._('revert');
  static const revertLayer = ViewTimeline._('revert-layer');
}
