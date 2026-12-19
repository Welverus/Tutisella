part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `mask-size` style property.
///
/// [🇹🇷] `mask-size` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `mask-size` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(maskSize: MaskSize.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MaskSize extends PageDecorationValue {
  const MaskSize._(super.value) : super._();
  static const auto = MaskSize._('auto');
  static const cover = MaskSize._('cover');
  static const contain = MaskSize._('contain');
  static const inherit = MaskSize._('inherit');
  static const initial = MaskSize._('initial');
  static const unset = MaskSize._('unset');
  static const revert = MaskSize._('revert');
  static const revertLayer = MaskSize._('revert-layer');

  factory MaskSize.px(num value) =>
      MaskSize._('${_cssNumber(value, min: 0)}px');
  factory MaskSize.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      MaskSize.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory MaskSize.percent(num value) =>
      MaskSize._('${_cssNumber(value, min: 0)}%');

  factory MaskSize.em(num value) =>
      MaskSize._('${_cssNumber(value, min: 0)}em');

  factory MaskSize.rem(num value) =>
      MaskSize._('${_cssNumber(value, min: 0)}rem');

  factory MaskSize.vw(num value) =>
      MaskSize._('${_cssNumber(value, min: 0)}vw');

  factory MaskSize.vh(num value) =>
      MaskSize._('${_cssNumber(value, min: 0)}vh');

  factory MaskSize.dvw(num value) =>
      MaskSize._('${_cssNumber(value, min: 0)}dvw');

  factory MaskSize.dvh(num value) =>
      MaskSize._('${_cssNumber(value, min: 0)}dvh');

  factory MaskSize.vmin(num value) =>
      MaskSize._('${_cssNumber(value, min: 0)}vmin');

  factory MaskSize.vmax(num value) =>
      MaskSize._('${_cssNumber(value, min: 0)}vmax');

  factory MaskSize.ch(num value) =>
      MaskSize._('${_cssNumber(value, min: 0)}ch');

  factory MaskSize.pt(num value) =>
      MaskSize._('${_cssNumber(value, min: 0)}pt');

  factory MaskSize.size(num width, num height) => MaskSize._(
    '${_cssNumber(width, min: 0)}px ${_cssNumber(height, min: 0)}px',
  );
}
