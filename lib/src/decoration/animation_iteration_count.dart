part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `animation-iteration-count` style property.
///
/// [🇹🇷] `animation-iteration-count` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `animation-iteration-count` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(animationIterationCount: AnimationIterationCount.number(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class AnimationIterationCount extends PageDecorationValue {
  const AnimationIterationCount._(super.value) : super._();
  static const infinite = AnimationIterationCount._('infinite');
  static const inherit = AnimationIterationCount._('inherit');
  static const initial = AnimationIterationCount._('initial');
  static const unset = AnimationIterationCount._('unset');
  static const revert = AnimationIterationCount._('revert');
  static const revertLayer = AnimationIterationCount._('revert-layer');

  factory AnimationIterationCount.number(num value) =>
      AnimationIterationCount._(_cssNumber(value));
}
