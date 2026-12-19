part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `scroll-margin-inline-start` style property.
///
/// [🇹🇷] `scroll-margin-inline-start` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `scroll-margin-inline-start` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(scrollMarginInlineStart: ScrollMarginInlineStart.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ScrollMarginInlineStart extends PageDecorationValue {
  const ScrollMarginInlineStart._(super.value) : super._();
  static const inherit = ScrollMarginInlineStart._('inherit');
  static const initial = ScrollMarginInlineStart._('initial');
  static const unset = ScrollMarginInlineStart._('unset');
  static const revert = ScrollMarginInlineStart._('revert');
  static const revertLayer = ScrollMarginInlineStart._('revert-layer');

  factory ScrollMarginInlineStart.px(num value) =>
      ScrollMarginInlineStart._('${_cssNumber(value)}px');
  factory ScrollMarginInlineStart.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      ScrollMarginInlineStart.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory ScrollMarginInlineStart.em(num value) =>
      ScrollMarginInlineStart._('${_cssNumber(value)}em');

  factory ScrollMarginInlineStart.rem(num value) =>
      ScrollMarginInlineStart._('${_cssNumber(value)}rem');

  factory ScrollMarginInlineStart.vw(num value) =>
      ScrollMarginInlineStart._('${_cssNumber(value)}vw');

  factory ScrollMarginInlineStart.vh(num value) =>
      ScrollMarginInlineStart._('${_cssNumber(value)}vh');

  factory ScrollMarginInlineStart.dvw(num value) =>
      ScrollMarginInlineStart._('${_cssNumber(value)}dvw');

  factory ScrollMarginInlineStart.dvh(num value) =>
      ScrollMarginInlineStart._('${_cssNumber(value)}dvh');

  factory ScrollMarginInlineStart.vmin(num value) =>
      ScrollMarginInlineStart._('${_cssNumber(value)}vmin');

  factory ScrollMarginInlineStart.vmax(num value) =>
      ScrollMarginInlineStart._('${_cssNumber(value)}vmax');

  factory ScrollMarginInlineStart.ch(num value) =>
      ScrollMarginInlineStart._('${_cssNumber(value)}ch');

  factory ScrollMarginInlineStart.pt(num value) =>
      ScrollMarginInlineStart._('${_cssNumber(value)}pt');
}
