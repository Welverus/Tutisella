part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `font-kerning` style property.
///
/// [🇹🇷] `font-kerning` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `font-kerning` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(fontKerning: FontKerning.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class FontKerning extends PageDecorationValue {
  const FontKerning._(super.value) : super._();
  static const auto = FontKerning._('auto');
  static const normal = FontKerning._('normal');
  static const none = FontKerning._('none');
  static const inherit = FontKerning._('inherit');
  static const initial = FontKerning._('initial');
  static const unset = FontKerning._('unset');
  static const revert = FontKerning._('revert');
  static const revertLayer = FontKerning._('revert-layer');
}
