part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `moz-user-input` style property.
///
/// [🇹🇷] `moz-user-input` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `moz-user-input` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(mozUserInput: MozUserInput.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MozUserInput extends PageDecorationValue {
  const MozUserInput._(super.value) : super._();
  static const auto = MozUserInput._('auto');
  static const none = MozUserInput._('none');
  static const enabled = MozUserInput._('enabled');
  static const disabled = MozUserInput._('disabled');
  static const inherit = MozUserInput._('inherit');
  static const initial = MozUserInput._('initial');
  static const unset = MozUserInput._('unset');
  static const revert = MozUserInput._('revert');
  static const revertLayer = MozUserInput._('revert-layer');
}
