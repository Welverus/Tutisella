part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `word-spacing` style property.
///
/// [🇹🇷] `word-spacing` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `word-spacing` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(wordSpacing: WordSpacing.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class WordSpacing extends PageDecorationValue {
  const WordSpacing._(super.value) : super._();
  static const normal = WordSpacing._('normal');
  static const inherit = WordSpacing._('inherit');
  static const initial = WordSpacing._('initial');
  static const unset = WordSpacing._('unset');
  static const revert = WordSpacing._('revert');
  static const revertLayer = WordSpacing._('revert-layer');

  factory WordSpacing.px(num value) => WordSpacing._('${_cssNumber(value)}px');
  factory WordSpacing.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      WordSpacing.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory WordSpacing.em(num value) => WordSpacing._('${_cssNumber(value)}em');

  factory WordSpacing.rem(num value) =>
      WordSpacing._('${_cssNumber(value)}rem');

  factory WordSpacing.vw(num value) => WordSpacing._('${_cssNumber(value)}vw');

  factory WordSpacing.vh(num value) => WordSpacing._('${_cssNumber(value)}vh');

  factory WordSpacing.dvw(num value) =>
      WordSpacing._('${_cssNumber(value)}dvw');

  factory WordSpacing.dvh(num value) =>
      WordSpacing._('${_cssNumber(value)}dvh');

  factory WordSpacing.vmin(num value) =>
      WordSpacing._('${_cssNumber(value)}vmin');

  factory WordSpacing.vmax(num value) =>
      WordSpacing._('${_cssNumber(value)}vmax');

  factory WordSpacing.ch(num value) => WordSpacing._('${_cssNumber(value)}ch');

  factory WordSpacing.pt(num value) => WordSpacing._('${_cssNumber(value)}pt');
}
