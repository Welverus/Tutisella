part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `interest-delay-start` style property.
///
/// [🇹🇷] `interest-delay-start` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `interest-delay-start` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(interestDelayStart: InterestDelayStart.normal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class InterestDelayStart extends PageDecorationValue {
  const InterestDelayStart._(super.value) : super._();
  static const normal = InterestDelayStart._('normal');
  static const inherit = InterestDelayStart._('inherit');
  static const initial = InterestDelayStart._('initial');
  static const unset = InterestDelayStart._('unset');
  static const revert = InterestDelayStart._('revert');
  static const revertLayer = InterestDelayStart._('revert-layer');

  factory InterestDelayStart.seconds(num value) =>
      InterestDelayStart._('${_cssNumber(value)}s');

  factory InterestDelayStart.milliseconds(num value) =>
      InterestDelayStart._('${_cssNumber(value)}ms');
}
