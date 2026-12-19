part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `text-indent` style property.
///
/// [🇹🇷] `text-indent` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `text-indent` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(textIndent: TextIndent.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class TextIndent extends PageDecorationValue {
  const TextIndent._(super.value) : super._();
  static const inherit = TextIndent._('inherit');
  static const initial = TextIndent._('initial');
  static const unset = TextIndent._('unset');
  static const revert = TextIndent._('revert');
  static const revertLayer = TextIndent._('revert-layer');

  factory TextIndent.px(num value) => TextIndent._('${_cssNumber(value)}px');
  factory TextIndent.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      TextIndent.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory TextIndent.percent(num value) =>
      TextIndent._('${_cssNumber(value)}%');

  factory TextIndent.em(num value) => TextIndent._('${_cssNumber(value)}em');

  factory TextIndent.rem(num value) => TextIndent._('${_cssNumber(value)}rem');

  factory TextIndent.vw(num value) => TextIndent._('${_cssNumber(value)}vw');

  factory TextIndent.vh(num value) => TextIndent._('${_cssNumber(value)}vh');

  factory TextIndent.dvw(num value) => TextIndent._('${_cssNumber(value)}dvw');

  factory TextIndent.dvh(num value) => TextIndent._('${_cssNumber(value)}dvh');

  factory TextIndent.vmin(num value) =>
      TextIndent._('${_cssNumber(value)}vmin');

  factory TextIndent.vmax(num value) =>
      TextIndent._('${_cssNumber(value)}vmax');

  factory TextIndent.ch(num value) => TextIndent._('${_cssNumber(value)}ch');

  factory TextIndent.pt(num value) => TextIndent._('${_cssNumber(value)}pt');
}
