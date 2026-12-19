part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `margin-bottom` style property.
///
/// [🇹🇷] `margin-bottom` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `margin-bottom` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(marginBottom: MarginBottom.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MarginBottom extends PageDecorationValue {
  const MarginBottom._(super.value) : super._();
  static const auto = MarginBottom._('auto');
  static const inherit = MarginBottom._('inherit');
  static const initial = MarginBottom._('initial');
  static const unset = MarginBottom._('unset');
  static const revert = MarginBottom._('revert');
  static const revertLayer = MarginBottom._('revert-layer');

  factory MarginBottom.px(num value) =>
      MarginBottom._('${_cssNumber(value)}px');
  factory MarginBottom.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      MarginBottom.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory MarginBottom.percent(num value) =>
      MarginBottom._('${_cssNumber(value)}%');

  factory MarginBottom.em(num value) =>
      MarginBottom._('${_cssNumber(value)}em');

  factory MarginBottom.rem(num value) =>
      MarginBottom._('${_cssNumber(value)}rem');

  factory MarginBottom.vw(num value) =>
      MarginBottom._('${_cssNumber(value)}vw');

  factory MarginBottom.vh(num value) =>
      MarginBottom._('${_cssNumber(value)}vh');

  factory MarginBottom.dvw(num value) =>
      MarginBottom._('${_cssNumber(value)}dvw');

  factory MarginBottom.dvh(num value) =>
      MarginBottom._('${_cssNumber(value)}dvh');

  factory MarginBottom.vmin(num value) =>
      MarginBottom._('${_cssNumber(value)}vmin');

  factory MarginBottom.vmax(num value) =>
      MarginBottom._('${_cssNumber(value)}vmax');

  factory MarginBottom.ch(num value) =>
      MarginBottom._('${_cssNumber(value)}ch');

  factory MarginBottom.pt(num value) =>
      MarginBottom._('${_cssNumber(value)}pt');
}
