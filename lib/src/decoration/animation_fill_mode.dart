part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `animation-fill-mode` style property.
///
/// [🇹🇷] `animation-fill-mode` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `animation-fill-mode` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(animationFillMode: AnimationFillMode.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class AnimationFillMode extends PageDecorationValue {
  const AnimationFillMode._(super.value) : super._();
  static const none = AnimationFillMode._('none');
  static const forwards = AnimationFillMode._('forwards');
  static const backwards = AnimationFillMode._('backwards');
  static const both = AnimationFillMode._('both');
  static const inherit = AnimationFillMode._('inherit');
  static const initial = AnimationFillMode._('initial');
  static const unset = AnimationFillMode._('unset');
  static const revert = AnimationFillMode._('revert');
  static const revertLayer = AnimationFillMode._('revert-layer');
}
