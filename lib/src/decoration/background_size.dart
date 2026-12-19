part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `background-size` style property.
///
/// [🇹🇷] `background-size` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `background-size` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(backgroundSize: BackgroundSize.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BackgroundSize extends PageDecorationValue {
  const BackgroundSize._(super.value) : super._();
  static const auto = BackgroundSize._('auto');
  static const cover = BackgroundSize._('cover');
  static const contain = BackgroundSize._('contain');
  static const inherit = BackgroundSize._('inherit');
  static const initial = BackgroundSize._('initial');
  static const unset = BackgroundSize._('unset');
  static const revert = BackgroundSize._('revert');
  static const revertLayer = BackgroundSize._('revert-layer');

  factory BackgroundSize.px(num value) =>
      BackgroundSize._('${_cssNumber(value, min: 0)}px');
  factory BackgroundSize.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      BackgroundSize.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory BackgroundSize.percent(num value) =>
      BackgroundSize._('${_cssNumber(value, min: 0)}%');

  factory BackgroundSize.em(num value) =>
      BackgroundSize._('${_cssNumber(value, min: 0)}em');

  factory BackgroundSize.rem(num value) =>
      BackgroundSize._('${_cssNumber(value, min: 0)}rem');

  factory BackgroundSize.vw(num value) =>
      BackgroundSize._('${_cssNumber(value, min: 0)}vw');

  factory BackgroundSize.vh(num value) =>
      BackgroundSize._('${_cssNumber(value, min: 0)}vh');

  factory BackgroundSize.dvw(num value) =>
      BackgroundSize._('${_cssNumber(value, min: 0)}dvw');

  factory BackgroundSize.dvh(num value) =>
      BackgroundSize._('${_cssNumber(value, min: 0)}dvh');

  factory BackgroundSize.vmin(num value) =>
      BackgroundSize._('${_cssNumber(value, min: 0)}vmin');

  factory BackgroundSize.vmax(num value) =>
      BackgroundSize._('${_cssNumber(value, min: 0)}vmax');

  factory BackgroundSize.ch(num value) =>
      BackgroundSize._('${_cssNumber(value, min: 0)}ch');

  factory BackgroundSize.pt(num value) =>
      BackgroundSize._('${_cssNumber(value, min: 0)}pt');

  factory BackgroundSize.size(num width, num height) => BackgroundSize._(
    '${_cssNumber(width, min: 0)}px ${_cssNumber(height, min: 0)}px',
  );
}
