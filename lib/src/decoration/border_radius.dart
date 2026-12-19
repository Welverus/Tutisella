part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-radius` style property.
///
/// [🇹🇷] `border-radius` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-radius` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderRadius: BorderRadius.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderRadius extends PageDecorationValue {
  const BorderRadius._(super.value) : super._();
  static const inherit = BorderRadius._('inherit');
  static const initial = BorderRadius._('initial');
  static const unset = BorderRadius._('unset');
  static const revert = BorderRadius._('revert');
  static const revertLayer = BorderRadius._('revert-layer');

  factory BorderRadius.px(num value) =>
      BorderRadius._('${_cssNumber(value, min: 0)}px');
  factory BorderRadius.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      BorderRadius.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory BorderRadius.percent(num value) =>
      BorderRadius._('${_cssNumber(value, min: 0)}%');

  factory BorderRadius.em(num value) =>
      BorderRadius._('${_cssNumber(value, min: 0)}em');

  factory BorderRadius.rem(num value) =>
      BorderRadius._('${_cssNumber(value, min: 0)}rem');

  factory BorderRadius.vw(num value) =>
      BorderRadius._('${_cssNumber(value, min: 0)}vw');

  factory BorderRadius.vh(num value) =>
      BorderRadius._('${_cssNumber(value, min: 0)}vh');

  factory BorderRadius.dvw(num value) =>
      BorderRadius._('${_cssNumber(value, min: 0)}dvw');

  factory BorderRadius.dvh(num value) =>
      BorderRadius._('${_cssNumber(value, min: 0)}dvh');

  factory BorderRadius.vmin(num value) =>
      BorderRadius._('${_cssNumber(value, min: 0)}vmin');

  factory BorderRadius.vmax(num value) =>
      BorderRadius._('${_cssNumber(value, min: 0)}vmax');

  factory BorderRadius.ch(num value) =>
      BorderRadius._('${_cssNumber(value, min: 0)}ch');

  factory BorderRadius.pt(num value) =>
      BorderRadius._('${_cssNumber(value, min: 0)}pt');

  factory BorderRadius.only({
    num topLeft = 0,
    num topRight = 0,
    num bottomRight = 0,
    num bottomLeft = 0,
  }) => BorderRadius._(
    '${_cssNumber(topLeft, min: 0)}px ${_cssNumber(topRight, min: 0)}px ${_cssNumber(bottomRight, min: 0)}px ${_cssNumber(bottomLeft, min: 0)}px',
  );

  factory BorderRadius.elliptical(
    num horizontal,
    num vertical,
  ) => BorderRadius._(
    '${_cssNumber(horizontal, min: 0)}px / ${_cssNumber(vertical, min: 0)}px',
  );
}
