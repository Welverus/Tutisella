part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `scroll-margin-block-start` style property.
///
/// [🇹🇷] `scroll-margin-block-start` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `scroll-margin-block-start` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(scrollMarginBlockStart: ScrollMarginBlockStart.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ScrollMarginBlockStart extends PageDecorationValue {
  const ScrollMarginBlockStart._(super.value) : super._();
  static const inherit = ScrollMarginBlockStart._('inherit');
  static const initial = ScrollMarginBlockStart._('initial');
  static const unset = ScrollMarginBlockStart._('unset');
  static const revert = ScrollMarginBlockStart._('revert');
  static const revertLayer = ScrollMarginBlockStart._('revert-layer');

  factory ScrollMarginBlockStart.px(num value) =>
      ScrollMarginBlockStart._('${_cssNumber(value)}px');
  factory ScrollMarginBlockStart.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      ScrollMarginBlockStart.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory ScrollMarginBlockStart.em(num value) =>
      ScrollMarginBlockStart._('${_cssNumber(value)}em');

  factory ScrollMarginBlockStart.rem(num value) =>
      ScrollMarginBlockStart._('${_cssNumber(value)}rem');

  factory ScrollMarginBlockStart.vw(num value) =>
      ScrollMarginBlockStart._('${_cssNumber(value)}vw');

  factory ScrollMarginBlockStart.vh(num value) =>
      ScrollMarginBlockStart._('${_cssNumber(value)}vh');

  factory ScrollMarginBlockStart.dvw(num value) =>
      ScrollMarginBlockStart._('${_cssNumber(value)}dvw');

  factory ScrollMarginBlockStart.dvh(num value) =>
      ScrollMarginBlockStart._('${_cssNumber(value)}dvh');

  factory ScrollMarginBlockStart.vmin(num value) =>
      ScrollMarginBlockStart._('${_cssNumber(value)}vmin');

  factory ScrollMarginBlockStart.vmax(num value) =>
      ScrollMarginBlockStart._('${_cssNumber(value)}vmax');

  factory ScrollMarginBlockStart.ch(num value) =>
      ScrollMarginBlockStart._('${_cssNumber(value)}ch');

  factory ScrollMarginBlockStart.pt(num value) =>
      ScrollMarginBlockStart._('${_cssNumber(value)}pt');
}
