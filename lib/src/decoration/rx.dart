part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `rx` style property.
///
/// [🇹🇷] `rx` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `rx` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(rx: Rx.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Rx extends PageDecorationValue {
  const Rx._(super.value) : super._();
  static const inherit = Rx._('inherit');
  static const initial = Rx._('initial');
  static const unset = Rx._('unset');
  static const revert = Rx._('revert');
  static const revertLayer = Rx._('revert-layer');

  factory Rx.px(num value) => Rx._('${_cssNumber(value)}px');
  factory Rx.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      Rx.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory Rx.percent(num value) => Rx._('${_cssNumber(value)}%');

  factory Rx.em(num value) => Rx._('${_cssNumber(value)}em');

  factory Rx.rem(num value) => Rx._('${_cssNumber(value)}rem');

  factory Rx.vw(num value) => Rx._('${_cssNumber(value)}vw');

  factory Rx.vh(num value) => Rx._('${_cssNumber(value)}vh');

  factory Rx.dvw(num value) => Rx._('${_cssNumber(value)}dvw');

  factory Rx.dvh(num value) => Rx._('${_cssNumber(value)}dvh');

  factory Rx.vmin(num value) => Rx._('${_cssNumber(value)}vmin');

  factory Rx.vmax(num value) => Rx._('${_cssNumber(value)}vmax');

  factory Rx.ch(num value) => Rx._('${_cssNumber(value)}ch');

  factory Rx.pt(num value) => Rx._('${_cssNumber(value)}pt');
}
