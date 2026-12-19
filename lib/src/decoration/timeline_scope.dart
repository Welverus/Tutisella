part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `timeline-scope` style property.
///
/// [🇹🇷] `timeline-scope` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `timeline-scope` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(timelineScope: TimelineScope.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class TimelineScope extends PageDecorationValue {
  const TimelineScope._(super.value) : super._();
  static const none = TimelineScope._('none');
  static const inherit = TimelineScope._('inherit');
  static const initial = TimelineScope._('initial');
  static const unset = TimelineScope._('unset');
  static const revert = TimelineScope._('revert');
  static const revertLayer = TimelineScope._('revert-layer');
}
