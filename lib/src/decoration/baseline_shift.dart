part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `baseline-shift` style property.
///
/// [🇹🇷] `baseline-shift` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `baseline-shift` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(baselineShift: BaselineShift.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BaselineShift extends PageDecorationValue {
  const BaselineShift._(super.value) : super._();
  static const baseline = BaselineShift._('baseline');
  static const sub = BaselineShift._('sub');
  static const superValue = BaselineShift._('super');
  static const inherit = BaselineShift._('inherit');
  static const initial = BaselineShift._('initial');
  static const unset = BaselineShift._('unset');
  static const revert = BaselineShift._('revert');
  static const revertLayer = BaselineShift._('revert-layer');

  factory BaselineShift.number(num value) => BaselineShift._(_cssNumber(value));

  factory BaselineShift.px(num value) =>
      BaselineShift._('${_cssNumber(value)}px');
  factory BaselineShift.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      BaselineShift.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory BaselineShift.percent(num value) =>
      BaselineShift._('${_cssNumber(value)}%');

  factory BaselineShift.em(num value) =>
      BaselineShift._('${_cssNumber(value)}em');

  factory BaselineShift.rem(num value) =>
      BaselineShift._('${_cssNumber(value)}rem');

  factory BaselineShift.vw(num value) =>
      BaselineShift._('${_cssNumber(value)}vw');

  factory BaselineShift.vh(num value) =>
      BaselineShift._('${_cssNumber(value)}vh');

  factory BaselineShift.dvw(num value) =>
      BaselineShift._('${_cssNumber(value)}dvw');

  factory BaselineShift.dvh(num value) =>
      BaselineShift._('${_cssNumber(value)}dvh');

  factory BaselineShift.vmin(num value) =>
      BaselineShift._('${_cssNumber(value)}vmin');

  factory BaselineShift.vmax(num value) =>
      BaselineShift._('${_cssNumber(value)}vmax');

  factory BaselineShift.ch(num value) =>
      BaselineShift._('${_cssNumber(value)}ch');

  factory BaselineShift.pt(num value) =>
      BaselineShift._('${_cssNumber(value)}pt');
}
