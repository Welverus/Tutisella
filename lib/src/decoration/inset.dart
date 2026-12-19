part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `inset` style property.
///
/// [🇹🇷] `inset` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `inset` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(inset: Inset.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Inset extends PageDecorationValue {
  const Inset._(super.value) : super._();
  static const auto = Inset._('auto');
  static const inherit = Inset._('inherit');
  static const initial = Inset._('initial');
  static const unset = Inset._('unset');
  static const revert = Inset._('revert');
  static const revertLayer = Inset._('revert-layer');

  factory Inset.px(num value) => Inset._('${_cssNumber(value)}px');
  factory Inset.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      Inset.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory Inset.percent(num value) => Inset._('${_cssNumber(value)}%');

  factory Inset.em(num value) => Inset._('${_cssNumber(value)}em');

  factory Inset.rem(num value) => Inset._('${_cssNumber(value)}rem');

  factory Inset.vw(num value) => Inset._('${_cssNumber(value)}vw');

  factory Inset.vh(num value) => Inset._('${_cssNumber(value)}vh');

  factory Inset.dvw(num value) => Inset._('${_cssNumber(value)}dvw');

  factory Inset.dvh(num value) => Inset._('${_cssNumber(value)}dvh');

  factory Inset.vmin(num value) => Inset._('${_cssNumber(value)}vmin');

  factory Inset.vmax(num value) => Inset._('${_cssNumber(value)}vmax');

  factory Inset.ch(num value) => Inset._('${_cssNumber(value)}ch');

  factory Inset.pt(num value) => Inset._('${_cssNumber(value)}pt');

  factory Inset.symmetric({num vertical = 0, num horizontal = 0}) =>
      Inset._('${_cssNumber(vertical)}px ${_cssNumber(horizontal)}px');

  factory Inset.only({
    num top = 0,
    num right = 0,
    num bottom = 0,
    num left = 0,
  }) => Inset._(
    '${_cssNumber(top)}px ${_cssNumber(right)}px ${_cssNumber(bottom)}px ${_cssNumber(left)}px',
  );
}
