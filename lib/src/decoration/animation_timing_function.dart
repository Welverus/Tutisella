part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `animation-timing-function` style property.
///
/// [🇹🇷] `animation-timing-function` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `animation-timing-function` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(animationTimingFunction: AnimationTimingFunction.linear)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class AnimationTimingFunction extends PageDecorationValue {
  const AnimationTimingFunction._(super.value) : super._();
  static const linear = AnimationTimingFunction._('linear');
  static const ease = AnimationTimingFunction._('ease');
  static const easeIn = AnimationTimingFunction._('ease-in');
  static const easeOut = AnimationTimingFunction._('ease-out');
  static const easeInOut = AnimationTimingFunction._('ease-in-out');
  static const stepStart = AnimationTimingFunction._('step-start');
  static const stepEnd = AnimationTimingFunction._('step-end');
  static const inherit = AnimationTimingFunction._('inherit');
  static const initial = AnimationTimingFunction._('initial');
  static const unset = AnimationTimingFunction._('unset');
  static const revert = AnimationTimingFunction._('revert');
  static const revertLayer = AnimationTimingFunction._('revert-layer');

  factory AnimationTimingFunction.cubicBezier(
    num x1,
    num y1,
    num x2,
    num y2,
  ) => AnimationTimingFunction._(
    'cubic-bezier(${_cssNumber(x1, min: 0, max: 1)}, ${_cssNumber(y1)}, ${_cssNumber(x2, min: 0, max: 1)}, ${_cssNumber(y2)})',
  );

  factory AnimationTimingFunction.steps(
    int count, {
    StepPosition position = StepPosition.end,
  }) {
    final minimum = position == StepPosition.jumpNone ? 2 : 1;
    if (count < minimum) {
      log.warning(
        'Adım sayısı en az $minimum olmalı. linear kullanılıyor.',
        sender: 'CSS',
      );
      return linear;
    }
    return AnimationTimingFunction._('steps($count, ${position.toCss()})');
  }
}
