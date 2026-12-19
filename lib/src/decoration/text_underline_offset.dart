part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `text-underline-offset` style property.
///
/// [🇹🇷] `text-underline-offset` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `text-underline-offset` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(textUnderlineOffset: TextUnderlineOffset.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class TextUnderlineOffset extends PageDecorationValue {
  const TextUnderlineOffset._(super.value) : super._();
  static const auto = TextUnderlineOffset._('auto');
  static const inherit = TextUnderlineOffset._('inherit');
  static const initial = TextUnderlineOffset._('initial');
  static const unset = TextUnderlineOffset._('unset');
  static const revert = TextUnderlineOffset._('revert');
  static const revertLayer = TextUnderlineOffset._('revert-layer');

  factory TextUnderlineOffset.px(num value) =>
      TextUnderlineOffset._('${_cssNumber(value)}px');
  factory TextUnderlineOffset.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      TextUnderlineOffset.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory TextUnderlineOffset.percent(num value) =>
      TextUnderlineOffset._('${_cssNumber(value)}%');

  factory TextUnderlineOffset.em(num value) =>
      TextUnderlineOffset._('${_cssNumber(value)}em');

  factory TextUnderlineOffset.rem(num value) =>
      TextUnderlineOffset._('${_cssNumber(value)}rem');

  factory TextUnderlineOffset.vw(num value) =>
      TextUnderlineOffset._('${_cssNumber(value)}vw');

  factory TextUnderlineOffset.vh(num value) =>
      TextUnderlineOffset._('${_cssNumber(value)}vh');

  factory TextUnderlineOffset.dvw(num value) =>
      TextUnderlineOffset._('${_cssNumber(value)}dvw');

  factory TextUnderlineOffset.dvh(num value) =>
      TextUnderlineOffset._('${_cssNumber(value)}dvh');

  factory TextUnderlineOffset.vmin(num value) =>
      TextUnderlineOffset._('${_cssNumber(value)}vmin');

  factory TextUnderlineOffset.vmax(num value) =>
      TextUnderlineOffset._('${_cssNumber(value)}vmax');

  factory TextUnderlineOffset.ch(num value) =>
      TextUnderlineOffset._('${_cssNumber(value)}ch');

  factory TextUnderlineOffset.pt(num value) =>
      TextUnderlineOffset._('${_cssNumber(value)}pt');
}
