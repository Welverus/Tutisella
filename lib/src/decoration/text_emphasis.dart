part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `text-emphasis` style property.
///
/// [🇹🇷] `text-emphasis` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `text-emphasis` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(textEmphasis: TextEmphasis.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class TextEmphasis extends PageDecorationValue {
  const TextEmphasis._(super.value) : super._();
  static const none = TextEmphasis._('none');
  static const filled = TextEmphasis._('filled');
  static const open = TextEmphasis._('open');
  static const dot = TextEmphasis._('dot');
  static const circle = TextEmphasis._('circle');
  static const doubleCircle = TextEmphasis._('double-circle');
  static const triangle = TextEmphasis._('triangle');
  static const sesame = TextEmphasis._('sesame');
  static const inherit = TextEmphasis._('inherit');
  static const initial = TextEmphasis._('initial');
  static const unset = TextEmphasis._('unset');
  static const revert = TextEmphasis._('revert');
  static const revertLayer = TextEmphasis._('revert-layer');
}
