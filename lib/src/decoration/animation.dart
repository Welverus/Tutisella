part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `animation` style property.
///
/// [🇹🇷] `animation` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `animation` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(animation: Animation.number(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Animation extends PageDecorationValue {
  const Animation._(super.value) : super._();
  static const auto = Animation._('auto');
  static const linear = Animation._('linear');
  static const ease = Animation._('ease');
  static const easeIn = Animation._('ease-in');
  static const easeOut = Animation._('ease-out');
  static const easeInOut = Animation._('ease-in-out');
  static const stepStart = Animation._('step-start');
  static const stepEnd = Animation._('step-end');
  static const jumpStart = Animation._('jump-start');
  static const jumpEnd = Animation._('jump-end');
  static const jumpNone = Animation._('jump-none');
  static const jumpBoth = Animation._('jump-both');
  static const start = Animation._('start');
  static const end = Animation._('end');
  static const infinite = Animation._('infinite');
  static const normal = Animation._('normal');
  static const reverse = Animation._('reverse');
  static const alternate = Animation._('alternate');
  static const alternateReverse = Animation._('alternate-reverse');
  static const none = Animation._('none');
  static const forwards = Animation._('forwards');
  static const backwards = Animation._('backwards');
  static const both = Animation._('both');
  static const running = Animation._('running');
  static const paused = Animation._('paused');
  static const root = Animation._('root');
  static const nearest = Animation._('nearest');
  static const self = Animation._('self');
  static const block = Animation._('block');
  static const inline = Animation._('inline');
  static const x = Animation._('x');
  static const y = Animation._('y');
  static const inherit = Animation._('inherit');
  static const initial = Animation._('initial');
  static const unset = Animation._('unset');
  static const revert = Animation._('revert');
  static const revertLayer = Animation._('revert-layer');

  factory Animation.number(num value) => Animation._(_cssNumber(value));

  factory Animation.seconds(num value) => Animation._('${_cssNumber(value)}s');

  factory Animation.milliseconds(num value) =>
      Animation._('${_cssNumber(value)}ms');
}
