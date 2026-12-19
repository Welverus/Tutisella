part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `text-shadow` style property.
///
/// [🇹🇷] `text-shadow` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `text-shadow` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(textShadow: TextShadow.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class TextShadow extends PageDecorationValue {
  const TextShadow._(super.value) : super._();
  static const none = TextShadow._('none');
  static const inherit = TextShadow._('inherit');
  static const initial = TextShadow._('initial');
  static const unset = TextShadow._('unset');
  static const revert = TextShadow._('revert');
  static const revertLayer = TextShadow._('revert-layer');

  factory TextShadow.offset({
    required num x,
    required num y,
    num blur = 0,
    Color color = Color.currentColor,
  }) => TextShadow._(_cssShadow(x, y, blur, color));

  factory TextShadow.combine(List<TextShadow> shadows) =>
      TextShadow._(shadows.isEmpty ? 'none' : _cssCompound(shadows, ', '));
}
