part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `scroll-padding-inline-end` style property.
///
/// [🇹🇷] `scroll-padding-inline-end` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `scroll-padding-inline-end` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(scrollPaddingInlineEnd: ScrollPaddingInlineEnd.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ScrollPaddingInlineEnd extends PageDecorationValue {
  const ScrollPaddingInlineEnd._(super.value) : super._();
  static const auto = ScrollPaddingInlineEnd._('auto');
  static const inherit = ScrollPaddingInlineEnd._('inherit');
  static const initial = ScrollPaddingInlineEnd._('initial');
  static const unset = ScrollPaddingInlineEnd._('unset');
  static const revert = ScrollPaddingInlineEnd._('revert');
  static const revertLayer = ScrollPaddingInlineEnd._('revert-layer');

  factory ScrollPaddingInlineEnd.px(num value) =>
      ScrollPaddingInlineEnd._('${_cssNumber(value)}px');
  factory ScrollPaddingInlineEnd.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      ScrollPaddingInlineEnd.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory ScrollPaddingInlineEnd.percent(num value) =>
      ScrollPaddingInlineEnd._('${_cssNumber(value)}%');

  factory ScrollPaddingInlineEnd.em(num value) =>
      ScrollPaddingInlineEnd._('${_cssNumber(value)}em');

  factory ScrollPaddingInlineEnd.rem(num value) =>
      ScrollPaddingInlineEnd._('${_cssNumber(value)}rem');

  factory ScrollPaddingInlineEnd.vw(num value) =>
      ScrollPaddingInlineEnd._('${_cssNumber(value)}vw');

  factory ScrollPaddingInlineEnd.vh(num value) =>
      ScrollPaddingInlineEnd._('${_cssNumber(value)}vh');

  factory ScrollPaddingInlineEnd.dvw(num value) =>
      ScrollPaddingInlineEnd._('${_cssNumber(value)}dvw');

  factory ScrollPaddingInlineEnd.dvh(num value) =>
      ScrollPaddingInlineEnd._('${_cssNumber(value)}dvh');

  factory ScrollPaddingInlineEnd.vmin(num value) =>
      ScrollPaddingInlineEnd._('${_cssNumber(value)}vmin');

  factory ScrollPaddingInlineEnd.vmax(num value) =>
      ScrollPaddingInlineEnd._('${_cssNumber(value)}vmax');

  factory ScrollPaddingInlineEnd.ch(num value) =>
      ScrollPaddingInlineEnd._('${_cssNumber(value)}ch');

  factory ScrollPaddingInlineEnd.pt(num value) =>
      ScrollPaddingInlineEnd._('${_cssNumber(value)}pt');
}
