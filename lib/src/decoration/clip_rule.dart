part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `clip-rule` style property.
///
/// [🇹🇷] `clip-rule` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `clip-rule` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(clipRule: ClipRule.nonzero)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ClipRule extends PageDecorationValue {
  const ClipRule._(super.value) : super._();
  static const nonzero = ClipRule._('nonzero');
  static const evenodd = ClipRule._('evenodd');
  static const inherit = ClipRule._('inherit');
  static const initial = ClipRule._('initial');
  static const unset = ClipRule._('unset');
  static const revert = ClipRule._('revert');
  static const revertLayer = ClipRule._('revert-layer');
}
