part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `interest-delay` style property.
///
/// [🇹🇷] `interest-delay` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `interest-delay` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(interestDelay: InterestDelay.normal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class InterestDelay extends PageDecorationValue {
  const InterestDelay._(super.value) : super._();
  static const normal = InterestDelay._('normal');
  static const inherit = InterestDelay._('inherit');
  static const initial = InterestDelay._('initial');
  static const unset = InterestDelay._('unset');
  static const revert = InterestDelay._('revert');
  static const revertLayer = InterestDelay._('revert-layer');

  factory InterestDelay.seconds(num value) =>
      InterestDelay._('${_cssNumber(value)}s');

  factory InterestDelay.milliseconds(num value) =>
      InterestDelay._('${_cssNumber(value)}ms');
}
