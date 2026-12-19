part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `scroll-margin-block-end` style property.
///
/// [🇹🇷] `scroll-margin-block-end` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `scroll-margin-block-end` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(scrollMarginBlockEnd: ScrollMarginBlockEnd.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ScrollMarginBlockEnd extends PageDecorationValue {
  const ScrollMarginBlockEnd._(super.value) : super._();
  static const inherit = ScrollMarginBlockEnd._('inherit');
  static const initial = ScrollMarginBlockEnd._('initial');
  static const unset = ScrollMarginBlockEnd._('unset');
  static const revert = ScrollMarginBlockEnd._('revert');
  static const revertLayer = ScrollMarginBlockEnd._('revert-layer');

  factory ScrollMarginBlockEnd.px(num value) =>
      ScrollMarginBlockEnd._('${_cssNumber(value)}px');
  factory ScrollMarginBlockEnd.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      ScrollMarginBlockEnd.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory ScrollMarginBlockEnd.em(num value) =>
      ScrollMarginBlockEnd._('${_cssNumber(value)}em');

  factory ScrollMarginBlockEnd.rem(num value) =>
      ScrollMarginBlockEnd._('${_cssNumber(value)}rem');

  factory ScrollMarginBlockEnd.vw(num value) =>
      ScrollMarginBlockEnd._('${_cssNumber(value)}vw');

  factory ScrollMarginBlockEnd.vh(num value) =>
      ScrollMarginBlockEnd._('${_cssNumber(value)}vh');

  factory ScrollMarginBlockEnd.dvw(num value) =>
      ScrollMarginBlockEnd._('${_cssNumber(value)}dvw');

  factory ScrollMarginBlockEnd.dvh(num value) =>
      ScrollMarginBlockEnd._('${_cssNumber(value)}dvh');

  factory ScrollMarginBlockEnd.vmin(num value) =>
      ScrollMarginBlockEnd._('${_cssNumber(value)}vmin');

  factory ScrollMarginBlockEnd.vmax(num value) =>
      ScrollMarginBlockEnd._('${_cssNumber(value)}vmax');

  factory ScrollMarginBlockEnd.ch(num value) =>
      ScrollMarginBlockEnd._('${_cssNumber(value)}ch');

  factory ScrollMarginBlockEnd.pt(num value) =>
      ScrollMarginBlockEnd._('${_cssNumber(value)}pt');
}
