part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `box-shadow` style property.
///
/// [🇹🇷] `box-shadow` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `box-shadow` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(boxShadow: BoxShadow.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BoxShadow extends PageDecorationValue {
  const BoxShadow._(super.value) : super._();
  static const none = BoxShadow._('none');
  static const inherit = BoxShadow._('inherit');
  static const initial = BoxShadow._('initial');
  static const unset = BoxShadow._('unset');
  static const revert = BoxShadow._('revert');
  static const revertLayer = BoxShadow._('revert-layer');

  factory BoxShadow.offset({
    required num x,
    required num y,
    num blur = 0,
    Color color = Color.currentColor,
    num spread = 0,
    bool inset = false,
  }) =>
      BoxShadow._(_cssShadow(x, y, blur, color, spread: spread, inset: inset));

  factory BoxShadow.combine(List<BoxShadow> shadows) =>
      BoxShadow._(shadows.isEmpty ? 'none' : _cssCompound(shadows, ', '));
}
