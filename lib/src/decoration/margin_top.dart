part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `margin-top` style property.
///
/// [🇹🇷] `margin-top` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `margin-top` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(marginTop: MarginTop.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MarginTop extends PageDecorationValue {
  const MarginTop._(super.value) : super._();
  static const auto = MarginTop._('auto');
  static const inherit = MarginTop._('inherit');
  static const initial = MarginTop._('initial');
  static const unset = MarginTop._('unset');
  static const revert = MarginTop._('revert');
  static const revertLayer = MarginTop._('revert-layer');

  factory MarginTop.px(num value) => MarginTop._('${_cssNumber(value)}px');
  factory MarginTop.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      MarginTop.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory MarginTop.percent(num value) => MarginTop._('${_cssNumber(value)}%');

  factory MarginTop.em(num value) => MarginTop._('${_cssNumber(value)}em');

  factory MarginTop.rem(num value) => MarginTop._('${_cssNumber(value)}rem');

  factory MarginTop.vw(num value) => MarginTop._('${_cssNumber(value)}vw');

  factory MarginTop.vh(num value) => MarginTop._('${_cssNumber(value)}vh');

  factory MarginTop.dvw(num value) => MarginTop._('${_cssNumber(value)}dvw');

  factory MarginTop.dvh(num value) => MarginTop._('${_cssNumber(value)}dvh');

  factory MarginTop.vmin(num value) => MarginTop._('${_cssNumber(value)}vmin');

  factory MarginTop.vmax(num value) => MarginTop._('${_cssNumber(value)}vmax');

  factory MarginTop.ch(num value) => MarginTop._('${_cssNumber(value)}ch');

  factory MarginTop.pt(num value) => MarginTop._('${_cssNumber(value)}pt');
}
