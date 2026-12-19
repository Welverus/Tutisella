part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `ry` style property.
///
/// [🇹🇷] `ry` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `ry` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(ry: Ry.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Ry extends PageDecorationValue {
  const Ry._(super.value) : super._();
  static const inherit = Ry._('inherit');
  static const initial = Ry._('initial');
  static const unset = Ry._('unset');
  static const revert = Ry._('revert');
  static const revertLayer = Ry._('revert-layer');

  factory Ry.px(num value) => Ry._('${_cssNumber(value)}px');
  factory Ry.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      Ry.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory Ry.percent(num value) => Ry._('${_cssNumber(value)}%');

  factory Ry.em(num value) => Ry._('${_cssNumber(value)}em');

  factory Ry.rem(num value) => Ry._('${_cssNumber(value)}rem');

  factory Ry.vw(num value) => Ry._('${_cssNumber(value)}vw');

  factory Ry.vh(num value) => Ry._('${_cssNumber(value)}vh');

  factory Ry.dvw(num value) => Ry._('${_cssNumber(value)}dvw');

  factory Ry.dvh(num value) => Ry._('${_cssNumber(value)}dvh');

  factory Ry.vmin(num value) => Ry._('${_cssNumber(value)}vmin');

  factory Ry.vmax(num value) => Ry._('${_cssNumber(value)}vmax');

  factory Ry.ch(num value) => Ry._('${_cssNumber(value)}ch');

  factory Ry.pt(num value) => Ry._('${_cssNumber(value)}pt');
}
