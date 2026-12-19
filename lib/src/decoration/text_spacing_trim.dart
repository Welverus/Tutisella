part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `text-spacing-trim` style property.
///
/// [🇹🇷] `text-spacing-trim` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `text-spacing-trim` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(textSpacingTrim: TextSpacingTrim.spaceAll)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class TextSpacingTrim extends PageDecorationValue {
  const TextSpacingTrim._(super.value) : super._();
  static const spaceAll = TextSpacingTrim._('space-all');
  static const normal = TextSpacingTrim._('normal');
  static const spaceFirst = TextSpacingTrim._('space-first');
  static const trimStart = TextSpacingTrim._('trim-start');
  static const inherit = TextSpacingTrim._('inherit');
  static const initial = TextSpacingTrim._('initial');
  static const unset = TextSpacingTrim._('unset');
  static const revert = TextSpacingTrim._('revert');
  static const revertLayer = TextSpacingTrim._('revert-layer');
}
