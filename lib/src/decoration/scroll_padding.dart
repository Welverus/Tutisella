part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `scroll-padding` style property.
///
/// [🇹🇷] `scroll-padding` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `scroll-padding` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(scrollPadding: ScrollPadding.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ScrollPadding extends PageDecorationValue {
  const ScrollPadding._(super.value) : super._();
  static const auto = ScrollPadding._('auto');
  static const inherit = ScrollPadding._('inherit');
  static const initial = ScrollPadding._('initial');
  static const unset = ScrollPadding._('unset');
  static const revert = ScrollPadding._('revert');
  static const revertLayer = ScrollPadding._('revert-layer');

  factory ScrollPadding.px(num value) =>
      ScrollPadding._('${_cssNumber(value)}px');
  factory ScrollPadding.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      ScrollPadding.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory ScrollPadding.percent(num value) =>
      ScrollPadding._('${_cssNumber(value)}%');

  factory ScrollPadding.em(num value) =>
      ScrollPadding._('${_cssNumber(value)}em');

  factory ScrollPadding.rem(num value) =>
      ScrollPadding._('${_cssNumber(value)}rem');

  factory ScrollPadding.vw(num value) =>
      ScrollPadding._('${_cssNumber(value)}vw');

  factory ScrollPadding.vh(num value) =>
      ScrollPadding._('${_cssNumber(value)}vh');

  factory ScrollPadding.dvw(num value) =>
      ScrollPadding._('${_cssNumber(value)}dvw');

  factory ScrollPadding.dvh(num value) =>
      ScrollPadding._('${_cssNumber(value)}dvh');

  factory ScrollPadding.vmin(num value) =>
      ScrollPadding._('${_cssNumber(value)}vmin');

  factory ScrollPadding.vmax(num value) =>
      ScrollPadding._('${_cssNumber(value)}vmax');

  factory ScrollPadding.ch(num value) =>
      ScrollPadding._('${_cssNumber(value)}ch');

  factory ScrollPadding.pt(num value) =>
      ScrollPadding._('${_cssNumber(value)}pt');

  factory ScrollPadding.symmetric({num vertical = 0, num horizontal = 0}) =>
      ScrollPadding._(
        '${_cssNumber(vertical, min: 0)}px ${_cssNumber(horizontal, min: 0)}px',
      );

  factory ScrollPadding.only({
    num top = 0,
    num right = 0,
    num bottom = 0,
    num left = 0,
  }) => ScrollPadding._(
    '${_cssNumber(top, min: 0)}px ${_cssNumber(right, min: 0)}px ${_cssNumber(bottom, min: 0)}px ${_cssNumber(left, min: 0)}px',
  );
}
