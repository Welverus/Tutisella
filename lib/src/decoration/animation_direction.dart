part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `animation-direction` style property.
///
/// [🇹🇷] `animation-direction` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `animation-direction` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(animationDirection: AnimationDirection.normal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class AnimationDirection extends PageDecorationValue {
  const AnimationDirection._(super.value) : super._();
  static const normal = AnimationDirection._('normal');
  static const reverse = AnimationDirection._('reverse');
  static const alternate = AnimationDirection._('alternate');
  static const alternateReverse = AnimationDirection._('alternate-reverse');
  static const inherit = AnimationDirection._('inherit');
  static const initial = AnimationDirection._('initial');
  static const unset = AnimationDirection._('unset');
  static const revert = AnimationDirection._('revert');
  static const revertLayer = AnimationDirection._('revert-layer');
}
