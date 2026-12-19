part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `perspective` style property.
///
/// [🇹🇷] `perspective` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `perspective` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(perspective: Perspective.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Perspective extends PageDecorationValue {
  const Perspective._(super.value) : super._();
  static const none = Perspective._('none');
  static const inherit = Perspective._('inherit');
  static const initial = Perspective._('initial');
  static const unset = Perspective._('unset');
  static const revert = Perspective._('revert');
  static const revertLayer = Perspective._('revert-layer');

  factory Perspective.px(num value) => Perspective._('${_cssNumber(value)}px');
  factory Perspective.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      Perspective.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory Perspective.em(num value) => Perspective._('${_cssNumber(value)}em');

  factory Perspective.rem(num value) =>
      Perspective._('${_cssNumber(value)}rem');

  factory Perspective.vw(num value) => Perspective._('${_cssNumber(value)}vw');

  factory Perspective.vh(num value) => Perspective._('${_cssNumber(value)}vh');

  factory Perspective.dvw(num value) =>
      Perspective._('${_cssNumber(value)}dvw');

  factory Perspective.dvh(num value) =>
      Perspective._('${_cssNumber(value)}dvh');

  factory Perspective.vmin(num value) =>
      Perspective._('${_cssNumber(value)}vmin');

  factory Perspective.vmax(num value) =>
      Perspective._('${_cssNumber(value)}vmax');

  factory Perspective.ch(num value) => Perspective._('${_cssNumber(value)}ch');

  factory Perspective.pt(num value) => Perspective._('${_cssNumber(value)}pt');
}
