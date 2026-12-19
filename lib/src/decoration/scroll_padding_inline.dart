part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `scroll-padding-inline` style property.
///
/// [🇹🇷] `scroll-padding-inline` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `scroll-padding-inline` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(scrollPaddingInline: ScrollPaddingInline.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ScrollPaddingInline extends PageDecorationValue {
  const ScrollPaddingInline._(super.value) : super._();
  static const auto = ScrollPaddingInline._('auto');
  static const inherit = ScrollPaddingInline._('inherit');
  static const initial = ScrollPaddingInline._('initial');
  static const unset = ScrollPaddingInline._('unset');
  static const revert = ScrollPaddingInline._('revert');
  static const revertLayer = ScrollPaddingInline._('revert-layer');

  factory ScrollPaddingInline.px(num value) =>
      ScrollPaddingInline._('${_cssNumber(value)}px');
  factory ScrollPaddingInline.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      ScrollPaddingInline.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory ScrollPaddingInline.percent(num value) =>
      ScrollPaddingInline._('${_cssNumber(value)}%');

  factory ScrollPaddingInline.em(num value) =>
      ScrollPaddingInline._('${_cssNumber(value)}em');

  factory ScrollPaddingInline.rem(num value) =>
      ScrollPaddingInline._('${_cssNumber(value)}rem');

  factory ScrollPaddingInline.vw(num value) =>
      ScrollPaddingInline._('${_cssNumber(value)}vw');

  factory ScrollPaddingInline.vh(num value) =>
      ScrollPaddingInline._('${_cssNumber(value)}vh');

  factory ScrollPaddingInline.dvw(num value) =>
      ScrollPaddingInline._('${_cssNumber(value)}dvw');

  factory ScrollPaddingInline.dvh(num value) =>
      ScrollPaddingInline._('${_cssNumber(value)}dvh');

  factory ScrollPaddingInline.vmin(num value) =>
      ScrollPaddingInline._('${_cssNumber(value)}vmin');

  factory ScrollPaddingInline.vmax(num value) =>
      ScrollPaddingInline._('${_cssNumber(value)}vmax');

  factory ScrollPaddingInline.ch(num value) =>
      ScrollPaddingInline._('${_cssNumber(value)}ch');

  factory ScrollPaddingInline.pt(num value) =>
      ScrollPaddingInline._('${_cssNumber(value)}pt');

  factory ScrollPaddingInline.pair(num start, num end) => ScrollPaddingInline._(
    '${_cssNumber(start, min: 0)}px ${_cssNumber(end, min: 0)}px',
  );
}
