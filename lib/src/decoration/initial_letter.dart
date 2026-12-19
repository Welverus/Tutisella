part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `initial-letter` style property.
///
/// [🇹🇷] `initial-letter` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `initial-letter` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(initialLetter: InitialLetter.number(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class InitialLetter extends PageDecorationValue {
  const InitialLetter._(super.value) : super._();
  static const normal = InitialLetter._('normal');
  static const inherit = InitialLetter._('inherit');
  static const initial = InitialLetter._('initial');
  static const unset = InitialLetter._('unset');
  static const revert = InitialLetter._('revert');
  static const revertLayer = InitialLetter._('revert-layer');

  factory InitialLetter.number(num value) => InitialLetter._(_cssNumber(value));
}
