part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `grid-template-columns` style property.
///
/// [🇹🇷] `grid-template-columns` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `grid-template-columns` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(gridTemplateColumns: GridTemplateColumns.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class GridTemplateColumns extends PageDecorationValue {
  const GridTemplateColumns._(super.value) : super._();
  static const none = GridTemplateColumns._('none');
  static const minContent = GridTemplateColumns._('min-content');
  static const maxContent = GridTemplateColumns._('max-content');
  static const auto = GridTemplateColumns._('auto');
  static const subgrid = GridTemplateColumns._('subgrid');
  static const inherit = GridTemplateColumns._('inherit');
  static const initial = GridTemplateColumns._('initial');
  static const unset = GridTemplateColumns._('unset');
  static const revert = GridTemplateColumns._('revert');
  static const revertLayer = GridTemplateColumns._('revert-layer');

  factory GridTemplateColumns.px(num value) =>
      GridTemplateColumns._('${_cssNumber(value)}px');
  factory GridTemplateColumns.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      GridTemplateColumns.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory GridTemplateColumns.percent(num value) =>
      GridTemplateColumns._('${_cssNumber(value)}%');

  factory GridTemplateColumns.em(num value) =>
      GridTemplateColumns._('${_cssNumber(value)}em');

  factory GridTemplateColumns.rem(num value) =>
      GridTemplateColumns._('${_cssNumber(value)}rem');

  factory GridTemplateColumns.vw(num value) =>
      GridTemplateColumns._('${_cssNumber(value)}vw');

  factory GridTemplateColumns.vh(num value) =>
      GridTemplateColumns._('${_cssNumber(value)}vh');

  factory GridTemplateColumns.dvw(num value) =>
      GridTemplateColumns._('${_cssNumber(value)}dvw');

  factory GridTemplateColumns.dvh(num value) =>
      GridTemplateColumns._('${_cssNumber(value)}dvh');

  factory GridTemplateColumns.vmin(num value) =>
      GridTemplateColumns._('${_cssNumber(value)}vmin');

  factory GridTemplateColumns.vmax(num value) =>
      GridTemplateColumns._('${_cssNumber(value)}vmax');

  factory GridTemplateColumns.ch(num value) =>
      GridTemplateColumns._('${_cssNumber(value)}ch');

  factory GridTemplateColumns.pt(num value) =>
      GridTemplateColumns._('${_cssNumber(value)}pt');

  factory GridTemplateColumns.fr(num value) =>
      GridTemplateColumns._('${_cssNumber(value)}fr');

  factory GridTemplateColumns.tracks(List<GridTemplateColumns> values) =>
      GridTemplateColumns._(_cssGridTracks(values, allowRepeat: true));

  factory GridTemplateColumns.minMax(
    GridTemplateColumns minimum,
    GridTemplateColumns maximum,
  ) => GridTemplateColumns._(
    'minmax(${_cssGridBreadth(minimum, allowFlex: false)}, ${_cssGridBreadth(maximum)})',
  );

  factory GridTemplateColumns.fitContent(num pixels) =>
      GridTemplateColumns._('fit-content(${_cssNumber(pixels, min: 0)}px)');

  factory GridTemplateColumns.repeat(int count, GridTemplateColumns track) {
    if (count < 1) {
      log.warning(
        'Grid tekrar sayısı en az 1 olmalı. auto kullanılıyor.',
        sender: 'CSS',
      );
      return auto;
    }
    return GridTemplateColumns._(
      'repeat($count, ${_cssGridTracks([track], allowRepeat: false)})',
    );
  }
}
