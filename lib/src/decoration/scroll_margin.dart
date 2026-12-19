part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `scroll-margin` style property.
///
/// [🇹🇷] `scroll-margin` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `scroll-margin` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(scrollMargin: ScrollMargin.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ScrollMargin extends PageDecorationValue {
  const ScrollMargin._(super.value) : super._();
  static const inherit = ScrollMargin._('inherit');
  static const initial = ScrollMargin._('initial');
  static const unset = ScrollMargin._('unset');
  static const revert = ScrollMargin._('revert');
  static const revertLayer = ScrollMargin._('revert-layer');

  factory ScrollMargin.px(num value) =>
      ScrollMargin._('${_cssNumber(value)}px');
  factory ScrollMargin.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      ScrollMargin.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory ScrollMargin.em(num value) =>
      ScrollMargin._('${_cssNumber(value)}em');

  factory ScrollMargin.rem(num value) =>
      ScrollMargin._('${_cssNumber(value)}rem');

  factory ScrollMargin.vw(num value) =>
      ScrollMargin._('${_cssNumber(value)}vw');

  factory ScrollMargin.vh(num value) =>
      ScrollMargin._('${_cssNumber(value)}vh');

  factory ScrollMargin.dvw(num value) =>
      ScrollMargin._('${_cssNumber(value)}dvw');

  factory ScrollMargin.dvh(num value) =>
      ScrollMargin._('${_cssNumber(value)}dvh');

  factory ScrollMargin.vmin(num value) =>
      ScrollMargin._('${_cssNumber(value)}vmin');

  factory ScrollMargin.vmax(num value) =>
      ScrollMargin._('${_cssNumber(value)}vmax');

  factory ScrollMargin.ch(num value) =>
      ScrollMargin._('${_cssNumber(value)}ch');

  factory ScrollMargin.pt(num value) =>
      ScrollMargin._('${_cssNumber(value)}pt');

  factory ScrollMargin.symmetric({num vertical = 0, num horizontal = 0}) =>
      ScrollMargin._('${_cssNumber(vertical)}px ${_cssNumber(horizontal)}px');

  factory ScrollMargin.only({
    num top = 0,
    num right = 0,
    num bottom = 0,
    num left = 0,
  }) => ScrollMargin._(
    '${_cssNumber(top)}px ${_cssNumber(right)}px ${_cssNumber(bottom)}px ${_cssNumber(left)}px',
  );
}
