part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `margin` style property.
///
/// [🇹🇷] `margin` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `margin` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(margin: Margin.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Margin extends PageDecorationValue {
  const Margin._(super.value) : super._();
  static const auto = Margin._('auto');
  static const inherit = Margin._('inherit');
  static const initial = Margin._('initial');
  static const unset = Margin._('unset');
  static const revert = Margin._('revert');
  static const revertLayer = Margin._('revert-layer');

  factory Margin.px(num value) => Margin._('${_cssNumber(value)}px');
  factory Margin.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      Margin.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory Margin.percent(num value) => Margin._('${_cssNumber(value)}%');

  factory Margin.em(num value) => Margin._('${_cssNumber(value)}em');

  factory Margin.rem(num value) => Margin._('${_cssNumber(value)}rem');

  factory Margin.vw(num value) => Margin._('${_cssNumber(value)}vw');

  factory Margin.vh(num value) => Margin._('${_cssNumber(value)}vh');

  factory Margin.dvw(num value) => Margin._('${_cssNumber(value)}dvw');

  factory Margin.dvh(num value) => Margin._('${_cssNumber(value)}dvh');

  factory Margin.vmin(num value) => Margin._('${_cssNumber(value)}vmin');

  factory Margin.vmax(num value) => Margin._('${_cssNumber(value)}vmax');

  factory Margin.ch(num value) => Margin._('${_cssNumber(value)}ch');

  factory Margin.pt(num value) => Margin._('${_cssNumber(value)}pt');

  factory Margin.symmetric({num vertical = 0, num horizontal = 0}) =>
      Margin._('${_cssNumber(vertical)}px ${_cssNumber(horizontal)}px');

  factory Margin.only({
    num top = 0,
    num right = 0,
    num bottom = 0,
    num left = 0,
  }) => Margin._(
    '${_cssNumber(top)}px ${_cssNumber(right)}px ${_cssNumber(bottom)}px ${_cssNumber(left)}px',
  );
}
