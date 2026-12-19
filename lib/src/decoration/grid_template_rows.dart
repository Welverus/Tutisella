part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `grid-template-rows` style property.
///
/// [🇹🇷] `grid-template-rows` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `grid-template-rows` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(gridTemplateRows: GridTemplateRows.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class GridTemplateRows extends PageDecorationValue {
  const GridTemplateRows._(super.value) : super._();
  static const none = GridTemplateRows._('none');
  static const minContent = GridTemplateRows._('min-content');
  static const maxContent = GridTemplateRows._('max-content');
  static const auto = GridTemplateRows._('auto');
  static const subgrid = GridTemplateRows._('subgrid');
  static const inherit = GridTemplateRows._('inherit');
  static const initial = GridTemplateRows._('initial');
  static const unset = GridTemplateRows._('unset');
  static const revert = GridTemplateRows._('revert');
  static const revertLayer = GridTemplateRows._('revert-layer');

  factory GridTemplateRows.px(num value) =>
      GridTemplateRows._('${_cssNumber(value)}px');
  factory GridTemplateRows.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      GridTemplateRows.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory GridTemplateRows.percent(num value) =>
      GridTemplateRows._('${_cssNumber(value)}%');

  factory GridTemplateRows.em(num value) =>
      GridTemplateRows._('${_cssNumber(value)}em');

  factory GridTemplateRows.rem(num value) =>
      GridTemplateRows._('${_cssNumber(value)}rem');

  factory GridTemplateRows.vw(num value) =>
      GridTemplateRows._('${_cssNumber(value)}vw');

  factory GridTemplateRows.vh(num value) =>
      GridTemplateRows._('${_cssNumber(value)}vh');

  factory GridTemplateRows.dvw(num value) =>
      GridTemplateRows._('${_cssNumber(value)}dvw');

  factory GridTemplateRows.dvh(num value) =>
      GridTemplateRows._('${_cssNumber(value)}dvh');

  factory GridTemplateRows.vmin(num value) =>
      GridTemplateRows._('${_cssNumber(value)}vmin');

  factory GridTemplateRows.vmax(num value) =>
      GridTemplateRows._('${_cssNumber(value)}vmax');

  factory GridTemplateRows.ch(num value) =>
      GridTemplateRows._('${_cssNumber(value)}ch');

  factory GridTemplateRows.pt(num value) =>
      GridTemplateRows._('${_cssNumber(value)}pt');

  factory GridTemplateRows.fr(num value) =>
      GridTemplateRows._('${_cssNumber(value)}fr');

  factory GridTemplateRows.tracks(List<GridTemplateRows> values) =>
      GridTemplateRows._(_cssGridTracks(values, allowRepeat: true));

  factory GridTemplateRows.minMax(
    GridTemplateRows minimum,
    GridTemplateRows maximum,
  ) => GridTemplateRows._(
    'minmax(${_cssGridBreadth(minimum, allowFlex: false)}, ${_cssGridBreadth(maximum)})',
  );

  factory GridTemplateRows.fitContent(num pixels) =>
      GridTemplateRows._('fit-content(${_cssNumber(pixels, min: 0)}px)');

  factory GridTemplateRows.repeat(int count, GridTemplateRows track) {
    if (count < 1) {
      log.warning(
        'Grid tekrar sayısı en az 1 olmalı. auto kullanılıyor.',
        sender: 'CSS',
      );
      return auto;
    }
    return GridTemplateRows._(
      'repeat($count, ${_cssGridTracks([track], allowRepeat: false)})',
    );
  }
}
