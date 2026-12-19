part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `transition-behavior` style property.
///
/// [🇹🇷] `transition-behavior` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `transition-behavior` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(transitionBehavior: TransitionBehavior.normal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class TransitionBehavior extends PageDecorationValue {
  const TransitionBehavior._(super.value) : super._();
  static const normal = TransitionBehavior._('normal');
  static const allowDiscrete = TransitionBehavior._('allow-discrete');
  static const inherit = TransitionBehavior._('inherit');
  static const initial = TransitionBehavior._('initial');
  static const unset = TransitionBehavior._('unset');
  static const revert = TransitionBehavior._('revert');
  static const revertLayer = TransitionBehavior._('revert-layer');
}
