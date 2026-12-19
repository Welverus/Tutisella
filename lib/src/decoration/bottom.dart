part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `bottom` style property.
///
/// [🇹🇷] `bottom` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `bottom` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(bottom: Bottom.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Bottom extends PageDecorationValue {
  const Bottom._(super.value) : super._();
  static const auto = Bottom._('auto');
  static const inherit = Bottom._('inherit');
  static const initial = Bottom._('initial');
  static const unset = Bottom._('unset');
  static const revert = Bottom._('revert');
  static const revertLayer = Bottom._('revert-layer');

  factory Bottom.px(num value) => Bottom._('${_cssNumber(value)}px');
  factory Bottom.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      Bottom.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory Bottom.percent(num value) => Bottom._('${_cssNumber(value)}%');

  factory Bottom.em(num value) => Bottom._('${_cssNumber(value)}em');

  factory Bottom.rem(num value) => Bottom._('${_cssNumber(value)}rem');

  factory Bottom.vw(num value) => Bottom._('${_cssNumber(value)}vw');

  factory Bottom.vh(num value) => Bottom._('${_cssNumber(value)}vh');

  factory Bottom.dvw(num value) => Bottom._('${_cssNumber(value)}dvw');

  factory Bottom.dvh(num value) => Bottom._('${_cssNumber(value)}dvh');

  factory Bottom.vmin(num value) => Bottom._('${_cssNumber(value)}vmin');

  factory Bottom.vmax(num value) => Bottom._('${_cssNumber(value)}vmax');

  factory Bottom.ch(num value) => Bottom._('${_cssNumber(value)}ch');

  factory Bottom.pt(num value) => Bottom._('${_cssNumber(value)}pt');
}
