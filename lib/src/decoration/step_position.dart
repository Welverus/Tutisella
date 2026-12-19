part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `step-position` style property.
///
/// [🇹🇷] `step-position` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `step-position` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// StepPosition.start
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class StepPosition extends PageDecorationValue {
  const StepPosition._(super.value) : super._();
  static const start = StepPosition._('start');
  static const end = StepPosition._('end');
  static const jumpStart = StepPosition._('jump-start');
  static const jumpEnd = StepPosition._('jump-end');
  static const jumpNone = StepPosition._('jump-none');
  static const jumpBoth = StepPosition._('jump-both');
}
