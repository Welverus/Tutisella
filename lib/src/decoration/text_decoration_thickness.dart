part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `text-decoration-thickness` style property.
///
/// [🇹🇷] `text-decoration-thickness` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `text-decoration-thickness` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(textDecorationThickness: TextDecorationThickness.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class TextDecorationThickness extends PageDecorationValue {
  const TextDecorationThickness._(super.value) : super._();
  static const auto = TextDecorationThickness._('auto');
  static const fromFont = TextDecorationThickness._('from-font');
  static const inherit = TextDecorationThickness._('inherit');
  static const initial = TextDecorationThickness._('initial');
  static const unset = TextDecorationThickness._('unset');
  static const revert = TextDecorationThickness._('revert');
  static const revertLayer = TextDecorationThickness._('revert-layer');

  factory TextDecorationThickness.px(num value) =>
      TextDecorationThickness._('${_cssNumber(value)}px');
  factory TextDecorationThickness.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      TextDecorationThickness.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory TextDecorationThickness.percent(num value) =>
      TextDecorationThickness._('${_cssNumber(value)}%');

  factory TextDecorationThickness.em(num value) =>
      TextDecorationThickness._('${_cssNumber(value)}em');

  factory TextDecorationThickness.rem(num value) =>
      TextDecorationThickness._('${_cssNumber(value)}rem');

  factory TextDecorationThickness.vw(num value) =>
      TextDecorationThickness._('${_cssNumber(value)}vw');

  factory TextDecorationThickness.vh(num value) =>
      TextDecorationThickness._('${_cssNumber(value)}vh');

  factory TextDecorationThickness.dvw(num value) =>
      TextDecorationThickness._('${_cssNumber(value)}dvw');

  factory TextDecorationThickness.dvh(num value) =>
      TextDecorationThickness._('${_cssNumber(value)}dvh');

  factory TextDecorationThickness.vmin(num value) =>
      TextDecorationThickness._('${_cssNumber(value)}vmin');

  factory TextDecorationThickness.vmax(num value) =>
      TextDecorationThickness._('${_cssNumber(value)}vmax');

  factory TextDecorationThickness.ch(num value) =>
      TextDecorationThickness._('${_cssNumber(value)}ch');

  factory TextDecorationThickness.pt(num value) =>
      TextDecorationThickness._('${_cssNumber(value)}pt');
}
