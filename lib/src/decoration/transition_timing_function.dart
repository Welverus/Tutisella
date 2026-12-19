part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `transition-timing-function` style property.
///
/// [🇹🇷] `transition-timing-function` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `transition-timing-function` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(transitionTimingFunction: TransitionTimingFunction.linear)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class TransitionTimingFunction extends PageDecorationValue {
  const TransitionTimingFunction._(super.value) : super._();
  static const linear = TransitionTimingFunction._('linear');
  static const ease = TransitionTimingFunction._('ease');
  static const easeIn = TransitionTimingFunction._('ease-in');
  static const easeOut = TransitionTimingFunction._('ease-out');
  static const easeInOut = TransitionTimingFunction._('ease-in-out');
  static const stepStart = TransitionTimingFunction._('step-start');
  static const stepEnd = TransitionTimingFunction._('step-end');
  static const inherit = TransitionTimingFunction._('inherit');
  static const initial = TransitionTimingFunction._('initial');
  static const unset = TransitionTimingFunction._('unset');
  static const revert = TransitionTimingFunction._('revert');
  static const revertLayer = TransitionTimingFunction._('revert-layer');

  factory TransitionTimingFunction.cubicBezier(
    num x1,
    num y1,
    num x2,
    num y2,
  ) => TransitionTimingFunction._(
    'cubic-bezier(${_cssNumber(x1, min: 0, max: 1)}, ${_cssNumber(y1)}, ${_cssNumber(x2, min: 0, max: 1)}, ${_cssNumber(y2)})',
  );

  factory TransitionTimingFunction.steps(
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
    return TransitionTimingFunction._('steps($count, ${position.toCss()})');
  }
}
