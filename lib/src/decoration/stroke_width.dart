part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `stroke-width` style property.
///
/// [🇹🇷] `stroke-width` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `stroke-width` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(strokeWidth: StrokeWidth.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class StrokeWidth extends PageDecorationValue {
  const StrokeWidth._(super.value) : super._();
  static const inherit = StrokeWidth._('inherit');
  static const initial = StrokeWidth._('initial');
  static const unset = StrokeWidth._('unset');
  static const revert = StrokeWidth._('revert');
  static const revertLayer = StrokeWidth._('revert-layer');

  factory StrokeWidth.number(num value) => StrokeWidth._(_cssNumber(value));

  factory StrokeWidth.px(num value) => StrokeWidth._('${_cssNumber(value)}px');
  factory StrokeWidth.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      StrokeWidth.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory StrokeWidth.percent(num value) =>
      StrokeWidth._('${_cssNumber(value)}%');

  factory StrokeWidth.em(num value) => StrokeWidth._('${_cssNumber(value)}em');

  factory StrokeWidth.rem(num value) =>
      StrokeWidth._('${_cssNumber(value)}rem');

  factory StrokeWidth.vw(num value) => StrokeWidth._('${_cssNumber(value)}vw');

  factory StrokeWidth.vh(num value) => StrokeWidth._('${_cssNumber(value)}vh');

  factory StrokeWidth.dvw(num value) =>
      StrokeWidth._('${_cssNumber(value)}dvw');

  factory StrokeWidth.dvh(num value) =>
      StrokeWidth._('${_cssNumber(value)}dvh');

  factory StrokeWidth.vmin(num value) =>
      StrokeWidth._('${_cssNumber(value)}vmin');

  factory StrokeWidth.vmax(num value) =>
      StrokeWidth._('${_cssNumber(value)}vmax');

  factory StrokeWidth.ch(num value) => StrokeWidth._('${_cssNumber(value)}ch');

  factory StrokeWidth.pt(num value) => StrokeWidth._('${_cssNumber(value)}pt');
}
