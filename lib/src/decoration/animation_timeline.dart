part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `animation-timeline` style property.
///
/// [🇹🇷] `animation-timeline` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `animation-timeline` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(animationTimeline: AnimationTimeline.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class AnimationTimeline extends PageDecorationValue {
  const AnimationTimeline._(super.value) : super._();
  static const auto = AnimationTimeline._('auto');
  static const none = AnimationTimeline._('none');
  static const inherit = AnimationTimeline._('inherit');
  static const initial = AnimationTimeline._('initial');
  static const unset = AnimationTimeline._('unset');
  static const revert = AnimationTimeline._('revert');
  static const revertLayer = AnimationTimeline._('revert-layer');
}
