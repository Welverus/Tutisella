part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `padding` style property.
///
/// [🇹🇷] `padding` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `padding` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(padding: Padding.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Padding extends PageDecorationValue {
  const Padding._(super.value) : super._();
  static const inherit = Padding._('inherit');
  static const initial = Padding._('initial');
  static const unset = Padding._('unset');
  static const revert = Padding._('revert');
  static const revertLayer = Padding._('revert-layer');

  factory Padding.px(num value) => Padding._('${_cssNumber(value, min: 0)}px');
  factory Padding.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      Padding.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory Padding.percent(num value) =>
      Padding._('${_cssNumber(value, min: 0)}%');

  factory Padding.em(num value) => Padding._('${_cssNumber(value, min: 0)}em');

  factory Padding.rem(num value) =>
      Padding._('${_cssNumber(value, min: 0)}rem');

  factory Padding.vw(num value) => Padding._('${_cssNumber(value, min: 0)}vw');

  factory Padding.vh(num value) => Padding._('${_cssNumber(value, min: 0)}vh');

  factory Padding.dvw(num value) =>
      Padding._('${_cssNumber(value, min: 0)}dvw');

  factory Padding.dvh(num value) =>
      Padding._('${_cssNumber(value, min: 0)}dvh');

  factory Padding.vmin(num value) =>
      Padding._('${_cssNumber(value, min: 0)}vmin');

  factory Padding.vmax(num value) =>
      Padding._('${_cssNumber(value, min: 0)}vmax');

  factory Padding.ch(num value) => Padding._('${_cssNumber(value, min: 0)}ch');

  factory Padding.pt(num value) => Padding._('${_cssNumber(value, min: 0)}pt');

  factory Padding.symmetric({num vertical = 0, num horizontal = 0}) =>
      Padding._(
        '${_cssNumber(vertical, min: 0)}px ${_cssNumber(horizontal, min: 0)}px',
      );

  factory Padding.only({
    num top = 0,
    num right = 0,
    num bottom = 0,
    num left = 0,
  }) => Padding._(
    '${_cssNumber(top, min: 0)}px ${_cssNumber(right, min: 0)}px ${_cssNumber(bottom, min: 0)}px ${_cssNumber(left, min: 0)}px',
  );
}
