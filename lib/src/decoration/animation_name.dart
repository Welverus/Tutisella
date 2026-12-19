part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `animation-name` style property.
///
/// [🇹🇷] `animation-name` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `animation-name` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(animationName: AnimationName.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class AnimationName extends PageDecorationValue {
  const AnimationName._(super.value) : super._();
  static const none = AnimationName._('none');
  static const inherit = AnimationName._('inherit');
  static const initial = AnimationName._('initial');
  static const unset = AnimationName._('unset');
  static const revert = AnimationName._('revert');
  static const revertLayer = AnimationName._('revert-layer');
}
