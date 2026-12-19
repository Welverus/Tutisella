part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `columns` style property.
///
/// [🇹🇷] `columns` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `columns` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(columns: Columns.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Columns extends PageDecorationValue {
  const Columns._(super.value) : super._();
  static const auto = Columns._('auto');
  static const inherit = Columns._('inherit');
  static const initial = Columns._('initial');
  static const unset = Columns._('unset');
  static const revert = Columns._('revert');
  static const revertLayer = Columns._('revert-layer');

  factory Columns.number(int value) =>
      Columns._(_cssNumber(value, integer: true));

  factory Columns.px(num value) => Columns._('${_cssNumber(value, min: 0)}px');
  factory Columns.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      Columns.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory Columns.em(num value) => Columns._('${_cssNumber(value, min: 0)}em');

  factory Columns.rem(num value) =>
      Columns._('${_cssNumber(value, min: 0)}rem');

  factory Columns.vw(num value) => Columns._('${_cssNumber(value, min: 0)}vw');

  factory Columns.vh(num value) => Columns._('${_cssNumber(value, min: 0)}vh');

  factory Columns.dvw(num value) =>
      Columns._('${_cssNumber(value, min: 0)}dvw');

  factory Columns.dvh(num value) =>
      Columns._('${_cssNumber(value, min: 0)}dvh');

  factory Columns.vmin(num value) =>
      Columns._('${_cssNumber(value, min: 0)}vmin');

  factory Columns.vmax(num value) =>
      Columns._('${_cssNumber(value, min: 0)}vmax');

  factory Columns.ch(num value) => Columns._('${_cssNumber(value, min: 0)}ch');

  factory Columns.pt(num value) => Columns._('${_cssNumber(value, min: 0)}pt');
}
