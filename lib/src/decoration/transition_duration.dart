part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `transition-duration` style property.
///
/// [🇹🇷] `transition-duration` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `transition-duration` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(transitionDuration: TransitionDuration.inherit)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class TransitionDuration extends PageDecorationValue {
  const TransitionDuration._(super.value) : super._();
  static const inherit = TransitionDuration._('inherit');
  static const initial = TransitionDuration._('initial');
  static const unset = TransitionDuration._('unset');
  static const revert = TransitionDuration._('revert');
  static const revertLayer = TransitionDuration._('revert-layer');

  factory TransitionDuration.seconds(num value) =>
      TransitionDuration._('${_cssNumber(value, min: 0)}s');

  factory TransitionDuration.milliseconds(num value) =>
      TransitionDuration._('${_cssNumber(value, min: 0)}ms');
}
