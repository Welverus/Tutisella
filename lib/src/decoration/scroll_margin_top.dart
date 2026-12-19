part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `scroll-margin-top` style property.
///
/// [🇹🇷] `scroll-margin-top` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `scroll-margin-top` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(scrollMarginTop: ScrollMarginTop.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ScrollMarginTop extends PageDecorationValue {
  const ScrollMarginTop._(super.value) : super._();
  static const inherit = ScrollMarginTop._('inherit');
  static const initial = ScrollMarginTop._('initial');
  static const unset = ScrollMarginTop._('unset');
  static const revert = ScrollMarginTop._('revert');
  static const revertLayer = ScrollMarginTop._('revert-layer');

  factory ScrollMarginTop.px(num value) =>
      ScrollMarginTop._('${_cssNumber(value)}px');
  factory ScrollMarginTop.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      ScrollMarginTop.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory ScrollMarginTop.em(num value) =>
      ScrollMarginTop._('${_cssNumber(value)}em');

  factory ScrollMarginTop.rem(num value) =>
      ScrollMarginTop._('${_cssNumber(value)}rem');

  factory ScrollMarginTop.vw(num value) =>
      ScrollMarginTop._('${_cssNumber(value)}vw');

  factory ScrollMarginTop.vh(num value) =>
      ScrollMarginTop._('${_cssNumber(value)}vh');

  factory ScrollMarginTop.dvw(num value) =>
      ScrollMarginTop._('${_cssNumber(value)}dvw');

  factory ScrollMarginTop.dvh(num value) =>
      ScrollMarginTop._('${_cssNumber(value)}dvh');

  factory ScrollMarginTop.vmin(num value) =>
      ScrollMarginTop._('${_cssNumber(value)}vmin');

  factory ScrollMarginTop.vmax(num value) =>
      ScrollMarginTop._('${_cssNumber(value)}vmax');

  factory ScrollMarginTop.ch(num value) =>
      ScrollMarginTop._('${_cssNumber(value)}ch');

  factory ScrollMarginTop.pt(num value) =>
      ScrollMarginTop._('${_cssNumber(value)}pt');
}
