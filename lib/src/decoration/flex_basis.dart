part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `flex-basis` style property.
///
/// [🇹🇷] `flex-basis` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `flex-basis` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(flexBasis: FlexBasis.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class FlexBasis extends PageDecorationValue {
  const FlexBasis._(super.value) : super._();
  static const content = FlexBasis._('content');
  static const auto = FlexBasis._('auto');
  static const minContent = FlexBasis._('min-content');
  static const maxContent = FlexBasis._('max-content');
  static const fitContent = FlexBasis._('fit-content');
  static const stretch = FlexBasis._('stretch');
  static const intrinsic = FlexBasis._('intrinsic');
  static const minIntrinsic = FlexBasis._('min-intrinsic');
  static const inherit = FlexBasis._('inherit');
  static const initial = FlexBasis._('initial');
  static const unset = FlexBasis._('unset');
  static const revert = FlexBasis._('revert');
  static const revertLayer = FlexBasis._('revert-layer');

  factory FlexBasis.px(num value) =>
      FlexBasis._('${_cssNumber(value, min: 0)}px');
  factory FlexBasis.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      FlexBasis.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory FlexBasis.percent(num value) =>
      FlexBasis._('${_cssNumber(value, min: 0)}%');

  factory FlexBasis.em(num value) =>
      FlexBasis._('${_cssNumber(value, min: 0)}em');

  factory FlexBasis.rem(num value) =>
      FlexBasis._('${_cssNumber(value, min: 0)}rem');

  factory FlexBasis.vw(num value) =>
      FlexBasis._('${_cssNumber(value, min: 0)}vw');

  factory FlexBasis.vh(num value) =>
      FlexBasis._('${_cssNumber(value, min: 0)}vh');

  factory FlexBasis.dvw(num value) =>
      FlexBasis._('${_cssNumber(value, min: 0)}dvw');

  factory FlexBasis.dvh(num value) =>
      FlexBasis._('${_cssNumber(value, min: 0)}dvh');

  factory FlexBasis.vmin(num value) =>
      FlexBasis._('${_cssNumber(value, min: 0)}vmin');

  factory FlexBasis.vmax(num value) =>
      FlexBasis._('${_cssNumber(value, min: 0)}vmax');

  factory FlexBasis.ch(num value) =>
      FlexBasis._('${_cssNumber(value, min: 0)}ch');

  factory FlexBasis.pt(num value) =>
      FlexBasis._('${_cssNumber(value, min: 0)}pt');
}
