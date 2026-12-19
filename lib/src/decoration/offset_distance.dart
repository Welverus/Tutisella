part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `offset-distance` style property.
///
/// [🇹🇷] `offset-distance` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `offset-distance` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(offsetDistance: OffsetDistance.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class OffsetDistance extends PageDecorationValue {
  const OffsetDistance._(super.value) : super._();
  static const inherit = OffsetDistance._('inherit');
  static const initial = OffsetDistance._('initial');
  static const unset = OffsetDistance._('unset');
  static const revert = OffsetDistance._('revert');
  static const revertLayer = OffsetDistance._('revert-layer');

  factory OffsetDistance.px(num value) =>
      OffsetDistance._('${_cssNumber(value)}px');
  factory OffsetDistance.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      OffsetDistance.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory OffsetDistance.percent(num value) =>
      OffsetDistance._('${_cssNumber(value)}%');

  factory OffsetDistance.em(num value) =>
      OffsetDistance._('${_cssNumber(value)}em');

  factory OffsetDistance.rem(num value) =>
      OffsetDistance._('${_cssNumber(value)}rem');

  factory OffsetDistance.vw(num value) =>
      OffsetDistance._('${_cssNumber(value)}vw');

  factory OffsetDistance.vh(num value) =>
      OffsetDistance._('${_cssNumber(value)}vh');

  factory OffsetDistance.dvw(num value) =>
      OffsetDistance._('${_cssNumber(value)}dvw');

  factory OffsetDistance.dvh(num value) =>
      OffsetDistance._('${_cssNumber(value)}dvh');

  factory OffsetDistance.vmin(num value) =>
      OffsetDistance._('${_cssNumber(value)}vmin');

  factory OffsetDistance.vmax(num value) =>
      OffsetDistance._('${_cssNumber(value)}vmax');

  factory OffsetDistance.ch(num value) =>
      OffsetDistance._('${_cssNumber(value)}ch');

  factory OffsetDistance.pt(num value) =>
      OffsetDistance._('${_cssNumber(value)}pt');
}
