part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `clip` style property.
///
/// [🇹🇷] `clip` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `clip` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(clip: Clip.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Clip extends PageDecorationValue {
  const Clip._(super.value) : super._();
  static const auto = Clip._('auto');
  static const inherit = Clip._('inherit');
  static const initial = Clip._('initial');
  static const unset = Clip._('unset');
  static const revert = Clip._('revert');
  static const revertLayer = Clip._('revert-layer');
}
