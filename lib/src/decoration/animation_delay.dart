part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `animation-delay` style property.
///
/// [🇹🇷] `animation-delay` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `animation-delay` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(animationDelay: AnimationDelay.inherit)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class AnimationDelay extends PageDecorationValue {
  const AnimationDelay._(super.value) : super._();
  static const inherit = AnimationDelay._('inherit');
  static const initial = AnimationDelay._('initial');
  static const unset = AnimationDelay._('unset');
  static const revert = AnimationDelay._('revert');
  static const revertLayer = AnimationDelay._('revert-layer');

  factory AnimationDelay.seconds(num value) =>
      AnimationDelay._('${_cssNumber(value)}s');

  factory AnimationDelay.milliseconds(num value) =>
      AnimationDelay._('${_cssNumber(value)}ms');
}
