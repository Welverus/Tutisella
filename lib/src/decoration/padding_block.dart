part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `padding-block` style property.
///
/// [🇹🇷] `padding-block` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `padding-block` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(paddingBlock: PaddingBlock.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class PaddingBlock extends PageDecorationValue {
  const PaddingBlock._(super.value) : super._();
  static const inherit = PaddingBlock._('inherit');
  static const initial = PaddingBlock._('initial');
  static const unset = PaddingBlock._('unset');
  static const revert = PaddingBlock._('revert');
  static const revertLayer = PaddingBlock._('revert-layer');

  factory PaddingBlock.px(num value) =>
      PaddingBlock._('${_cssNumber(value, min: 0)}px');
  factory PaddingBlock.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      PaddingBlock.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory PaddingBlock.percent(num value) =>
      PaddingBlock._('${_cssNumber(value, min: 0)}%');

  factory PaddingBlock.em(num value) =>
      PaddingBlock._('${_cssNumber(value, min: 0)}em');

  factory PaddingBlock.rem(num value) =>
      PaddingBlock._('${_cssNumber(value, min: 0)}rem');

  factory PaddingBlock.vw(num value) =>
      PaddingBlock._('${_cssNumber(value, min: 0)}vw');

  factory PaddingBlock.vh(num value) =>
      PaddingBlock._('${_cssNumber(value, min: 0)}vh');

  factory PaddingBlock.dvw(num value) =>
      PaddingBlock._('${_cssNumber(value, min: 0)}dvw');

  factory PaddingBlock.dvh(num value) =>
      PaddingBlock._('${_cssNumber(value, min: 0)}dvh');

  factory PaddingBlock.vmin(num value) =>
      PaddingBlock._('${_cssNumber(value, min: 0)}vmin');

  factory PaddingBlock.vmax(num value) =>
      PaddingBlock._('${_cssNumber(value, min: 0)}vmax');

  factory PaddingBlock.ch(num value) =>
      PaddingBlock._('${_cssNumber(value, min: 0)}ch');

  factory PaddingBlock.pt(num value) =>
      PaddingBlock._('${_cssNumber(value, min: 0)}pt');

  factory PaddingBlock.pair(num start, num end) => PaddingBlock._(
    '${_cssNumber(start, min: 0)}px ${_cssNumber(end, min: 0)}px',
  );
}
