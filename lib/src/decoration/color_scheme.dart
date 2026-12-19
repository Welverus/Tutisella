part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `color-scheme` style property.
///
/// [🇹🇷] `color-scheme` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `color-scheme` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(colorScheme: ColorScheme.normal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ColorScheme extends PageDecorationValue {
  const ColorScheme._(super.value) : super._();
  static const normal = ColorScheme._('normal');
  static const light = ColorScheme._('light');
  static const dark = ColorScheme._('dark');
  static const lightDark = ColorScheme._('light dark');
  static const onlyLight = ColorScheme._('only light');
  static const onlyDark = ColorScheme._('only dark');
  static const inherit = ColorScheme._('inherit');
  static const initial = ColorScheme._('initial');
  static const unset = ColorScheme._('unset');
  static const revert = ColorScheme._('revert');
  static const revertLayer = ColorScheme._('revert-layer');
}
