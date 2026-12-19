part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `line-height` style property.
///
/// [🇹🇷] `line-height` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `line-height` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(lineHeight: LineHeight.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class LineHeight extends PageDecorationValue {
  const LineHeight._(super.value) : super._();
  static const normal = LineHeight._('normal');
  static const inherit = LineHeight._('inherit');
  static const initial = LineHeight._('initial');
  static const unset = LineHeight._('unset');
  static const revert = LineHeight._('revert');
  static const revertLayer = LineHeight._('revert-layer');

  factory LineHeight.number(num value) => LineHeight._(_cssNumber(value));

  factory LineHeight.px(num value) => LineHeight._('${_cssNumber(value)}px');
  factory LineHeight.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      LineHeight.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory LineHeight.percent(num value) =>
      LineHeight._('${_cssNumber(value)}%');

  factory LineHeight.em(num value) => LineHeight._('${_cssNumber(value)}em');

  factory LineHeight.rem(num value) => LineHeight._('${_cssNumber(value)}rem');

  factory LineHeight.vw(num value) => LineHeight._('${_cssNumber(value)}vw');

  factory LineHeight.vh(num value) => LineHeight._('${_cssNumber(value)}vh');

  factory LineHeight.dvw(num value) => LineHeight._('${_cssNumber(value)}dvw');

  factory LineHeight.dvh(num value) => LineHeight._('${_cssNumber(value)}dvh');

  factory LineHeight.vmin(num value) =>
      LineHeight._('${_cssNumber(value)}vmin');

  factory LineHeight.vmax(num value) =>
      LineHeight._('${_cssNumber(value)}vmax');

  factory LineHeight.ch(num value) => LineHeight._('${_cssNumber(value)}ch');

  factory LineHeight.pt(num value) => LineHeight._('${_cssNumber(value)}pt');
}
