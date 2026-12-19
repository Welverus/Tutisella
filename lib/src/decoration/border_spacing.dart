part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-spacing` style property.
///
/// [🇹🇷] `border-spacing` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-spacing` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderSpacing: BorderSpacing.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderSpacing extends PageDecorationValue {
  const BorderSpacing._(super.value) : super._();
  static const inherit = BorderSpacing._('inherit');
  static const initial = BorderSpacing._('initial');
  static const unset = BorderSpacing._('unset');
  static const revert = BorderSpacing._('revert');
  static const revertLayer = BorderSpacing._('revert-layer');

  factory BorderSpacing.px(num value) =>
      BorderSpacing._('${_cssNumber(value)}px');
  factory BorderSpacing.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      BorderSpacing.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory BorderSpacing.em(num value) =>
      BorderSpacing._('${_cssNumber(value)}em');

  factory BorderSpacing.rem(num value) =>
      BorderSpacing._('${_cssNumber(value)}rem');

  factory BorderSpacing.vw(num value) =>
      BorderSpacing._('${_cssNumber(value)}vw');

  factory BorderSpacing.vh(num value) =>
      BorderSpacing._('${_cssNumber(value)}vh');

  factory BorderSpacing.dvw(num value) =>
      BorderSpacing._('${_cssNumber(value)}dvw');

  factory BorderSpacing.dvh(num value) =>
      BorderSpacing._('${_cssNumber(value)}dvh');

  factory BorderSpacing.vmin(num value) =>
      BorderSpacing._('${_cssNumber(value)}vmin');

  factory BorderSpacing.vmax(num value) =>
      BorderSpacing._('${_cssNumber(value)}vmax');

  factory BorderSpacing.ch(num value) =>
      BorderSpacing._('${_cssNumber(value)}ch');

  factory BorderSpacing.pt(num value) =>
      BorderSpacing._('${_cssNumber(value)}pt');

  factory BorderSpacing.pair(num first, num second) => BorderSpacing._(
    '${_cssNumber(first, min: 0)}px ${_cssNumber(second, min: 0)}px',
  );
}
