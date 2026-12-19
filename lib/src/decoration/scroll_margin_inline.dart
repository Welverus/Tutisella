part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `scroll-margin-inline` style property.
///
/// [🇹🇷] `scroll-margin-inline` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `scroll-margin-inline` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(scrollMarginInline: ScrollMarginInline.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ScrollMarginInline extends PageDecorationValue {
  const ScrollMarginInline._(super.value) : super._();
  static const inherit = ScrollMarginInline._('inherit');
  static const initial = ScrollMarginInline._('initial');
  static const unset = ScrollMarginInline._('unset');
  static const revert = ScrollMarginInline._('revert');
  static const revertLayer = ScrollMarginInline._('revert-layer');

  factory ScrollMarginInline.px(num value) =>
      ScrollMarginInline._('${_cssNumber(value)}px');
  factory ScrollMarginInline.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      ScrollMarginInline.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory ScrollMarginInline.em(num value) =>
      ScrollMarginInline._('${_cssNumber(value)}em');

  factory ScrollMarginInline.rem(num value) =>
      ScrollMarginInline._('${_cssNumber(value)}rem');

  factory ScrollMarginInline.vw(num value) =>
      ScrollMarginInline._('${_cssNumber(value)}vw');

  factory ScrollMarginInline.vh(num value) =>
      ScrollMarginInline._('${_cssNumber(value)}vh');

  factory ScrollMarginInline.dvw(num value) =>
      ScrollMarginInline._('${_cssNumber(value)}dvw');

  factory ScrollMarginInline.dvh(num value) =>
      ScrollMarginInline._('${_cssNumber(value)}dvh');

  factory ScrollMarginInline.vmin(num value) =>
      ScrollMarginInline._('${_cssNumber(value)}vmin');

  factory ScrollMarginInline.vmax(num value) =>
      ScrollMarginInline._('${_cssNumber(value)}vmax');

  factory ScrollMarginInline.ch(num value) =>
      ScrollMarginInline._('${_cssNumber(value)}ch');

  factory ScrollMarginInline.pt(num value) =>
      ScrollMarginInline._('${_cssNumber(value)}pt');

  factory ScrollMarginInline.pair(num start, num end) =>
      ScrollMarginInline._('${_cssNumber(start)}px ${_cssNumber(end)}px');
}
