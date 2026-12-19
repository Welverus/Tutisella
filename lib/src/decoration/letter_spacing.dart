part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `letter-spacing` style property.
///
/// [🇹🇷] `letter-spacing` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `letter-spacing` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(letterSpacing: LetterSpacing.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class LetterSpacing extends PageDecorationValue {
  const LetterSpacing._(super.value) : super._();
  static const normal = LetterSpacing._('normal');
  static const inherit = LetterSpacing._('inherit');
  static const initial = LetterSpacing._('initial');
  static const unset = LetterSpacing._('unset');
  static const revert = LetterSpacing._('revert');
  static const revertLayer = LetterSpacing._('revert-layer');

  factory LetterSpacing.px(num value) =>
      LetterSpacing._('${_cssNumber(value)}px');
  factory LetterSpacing.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      LetterSpacing.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory LetterSpacing.percent(num value) =>
      LetterSpacing._('${_cssNumber(value)}%');

  factory LetterSpacing.em(num value) =>
      LetterSpacing._('${_cssNumber(value)}em');

  factory LetterSpacing.rem(num value) =>
      LetterSpacing._('${_cssNumber(value)}rem');

  factory LetterSpacing.vw(num value) =>
      LetterSpacing._('${_cssNumber(value)}vw');

  factory LetterSpacing.vh(num value) =>
      LetterSpacing._('${_cssNumber(value)}vh');

  factory LetterSpacing.dvw(num value) =>
      LetterSpacing._('${_cssNumber(value)}dvw');

  factory LetterSpacing.dvh(num value) =>
      LetterSpacing._('${_cssNumber(value)}dvh');

  factory LetterSpacing.vmin(num value) =>
      LetterSpacing._('${_cssNumber(value)}vmin');

  factory LetterSpacing.vmax(num value) =>
      LetterSpacing._('${_cssNumber(value)}vmax');

  factory LetterSpacing.ch(num value) =>
      LetterSpacing._('${_cssNumber(value)}ch');

  factory LetterSpacing.pt(num value) =>
      LetterSpacing._('${_cssNumber(value)}pt');
}
