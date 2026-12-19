part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `scroll-margin-left` style property.
///
/// [🇹🇷] `scroll-margin-left` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `scroll-margin-left` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(scrollMarginLeft: ScrollMarginLeft.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ScrollMarginLeft extends PageDecorationValue {
  const ScrollMarginLeft._(super.value) : super._();
  static const inherit = ScrollMarginLeft._('inherit');
  static const initial = ScrollMarginLeft._('initial');
  static const unset = ScrollMarginLeft._('unset');
  static const revert = ScrollMarginLeft._('revert');
  static const revertLayer = ScrollMarginLeft._('revert-layer');

  factory ScrollMarginLeft.px(num value) =>
      ScrollMarginLeft._('${_cssNumber(value)}px');
  factory ScrollMarginLeft.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      ScrollMarginLeft.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory ScrollMarginLeft.em(num value) =>
      ScrollMarginLeft._('${_cssNumber(value)}em');

  factory ScrollMarginLeft.rem(num value) =>
      ScrollMarginLeft._('${_cssNumber(value)}rem');

  factory ScrollMarginLeft.vw(num value) =>
      ScrollMarginLeft._('${_cssNumber(value)}vw');

  factory ScrollMarginLeft.vh(num value) =>
      ScrollMarginLeft._('${_cssNumber(value)}vh');

  factory ScrollMarginLeft.dvw(num value) =>
      ScrollMarginLeft._('${_cssNumber(value)}dvw');

  factory ScrollMarginLeft.dvh(num value) =>
      ScrollMarginLeft._('${_cssNumber(value)}dvh');

  factory ScrollMarginLeft.vmin(num value) =>
      ScrollMarginLeft._('${_cssNumber(value)}vmin');

  factory ScrollMarginLeft.vmax(num value) =>
      ScrollMarginLeft._('${_cssNumber(value)}vmax');

  factory ScrollMarginLeft.ch(num value) =>
      ScrollMarginLeft._('${_cssNumber(value)}ch');

  factory ScrollMarginLeft.pt(num value) =>
      ScrollMarginLeft._('${_cssNumber(value)}pt');
}
