part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `stroke-dasharray` style property.
///
/// [🇹🇷] `stroke-dasharray` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `stroke-dasharray` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(strokeDasharray: StrokeDasharray.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class StrokeDasharray extends PageDecorationValue {
  const StrokeDasharray._(super.value) : super._();
  static const none = StrokeDasharray._('none');
  static const inherit = StrokeDasharray._('inherit');
  static const initial = StrokeDasharray._('initial');
  static const unset = StrokeDasharray._('unset');
  static const revert = StrokeDasharray._('revert');
  static const revertLayer = StrokeDasharray._('revert-layer');

  factory StrokeDasharray.number(num value) =>
      StrokeDasharray._(_cssNumber(value));

  factory StrokeDasharray.px(num value) =>
      StrokeDasharray._('${_cssNumber(value)}px');
  factory StrokeDasharray.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      StrokeDasharray.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory StrokeDasharray.percent(num value) =>
      StrokeDasharray._('${_cssNumber(value)}%');

  factory StrokeDasharray.em(num value) =>
      StrokeDasharray._('${_cssNumber(value)}em');

  factory StrokeDasharray.rem(num value) =>
      StrokeDasharray._('${_cssNumber(value)}rem');

  factory StrokeDasharray.vw(num value) =>
      StrokeDasharray._('${_cssNumber(value)}vw');

  factory StrokeDasharray.vh(num value) =>
      StrokeDasharray._('${_cssNumber(value)}vh');

  factory StrokeDasharray.dvw(num value) =>
      StrokeDasharray._('${_cssNumber(value)}dvw');

  factory StrokeDasharray.dvh(num value) =>
      StrokeDasharray._('${_cssNumber(value)}dvh');

  factory StrokeDasharray.vmin(num value) =>
      StrokeDasharray._('${_cssNumber(value)}vmin');

  factory StrokeDasharray.vmax(num value) =>
      StrokeDasharray._('${_cssNumber(value)}vmax');

  factory StrokeDasharray.ch(num value) =>
      StrokeDasharray._('${_cssNumber(value)}ch');

  factory StrokeDasharray.pt(num value) =>
      StrokeDasharray._('${_cssNumber(value)}pt');
}
