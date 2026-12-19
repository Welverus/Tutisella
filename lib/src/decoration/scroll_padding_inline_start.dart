part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `scroll-padding-inline-start` style property.
///
/// [🇹🇷] `scroll-padding-inline-start` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `scroll-padding-inline-start` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(scrollPaddingInlineStart: ScrollPaddingInlineStart.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ScrollPaddingInlineStart extends PageDecorationValue {
  const ScrollPaddingInlineStart._(super.value) : super._();
  static const auto = ScrollPaddingInlineStart._('auto');
  static const inherit = ScrollPaddingInlineStart._('inherit');
  static const initial = ScrollPaddingInlineStart._('initial');
  static const unset = ScrollPaddingInlineStart._('unset');
  static const revert = ScrollPaddingInlineStart._('revert');
  static const revertLayer = ScrollPaddingInlineStart._('revert-layer');

  factory ScrollPaddingInlineStart.px(num value) =>
      ScrollPaddingInlineStart._('${_cssNumber(value)}px');
  factory ScrollPaddingInlineStart.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      ScrollPaddingInlineStart.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory ScrollPaddingInlineStart.percent(num value) =>
      ScrollPaddingInlineStart._('${_cssNumber(value)}%');

  factory ScrollPaddingInlineStart.em(num value) =>
      ScrollPaddingInlineStart._('${_cssNumber(value)}em');

  factory ScrollPaddingInlineStart.rem(num value) =>
      ScrollPaddingInlineStart._('${_cssNumber(value)}rem');

  factory ScrollPaddingInlineStart.vw(num value) =>
      ScrollPaddingInlineStart._('${_cssNumber(value)}vw');

  factory ScrollPaddingInlineStart.vh(num value) =>
      ScrollPaddingInlineStart._('${_cssNumber(value)}vh');

  factory ScrollPaddingInlineStart.dvw(num value) =>
      ScrollPaddingInlineStart._('${_cssNumber(value)}dvw');

  factory ScrollPaddingInlineStart.dvh(num value) =>
      ScrollPaddingInlineStart._('${_cssNumber(value)}dvh');

  factory ScrollPaddingInlineStart.vmin(num value) =>
      ScrollPaddingInlineStart._('${_cssNumber(value)}vmin');

  factory ScrollPaddingInlineStart.vmax(num value) =>
      ScrollPaddingInlineStart._('${_cssNumber(value)}vmax');

  factory ScrollPaddingInlineStart.ch(num value) =>
      ScrollPaddingInlineStart._('${_cssNumber(value)}ch');

  factory ScrollPaddingInlineStart.pt(num value) =>
      ScrollPaddingInlineStart._('${_cssNumber(value)}pt');
}
