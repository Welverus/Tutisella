part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `scroll-margin-right` style property.
///
/// [🇹🇷] `scroll-margin-right` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `scroll-margin-right` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(scrollMarginRight: ScrollMarginRight.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ScrollMarginRight extends PageDecorationValue {
  const ScrollMarginRight._(super.value) : super._();
  static const inherit = ScrollMarginRight._('inherit');
  static const initial = ScrollMarginRight._('initial');
  static const unset = ScrollMarginRight._('unset');
  static const revert = ScrollMarginRight._('revert');
  static const revertLayer = ScrollMarginRight._('revert-layer');

  factory ScrollMarginRight.px(num value) =>
      ScrollMarginRight._('${_cssNumber(value)}px');
  factory ScrollMarginRight.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      ScrollMarginRight.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory ScrollMarginRight.em(num value) =>
      ScrollMarginRight._('${_cssNumber(value)}em');

  factory ScrollMarginRight.rem(num value) =>
      ScrollMarginRight._('${_cssNumber(value)}rem');

  factory ScrollMarginRight.vw(num value) =>
      ScrollMarginRight._('${_cssNumber(value)}vw');

  factory ScrollMarginRight.vh(num value) =>
      ScrollMarginRight._('${_cssNumber(value)}vh');

  factory ScrollMarginRight.dvw(num value) =>
      ScrollMarginRight._('${_cssNumber(value)}dvw');

  factory ScrollMarginRight.dvh(num value) =>
      ScrollMarginRight._('${_cssNumber(value)}dvh');

  factory ScrollMarginRight.vmin(num value) =>
      ScrollMarginRight._('${_cssNumber(value)}vmin');

  factory ScrollMarginRight.vmax(num value) =>
      ScrollMarginRight._('${_cssNumber(value)}vmax');

  factory ScrollMarginRight.ch(num value) =>
      ScrollMarginRight._('${_cssNumber(value)}ch');

  factory ScrollMarginRight.pt(num value) =>
      ScrollMarginRight._('${_cssNumber(value)}pt');
}
