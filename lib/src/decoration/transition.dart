part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `transition` style property.
///
/// [🇹🇷] `transition` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `transition` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(transition: Transition.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Transition extends PageDecorationValue {
  const Transition._(super.value) : super._();
  static const none = Transition._('none');
  static const all = Transition._('all');
  static const linear = Transition._('linear');
  static const ease = Transition._('ease');
  static const easeIn = Transition._('ease-in');
  static const easeOut = Transition._('ease-out');
  static const easeInOut = Transition._('ease-in-out');
  static const stepStart = Transition._('step-start');
  static const stepEnd = Transition._('step-end');
  static const jumpStart = Transition._('jump-start');
  static const jumpEnd = Transition._('jump-end');
  static const jumpNone = Transition._('jump-none');
  static const jumpBoth = Transition._('jump-both');
  static const start = Transition._('start');
  static const end = Transition._('end');
  static const normal = Transition._('normal');
  static const allowDiscrete = Transition._('allow-discrete');
  static const inherit = Transition._('inherit');
  static const initial = Transition._('initial');
  static const unset = Transition._('unset');
  static const revert = Transition._('revert');
  static const revertLayer = Transition._('revert-layer');

  factory Transition.seconds(num value) =>
      Transition._('${_cssNumber(value)}s');

  factory Transition.milliseconds(num value) =>
      Transition._('${_cssNumber(value)}ms');

  factory Transition.of({
    TransitionProperty property = TransitionProperty.all,
    required TransitionDuration duration,
    TransitionTimingFunction timing = TransitionTimingFunction.ease,
    TransitionDelay? delay,
  }) => Transition._(
    '${_cssConcrete(property)} ${_cssConcrete(duration)} ${_cssConcrete(timing)}${delay == null ? '' : ' ${_cssConcrete(delay)}'}',
  );

  factory Transition.combine(List<Transition> transitions) => Transition._(
    transitions.isEmpty ? 'none' : _cssCompound(transitions, ', '),
  );
}
