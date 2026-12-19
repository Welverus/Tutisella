part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `margin-left` style property.
///
/// [🇹🇷] `margin-left` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `margin-left` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(marginLeft: MarginLeft.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MarginLeft extends PageDecorationValue {
  const MarginLeft._(super.value) : super._();
  static const auto = MarginLeft._('auto');
  static const inherit = MarginLeft._('inherit');
  static const initial = MarginLeft._('initial');
  static const unset = MarginLeft._('unset');
  static const revert = MarginLeft._('revert');
  static const revertLayer = MarginLeft._('revert-layer');

  factory MarginLeft.px(num value) => MarginLeft._('${_cssNumber(value)}px');
  factory MarginLeft.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      MarginLeft.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory MarginLeft.percent(num value) =>
      MarginLeft._('${_cssNumber(value)}%');

  factory MarginLeft.em(num value) => MarginLeft._('${_cssNumber(value)}em');

  factory MarginLeft.rem(num value) => MarginLeft._('${_cssNumber(value)}rem');

  factory MarginLeft.vw(num value) => MarginLeft._('${_cssNumber(value)}vw');

  factory MarginLeft.vh(num value) => MarginLeft._('${_cssNumber(value)}vh');

  factory MarginLeft.dvw(num value) => MarginLeft._('${_cssNumber(value)}dvw');

  factory MarginLeft.dvh(num value) => MarginLeft._('${_cssNumber(value)}dvh');

  factory MarginLeft.vmin(num value) =>
      MarginLeft._('${_cssNumber(value)}vmin');

  factory MarginLeft.vmax(num value) =>
      MarginLeft._('${_cssNumber(value)}vmax');

  factory MarginLeft.ch(num value) => MarginLeft._('${_cssNumber(value)}ch');

  factory MarginLeft.pt(num value) => MarginLeft._('${_cssNumber(value)}pt');
}
