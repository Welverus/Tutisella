part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `scroll-padding-bottom` style property.
///
/// [🇹🇷] `scroll-padding-bottom` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `scroll-padding-bottom` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(scrollPaddingBottom: ScrollPaddingBottom.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ScrollPaddingBottom extends PageDecorationValue {
  const ScrollPaddingBottom._(super.value) : super._();
  static const auto = ScrollPaddingBottom._('auto');
  static const inherit = ScrollPaddingBottom._('inherit');
  static const initial = ScrollPaddingBottom._('initial');
  static const unset = ScrollPaddingBottom._('unset');
  static const revert = ScrollPaddingBottom._('revert');
  static const revertLayer = ScrollPaddingBottom._('revert-layer');

  factory ScrollPaddingBottom.px(num value) =>
      ScrollPaddingBottom._('${_cssNumber(value)}px');
  factory ScrollPaddingBottom.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      ScrollPaddingBottom.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory ScrollPaddingBottom.percent(num value) =>
      ScrollPaddingBottom._('${_cssNumber(value)}%');

  factory ScrollPaddingBottom.em(num value) =>
      ScrollPaddingBottom._('${_cssNumber(value)}em');

  factory ScrollPaddingBottom.rem(num value) =>
      ScrollPaddingBottom._('${_cssNumber(value)}rem');

  factory ScrollPaddingBottom.vw(num value) =>
      ScrollPaddingBottom._('${_cssNumber(value)}vw');

  factory ScrollPaddingBottom.vh(num value) =>
      ScrollPaddingBottom._('${_cssNumber(value)}vh');

  factory ScrollPaddingBottom.dvw(num value) =>
      ScrollPaddingBottom._('${_cssNumber(value)}dvw');

  factory ScrollPaddingBottom.dvh(num value) =>
      ScrollPaddingBottom._('${_cssNumber(value)}dvh');

  factory ScrollPaddingBottom.vmin(num value) =>
      ScrollPaddingBottom._('${_cssNumber(value)}vmin');

  factory ScrollPaddingBottom.vmax(num value) =>
      ScrollPaddingBottom._('${_cssNumber(value)}vmax');

  factory ScrollPaddingBottom.ch(num value) =>
      ScrollPaddingBottom._('${_cssNumber(value)}ch');

  factory ScrollPaddingBottom.pt(num value) =>
      ScrollPaddingBottom._('${_cssNumber(value)}pt');
}
