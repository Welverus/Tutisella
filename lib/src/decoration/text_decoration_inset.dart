part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `text-decoration-inset` style property.
///
/// [🇹🇷] `text-decoration-inset` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `text-decoration-inset` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(textDecorationInset: TextDecorationInset.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class TextDecorationInset extends PageDecorationValue {
  const TextDecorationInset._(super.value) : super._();
  static const auto = TextDecorationInset._('auto');
  static const inherit = TextDecorationInset._('inherit');
  static const initial = TextDecorationInset._('initial');
  static const unset = TextDecorationInset._('unset');
  static const revert = TextDecorationInset._('revert');
  static const revertLayer = TextDecorationInset._('revert-layer');

  factory TextDecorationInset.px(num value) =>
      TextDecorationInset._('${_cssNumber(value)}px');
  factory TextDecorationInset.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      TextDecorationInset.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory TextDecorationInset.em(num value) =>
      TextDecorationInset._('${_cssNumber(value)}em');

  factory TextDecorationInset.rem(num value) =>
      TextDecorationInset._('${_cssNumber(value)}rem');

  factory TextDecorationInset.vw(num value) =>
      TextDecorationInset._('${_cssNumber(value)}vw');

  factory TextDecorationInset.vh(num value) =>
      TextDecorationInset._('${_cssNumber(value)}vh');

  factory TextDecorationInset.dvw(num value) =>
      TextDecorationInset._('${_cssNumber(value)}dvw');

  factory TextDecorationInset.dvh(num value) =>
      TextDecorationInset._('${_cssNumber(value)}dvh');

  factory TextDecorationInset.vmin(num value) =>
      TextDecorationInset._('${_cssNumber(value)}vmin');

  factory TextDecorationInset.vmax(num value) =>
      TextDecorationInset._('${_cssNumber(value)}vmax');

  factory TextDecorationInset.ch(num value) =>
      TextDecorationInset._('${_cssNumber(value)}ch');

  factory TextDecorationInset.pt(num value) =>
      TextDecorationInset._('${_cssNumber(value)}pt');
}
