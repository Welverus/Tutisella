part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `column-width` style property.
///
/// [🇹🇷] `column-width` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `column-width` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(columnWidth: ColumnWidth.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ColumnWidth extends PageDecorationValue {
  const ColumnWidth._(super.value) : super._();
  static const auto = ColumnWidth._('auto');
  static const inherit = ColumnWidth._('inherit');
  static const initial = ColumnWidth._('initial');
  static const unset = ColumnWidth._('unset');
  static const revert = ColumnWidth._('revert');
  static const revertLayer = ColumnWidth._('revert-layer');

  factory ColumnWidth.px(num value) =>
      ColumnWidth._('${_cssNumber(value, min: 0)}px');
  factory ColumnWidth.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      ColumnWidth.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory ColumnWidth.em(num value) =>
      ColumnWidth._('${_cssNumber(value, min: 0)}em');

  factory ColumnWidth.rem(num value) =>
      ColumnWidth._('${_cssNumber(value, min: 0)}rem');

  factory ColumnWidth.vw(num value) =>
      ColumnWidth._('${_cssNumber(value, min: 0)}vw');

  factory ColumnWidth.vh(num value) =>
      ColumnWidth._('${_cssNumber(value, min: 0)}vh');

  factory ColumnWidth.dvw(num value) =>
      ColumnWidth._('${_cssNumber(value, min: 0)}dvw');

  factory ColumnWidth.dvh(num value) =>
      ColumnWidth._('${_cssNumber(value, min: 0)}dvh');

  factory ColumnWidth.vmin(num value) =>
      ColumnWidth._('${_cssNumber(value, min: 0)}vmin');

  factory ColumnWidth.vmax(num value) =>
      ColumnWidth._('${_cssNumber(value, min: 0)}vmax');

  factory ColumnWidth.ch(num value) =>
      ColumnWidth._('${_cssNumber(value, min: 0)}ch');

  factory ColumnWidth.pt(num value) =>
      ColumnWidth._('${_cssNumber(value, min: 0)}pt');
}
