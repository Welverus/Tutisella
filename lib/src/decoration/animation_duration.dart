part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `animation-duration` style property.
///
/// [🇹🇷] `animation-duration` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `animation-duration` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(animationDuration: AnimationDuration.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class AnimationDuration extends PageDecorationValue {
  const AnimationDuration._(super.value) : super._();
  static const auto = AnimationDuration._('auto');
  static const inherit = AnimationDuration._('inherit');
  static const initial = AnimationDuration._('initial');
  static const unset = AnimationDuration._('unset');
  static const revert = AnimationDuration._('revert');
  static const revertLayer = AnimationDuration._('revert-layer');

  factory AnimationDuration.seconds(num value) =>
      AnimationDuration._('${_cssNumber(value, min: 0)}s');

  factory AnimationDuration.milliseconds(num value) =>
      AnimationDuration._('${_cssNumber(value, min: 0)}ms');
}
