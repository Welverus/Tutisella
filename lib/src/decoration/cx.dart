part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `cx` style property.
///
/// [🇹🇷] `cx` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `cx` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(cx: Cx.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Cx extends PageDecorationValue {
  const Cx._(super.value) : super._();
  static const inherit = Cx._('inherit');
  static const initial = Cx._('initial');
  static const unset = Cx._('unset');
  static const revert = Cx._('revert');
  static const revertLayer = Cx._('revert-layer');

  factory Cx.px(num value) => Cx._('${_cssNumber(value)}px');
  factory Cx.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      Cx.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory Cx.percent(num value) => Cx._('${_cssNumber(value)}%');

  factory Cx.em(num value) => Cx._('${_cssNumber(value)}em');

  factory Cx.rem(num value) => Cx._('${_cssNumber(value)}rem');

  factory Cx.vw(num value) => Cx._('${_cssNumber(value)}vw');

  factory Cx.vh(num value) => Cx._('${_cssNumber(value)}vh');

  factory Cx.dvw(num value) => Cx._('${_cssNumber(value)}dvw');

  factory Cx.dvh(num value) => Cx._('${_cssNumber(value)}dvh');

  factory Cx.vmin(num value) => Cx._('${_cssNumber(value)}vmin');

  factory Cx.vmax(num value) => Cx._('${_cssNumber(value)}vmax');

  factory Cx.ch(num value) => Cx._('${_cssNumber(value)}ch');

  factory Cx.pt(num value) => Cx._('${_cssNumber(value)}pt');
}
