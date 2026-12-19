part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `scroll-padding-left` style property.
///
/// [🇹🇷] `scroll-padding-left` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `scroll-padding-left` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(scrollPaddingLeft: ScrollPaddingLeft.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ScrollPaddingLeft extends PageDecorationValue {
  const ScrollPaddingLeft._(super.value) : super._();
  static const auto = ScrollPaddingLeft._('auto');
  static const inherit = ScrollPaddingLeft._('inherit');
  static const initial = ScrollPaddingLeft._('initial');
  static const unset = ScrollPaddingLeft._('unset');
  static const revert = ScrollPaddingLeft._('revert');
  static const revertLayer = ScrollPaddingLeft._('revert-layer');

  factory ScrollPaddingLeft.px(num value) =>
      ScrollPaddingLeft._('${_cssNumber(value)}px');
  factory ScrollPaddingLeft.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      ScrollPaddingLeft.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory ScrollPaddingLeft.percent(num value) =>
      ScrollPaddingLeft._('${_cssNumber(value)}%');

  factory ScrollPaddingLeft.em(num value) =>
      ScrollPaddingLeft._('${_cssNumber(value)}em');

  factory ScrollPaddingLeft.rem(num value) =>
      ScrollPaddingLeft._('${_cssNumber(value)}rem');

  factory ScrollPaddingLeft.vw(num value) =>
      ScrollPaddingLeft._('${_cssNumber(value)}vw');

  factory ScrollPaddingLeft.vh(num value) =>
      ScrollPaddingLeft._('${_cssNumber(value)}vh');

  factory ScrollPaddingLeft.dvw(num value) =>
      ScrollPaddingLeft._('${_cssNumber(value)}dvw');

  factory ScrollPaddingLeft.dvh(num value) =>
      ScrollPaddingLeft._('${_cssNumber(value)}dvh');

  factory ScrollPaddingLeft.vmin(num value) =>
      ScrollPaddingLeft._('${_cssNumber(value)}vmin');

  factory ScrollPaddingLeft.vmax(num value) =>
      ScrollPaddingLeft._('${_cssNumber(value)}vmax');

  factory ScrollPaddingLeft.ch(num value) =>
      ScrollPaddingLeft._('${_cssNumber(value)}ch');

  factory ScrollPaddingLeft.pt(num value) =>
      ScrollPaddingLeft._('${_cssNumber(value)}pt');
}
