part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `grid-auto-columns` style property.
///
/// [🇹🇷] `grid-auto-columns` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `grid-auto-columns` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(gridAutoColumns: GridAutoColumns.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class GridAutoColumns extends PageDecorationValue {
  const GridAutoColumns._(super.value) : super._();
  static const minContent = GridAutoColumns._('min-content');
  static const maxContent = GridAutoColumns._('max-content');
  static const auto = GridAutoColumns._('auto');
  static const inherit = GridAutoColumns._('inherit');
  static const initial = GridAutoColumns._('initial');
  static const unset = GridAutoColumns._('unset');
  static const revert = GridAutoColumns._('revert');
  static const revertLayer = GridAutoColumns._('revert-layer');

  factory GridAutoColumns.px(num value) =>
      GridAutoColumns._('${_cssNumber(value)}px');
  factory GridAutoColumns.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      GridAutoColumns.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory GridAutoColumns.percent(num value) =>
      GridAutoColumns._('${_cssNumber(value)}%');

  factory GridAutoColumns.em(num value) =>
      GridAutoColumns._('${_cssNumber(value)}em');

  factory GridAutoColumns.rem(num value) =>
      GridAutoColumns._('${_cssNumber(value)}rem');

  factory GridAutoColumns.vw(num value) =>
      GridAutoColumns._('${_cssNumber(value)}vw');

  factory GridAutoColumns.vh(num value) =>
      GridAutoColumns._('${_cssNumber(value)}vh');

  factory GridAutoColumns.dvw(num value) =>
      GridAutoColumns._('${_cssNumber(value)}dvw');

  factory GridAutoColumns.dvh(num value) =>
      GridAutoColumns._('${_cssNumber(value)}dvh');

  factory GridAutoColumns.vmin(num value) =>
      GridAutoColumns._('${_cssNumber(value)}vmin');

  factory GridAutoColumns.vmax(num value) =>
      GridAutoColumns._('${_cssNumber(value)}vmax');

  factory GridAutoColumns.ch(num value) =>
      GridAutoColumns._('${_cssNumber(value)}ch');

  factory GridAutoColumns.pt(num value) =>
      GridAutoColumns._('${_cssNumber(value)}pt');

  factory GridAutoColumns.fr(num value) =>
      GridAutoColumns._('${_cssNumber(value)}fr');

  factory GridAutoColumns.tracks(List<GridAutoColumns> values) =>
      GridAutoColumns._(_cssGridTracks(values, allowRepeat: false));

  factory GridAutoColumns.minMax(
    GridAutoColumns minimum,
    GridAutoColumns maximum,
  ) => GridAutoColumns._(
    'minmax(${_cssGridBreadth(minimum, allowFlex: false)}, ${_cssGridBreadth(maximum)})',
  );

  factory GridAutoColumns.fitContent(num pixels) =>
      GridAutoColumns._('fit-content(${_cssNumber(pixels, min: 0)}px)');
}
