part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `scroll-padding-block-end` style property.
///
/// [🇹🇷] `scroll-padding-block-end` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `scroll-padding-block-end` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(scrollPaddingBlockEnd: ScrollPaddingBlockEnd.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ScrollPaddingBlockEnd extends PageDecorationValue {
  const ScrollPaddingBlockEnd._(super.value) : super._();
  static const auto = ScrollPaddingBlockEnd._('auto');
  static const inherit = ScrollPaddingBlockEnd._('inherit');
  static const initial = ScrollPaddingBlockEnd._('initial');
  static const unset = ScrollPaddingBlockEnd._('unset');
  static const revert = ScrollPaddingBlockEnd._('revert');
  static const revertLayer = ScrollPaddingBlockEnd._('revert-layer');

  factory ScrollPaddingBlockEnd.px(num value) =>
      ScrollPaddingBlockEnd._('${_cssNumber(value)}px');
  factory ScrollPaddingBlockEnd.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      ScrollPaddingBlockEnd.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory ScrollPaddingBlockEnd.percent(num value) =>
      ScrollPaddingBlockEnd._('${_cssNumber(value)}%');

  factory ScrollPaddingBlockEnd.em(num value) =>
      ScrollPaddingBlockEnd._('${_cssNumber(value)}em');

  factory ScrollPaddingBlockEnd.rem(num value) =>
      ScrollPaddingBlockEnd._('${_cssNumber(value)}rem');

  factory ScrollPaddingBlockEnd.vw(num value) =>
      ScrollPaddingBlockEnd._('${_cssNumber(value)}vw');

  factory ScrollPaddingBlockEnd.vh(num value) =>
      ScrollPaddingBlockEnd._('${_cssNumber(value)}vh');

  factory ScrollPaddingBlockEnd.dvw(num value) =>
      ScrollPaddingBlockEnd._('${_cssNumber(value)}dvw');

  factory ScrollPaddingBlockEnd.dvh(num value) =>
      ScrollPaddingBlockEnd._('${_cssNumber(value)}dvh');

  factory ScrollPaddingBlockEnd.vmin(num value) =>
      ScrollPaddingBlockEnd._('${_cssNumber(value)}vmin');

  factory ScrollPaddingBlockEnd.vmax(num value) =>
      ScrollPaddingBlockEnd._('${_cssNumber(value)}vmax');

  factory ScrollPaddingBlockEnd.ch(num value) =>
      ScrollPaddingBlockEnd._('${_cssNumber(value)}ch');

  factory ScrollPaddingBlockEnd.pt(num value) =>
      ScrollPaddingBlockEnd._('${_cssNumber(value)}pt');
}
