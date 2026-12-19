part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `interest-delay-end` style property.
///
/// [🇹🇷] `interest-delay-end` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `interest-delay-end` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(interestDelayEnd: InterestDelayEnd.normal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class InterestDelayEnd extends PageDecorationValue {
  const InterestDelayEnd._(super.value) : super._();
  static const normal = InterestDelayEnd._('normal');
  static const inherit = InterestDelayEnd._('inherit');
  static const initial = InterestDelayEnd._('initial');
  static const unset = InterestDelayEnd._('unset');
  static const revert = InterestDelayEnd._('revert');
  static const revertLayer = InterestDelayEnd._('revert-layer');

  factory InterestDelayEnd.seconds(num value) =>
      InterestDelayEnd._('${_cssNumber(value)}s');

  factory InterestDelayEnd.milliseconds(num value) =>
      InterestDelayEnd._('${_cssNumber(value)}ms');
}
