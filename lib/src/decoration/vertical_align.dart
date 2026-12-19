part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `vertical-align` style property.
///
/// [🇹🇷] `vertical-align` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `vertical-align` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(verticalAlign: VerticalAlign.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class VerticalAlign extends PageDecorationValue {
  const VerticalAlign._(super.value) : super._();
  static const baseline = VerticalAlign._('baseline');
  static const sub = VerticalAlign._('sub');
  static const superValue = VerticalAlign._('super');
  static const textTop = VerticalAlign._('text-top');
  static const textBottom = VerticalAlign._('text-bottom');
  static const middle = VerticalAlign._('middle');
  static const top = VerticalAlign._('top');
  static const bottom = VerticalAlign._('bottom');
  static const inherit = VerticalAlign._('inherit');
  static const initial = VerticalAlign._('initial');
  static const unset = VerticalAlign._('unset');
  static const revert = VerticalAlign._('revert');
  static const revertLayer = VerticalAlign._('revert-layer');

  factory VerticalAlign.px(num value) =>
      VerticalAlign._('${_cssNumber(value)}px');
  factory VerticalAlign.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      VerticalAlign.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory VerticalAlign.percent(num value) =>
      VerticalAlign._('${_cssNumber(value)}%');

  factory VerticalAlign.em(num value) =>
      VerticalAlign._('${_cssNumber(value)}em');

  factory VerticalAlign.rem(num value) =>
      VerticalAlign._('${_cssNumber(value)}rem');

  factory VerticalAlign.vw(num value) =>
      VerticalAlign._('${_cssNumber(value)}vw');

  factory VerticalAlign.vh(num value) =>
      VerticalAlign._('${_cssNumber(value)}vh');

  factory VerticalAlign.dvw(num value) =>
      VerticalAlign._('${_cssNumber(value)}dvw');

  factory VerticalAlign.dvh(num value) =>
      VerticalAlign._('${_cssNumber(value)}dvh');

  factory VerticalAlign.vmin(num value) =>
      VerticalAlign._('${_cssNumber(value)}vmin');

  factory VerticalAlign.vmax(num value) =>
      VerticalAlign._('${_cssNumber(value)}vmax');

  factory VerticalAlign.ch(num value) =>
      VerticalAlign._('${_cssNumber(value)}ch');

  factory VerticalAlign.pt(num value) =>
      VerticalAlign._('${_cssNumber(value)}pt');
}
