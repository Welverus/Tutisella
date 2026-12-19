part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `animation-play-state` style property.
///
/// [🇹🇷] `animation-play-state` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `animation-play-state` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(animationPlayState: AnimationPlayState.running)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class AnimationPlayState extends PageDecorationValue {
  const AnimationPlayState._(super.value) : super._();
  static const running = AnimationPlayState._('running');
  static const paused = AnimationPlayState._('paused');
  static const inherit = AnimationPlayState._('inherit');
  static const initial = AnimationPlayState._('initial');
  static const unset = AnimationPlayState._('unset');
  static const revert = AnimationPlayState._('revert');
  static const revertLayer = AnimationPlayState._('revert-layer');
}
