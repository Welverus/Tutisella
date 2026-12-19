part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `right` style property.
///
/// [🇹🇷] `right` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `right` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(right: Right.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Right extends PageDecorationValue {
  const Right._(super.value) : super._();
  static const auto = Right._('auto');
  static const inherit = Right._('inherit');
  static const initial = Right._('initial');
  static const unset = Right._('unset');
  static const revert = Right._('revert');
  static const revertLayer = Right._('revert-layer');

  factory Right.px(num value) => Right._('${_cssNumber(value)}px');
  factory Right.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      Right.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory Right.percent(num value) => Right._('${_cssNumber(value)}%');

  factory Right.em(num value) => Right._('${_cssNumber(value)}em');

  factory Right.rem(num value) => Right._('${_cssNumber(value)}rem');

  factory Right.vw(num value) => Right._('${_cssNumber(value)}vw');

  factory Right.vh(num value) => Right._('${_cssNumber(value)}vh');

  factory Right.dvw(num value) => Right._('${_cssNumber(value)}dvw');

  factory Right.dvh(num value) => Right._('${_cssNumber(value)}dvh');

  factory Right.vmin(num value) => Right._('${_cssNumber(value)}vmin');

  factory Right.vmax(num value) => Right._('${_cssNumber(value)}vmax');

  factory Right.ch(num value) => Right._('${_cssNumber(value)}ch');

  factory Right.pt(num value) => Right._('${_cssNumber(value)}pt');
}
