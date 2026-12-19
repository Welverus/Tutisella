part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `scroll-padding-top` style property.
///
/// [🇹🇷] `scroll-padding-top` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `scroll-padding-top` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(scrollPaddingTop: ScrollPaddingTop.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ScrollPaddingTop extends PageDecorationValue {
  const ScrollPaddingTop._(super.value) : super._();
  static const auto = ScrollPaddingTop._('auto');
  static const inherit = ScrollPaddingTop._('inherit');
  static const initial = ScrollPaddingTop._('initial');
  static const unset = ScrollPaddingTop._('unset');
  static const revert = ScrollPaddingTop._('revert');
  static const revertLayer = ScrollPaddingTop._('revert-layer');

  factory ScrollPaddingTop.px(num value) =>
      ScrollPaddingTop._('${_cssNumber(value)}px');
  factory ScrollPaddingTop.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      ScrollPaddingTop.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory ScrollPaddingTop.percent(num value) =>
      ScrollPaddingTop._('${_cssNumber(value)}%');

  factory ScrollPaddingTop.em(num value) =>
      ScrollPaddingTop._('${_cssNumber(value)}em');

  factory ScrollPaddingTop.rem(num value) =>
      ScrollPaddingTop._('${_cssNumber(value)}rem');

  factory ScrollPaddingTop.vw(num value) =>
      ScrollPaddingTop._('${_cssNumber(value)}vw');

  factory ScrollPaddingTop.vh(num value) =>
      ScrollPaddingTop._('${_cssNumber(value)}vh');

  factory ScrollPaddingTop.dvw(num value) =>
      ScrollPaddingTop._('${_cssNumber(value)}dvw');

  factory ScrollPaddingTop.dvh(num value) =>
      ScrollPaddingTop._('${_cssNumber(value)}dvh');

  factory ScrollPaddingTop.vmin(num value) =>
      ScrollPaddingTop._('${_cssNumber(value)}vmin');

  factory ScrollPaddingTop.vmax(num value) =>
      ScrollPaddingTop._('${_cssNumber(value)}vmax');

  factory ScrollPaddingTop.ch(num value) =>
      ScrollPaddingTop._('${_cssNumber(value)}ch');

  factory ScrollPaddingTop.pt(num value) =>
      ScrollPaddingTop._('${_cssNumber(value)}pt');
}
