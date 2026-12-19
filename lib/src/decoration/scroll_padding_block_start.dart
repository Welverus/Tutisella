part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `scroll-padding-block-start` style property.
///
/// [🇹🇷] `scroll-padding-block-start` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `scroll-padding-block-start` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(scrollPaddingBlockStart: ScrollPaddingBlockStart.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ScrollPaddingBlockStart extends PageDecorationValue {
  const ScrollPaddingBlockStart._(super.value) : super._();
  static const auto = ScrollPaddingBlockStart._('auto');
  static const inherit = ScrollPaddingBlockStart._('inherit');
  static const initial = ScrollPaddingBlockStart._('initial');
  static const unset = ScrollPaddingBlockStart._('unset');
  static const revert = ScrollPaddingBlockStart._('revert');
  static const revertLayer = ScrollPaddingBlockStart._('revert-layer');

  factory ScrollPaddingBlockStart.px(num value) =>
      ScrollPaddingBlockStart._('${_cssNumber(value)}px');
  factory ScrollPaddingBlockStart.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      ScrollPaddingBlockStart.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory ScrollPaddingBlockStart.percent(num value) =>
      ScrollPaddingBlockStart._('${_cssNumber(value)}%');

  factory ScrollPaddingBlockStart.em(num value) =>
      ScrollPaddingBlockStart._('${_cssNumber(value)}em');

  factory ScrollPaddingBlockStart.rem(num value) =>
      ScrollPaddingBlockStart._('${_cssNumber(value)}rem');

  factory ScrollPaddingBlockStart.vw(num value) =>
      ScrollPaddingBlockStart._('${_cssNumber(value)}vw');

  factory ScrollPaddingBlockStart.vh(num value) =>
      ScrollPaddingBlockStart._('${_cssNumber(value)}vh');

  factory ScrollPaddingBlockStart.dvw(num value) =>
      ScrollPaddingBlockStart._('${_cssNumber(value)}dvw');

  factory ScrollPaddingBlockStart.dvh(num value) =>
      ScrollPaddingBlockStart._('${_cssNumber(value)}dvh');

  factory ScrollPaddingBlockStart.vmin(num value) =>
      ScrollPaddingBlockStart._('${_cssNumber(value)}vmin');

  factory ScrollPaddingBlockStart.vmax(num value) =>
      ScrollPaddingBlockStart._('${_cssNumber(value)}vmax');

  factory ScrollPaddingBlockStart.ch(num value) =>
      ScrollPaddingBlockStart._('${_cssNumber(value)}ch');

  factory ScrollPaddingBlockStart.pt(num value) =>
      ScrollPaddingBlockStart._('${_cssNumber(value)}pt');
}
