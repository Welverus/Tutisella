part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `scroll-margin-inline-end` style property.
///
/// [🇹🇷] `scroll-margin-inline-end` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `scroll-margin-inline-end` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(scrollMarginInlineEnd: ScrollMarginInlineEnd.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ScrollMarginInlineEnd extends PageDecorationValue {
  const ScrollMarginInlineEnd._(super.value) : super._();
  static const inherit = ScrollMarginInlineEnd._('inherit');
  static const initial = ScrollMarginInlineEnd._('initial');
  static const unset = ScrollMarginInlineEnd._('unset');
  static const revert = ScrollMarginInlineEnd._('revert');
  static const revertLayer = ScrollMarginInlineEnd._('revert-layer');

  factory ScrollMarginInlineEnd.px(num value) =>
      ScrollMarginInlineEnd._('${_cssNumber(value)}px');
  factory ScrollMarginInlineEnd.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      ScrollMarginInlineEnd.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory ScrollMarginInlineEnd.em(num value) =>
      ScrollMarginInlineEnd._('${_cssNumber(value)}em');

  factory ScrollMarginInlineEnd.rem(num value) =>
      ScrollMarginInlineEnd._('${_cssNumber(value)}rem');

  factory ScrollMarginInlineEnd.vw(num value) =>
      ScrollMarginInlineEnd._('${_cssNumber(value)}vw');

  factory ScrollMarginInlineEnd.vh(num value) =>
      ScrollMarginInlineEnd._('${_cssNumber(value)}vh');

  factory ScrollMarginInlineEnd.dvw(num value) =>
      ScrollMarginInlineEnd._('${_cssNumber(value)}dvw');

  factory ScrollMarginInlineEnd.dvh(num value) =>
      ScrollMarginInlineEnd._('${_cssNumber(value)}dvh');

  factory ScrollMarginInlineEnd.vmin(num value) =>
      ScrollMarginInlineEnd._('${_cssNumber(value)}vmin');

  factory ScrollMarginInlineEnd.vmax(num value) =>
      ScrollMarginInlineEnd._('${_cssNumber(value)}vmax');

  factory ScrollMarginInlineEnd.ch(num value) =>
      ScrollMarginInlineEnd._('${_cssNumber(value)}ch');

  factory ScrollMarginInlineEnd.pt(num value) =>
      ScrollMarginInlineEnd._('${_cssNumber(value)}pt');
}
