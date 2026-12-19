part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `font-family` style property.
///
/// [🇹🇷] `font-family` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `font-family` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(fontFamily: FontFamily.named("custom"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class FontFamily extends PageDecorationValue {
  const FontFamily._(super.value) : super._();
  static const kai = FontFamily._('kai');
  static const fangsong = FontFamily._('fangsong');
  static const nastaliq = FontFamily._('nastaliq');
  static const serif = FontFamily._('serif');
  static const sansSerif = FontFamily._('sans-serif');
  static const systemUi = FontFamily._('system-ui');
  static const cursive = FontFamily._('cursive');
  static const fantasy = FontFamily._('fantasy');
  static const math = FontFamily._('math');
  static const monospace = FontFamily._('monospace');
  static const uiSerif = FontFamily._('ui-serif');
  static const uiSansSerif = FontFamily._('ui-sans-serif');
  static const uiMonospace = FontFamily._('ui-monospace');
  static const uiRounded = FontFamily._('ui-rounded');
  static const blinkMacSystemFont = FontFamily._('BlinkMacSystemFont');
  static const inherit = FontFamily._('inherit');
  static const initial = FontFamily._('initial');
  static const unset = FontFamily._('unset');
  static const revert = FontFamily._('revert');
  static const revertLayer = FontFamily._('revert-layer');

  factory FontFamily.named(String name) {
    if (name.trim().isEmpty) {
      log.warning(
        'Yazı tipi adı boş olamaz. system-ui kullanılıyor.',
        sender: 'CSS',
      );
      return systemUi;
    }
    final quoted = _cssUrl(name);
    return FontFamily._(quoted.substring(4, quoted.length - 1));
  }

  factory FontFamily.fallbacks(List<FontFamily> families) =>
      FontFamily._(_cssCompound(families, ', '));
}
