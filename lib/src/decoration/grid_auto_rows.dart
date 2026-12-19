part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `grid-auto-rows` style property.
///
/// [🇹🇷] `grid-auto-rows` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `grid-auto-rows` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(gridAutoRows: GridAutoRows.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class GridAutoRows extends PageDecorationValue {
  const GridAutoRows._(super.value) : super._();
  static const minContent = GridAutoRows._('min-content');
  static const maxContent = GridAutoRows._('max-content');
  static const auto = GridAutoRows._('auto');
  static const inherit = GridAutoRows._('inherit');
  static const initial = GridAutoRows._('initial');
  static const unset = GridAutoRows._('unset');
  static const revert = GridAutoRows._('revert');
  static const revertLayer = GridAutoRows._('revert-layer');

  factory GridAutoRows.px(num value) =>
      GridAutoRows._('${_cssNumber(value)}px');
  factory GridAutoRows.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      GridAutoRows.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory GridAutoRows.percent(num value) =>
      GridAutoRows._('${_cssNumber(value)}%');

  factory GridAutoRows.em(num value) =>
      GridAutoRows._('${_cssNumber(value)}em');

  factory GridAutoRows.rem(num value) =>
      GridAutoRows._('${_cssNumber(value)}rem');

  factory GridAutoRows.vw(num value) =>
      GridAutoRows._('${_cssNumber(value)}vw');

  factory GridAutoRows.vh(num value) =>
      GridAutoRows._('${_cssNumber(value)}vh');

  factory GridAutoRows.dvw(num value) =>
      GridAutoRows._('${_cssNumber(value)}dvw');

  factory GridAutoRows.dvh(num value) =>
      GridAutoRows._('${_cssNumber(value)}dvh');

  factory GridAutoRows.vmin(num value) =>
      GridAutoRows._('${_cssNumber(value)}vmin');

  factory GridAutoRows.vmax(num value) =>
      GridAutoRows._('${_cssNumber(value)}vmax');

  factory GridAutoRows.ch(num value) =>
      GridAutoRows._('${_cssNumber(value)}ch');

  factory GridAutoRows.pt(num value) =>
      GridAutoRows._('${_cssNumber(value)}pt');

  factory GridAutoRows.fr(num value) =>
      GridAutoRows._('${_cssNumber(value)}fr');

  factory GridAutoRows.tracks(List<GridAutoRows> values) =>
      GridAutoRows._(_cssGridTracks(values, allowRepeat: false));

  factory GridAutoRows.minMax(
    GridAutoRows minimum,
    GridAutoRows maximum,
  ) => GridAutoRows._(
    'minmax(${_cssGridBreadth(minimum, allowFlex: false)}, ${_cssGridBreadth(maximum)})',
  );

  factory GridAutoRows.fitContent(num pixels) =>
      GridAutoRows._('fit-content(${_cssNumber(pixels, min: 0)}px)');
}
