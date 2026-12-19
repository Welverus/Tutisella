part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `flex` style property.
///
/// [🇹🇷] `flex` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `flex` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(flex: Flex.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Flex extends PageDecorationValue {
  const Flex._(super.value) : super._();
  static const none = Flex._('none');
  static const content = Flex._('content');
  static const auto = Flex._('auto');
  static const minContent = Flex._('min-content');
  static const maxContent = Flex._('max-content');
  static const fitContent = Flex._('fit-content');
  static const stretch = Flex._('stretch');
  static const intrinsic = Flex._('intrinsic');
  static const minIntrinsic = Flex._('min-intrinsic');
  static const inherit = Flex._('inherit');
  static const initial = Flex._('initial');
  static const unset = Flex._('unset');
  static const revert = Flex._('revert');
  static const revertLayer = Flex._('revert-layer');

  factory Flex.number(num value) => Flex._(_cssNumber(value));

  factory Flex.px(num value) => Flex._('${_cssNumber(value, min: 0)}px');
  factory Flex.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      Flex.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory Flex.percent(num value) => Flex._('${_cssNumber(value, min: 0)}%');

  factory Flex.em(num value) => Flex._('${_cssNumber(value, min: 0)}em');

  factory Flex.rem(num value) => Flex._('${_cssNumber(value, min: 0)}rem');

  factory Flex.vw(num value) => Flex._('${_cssNumber(value, min: 0)}vw');

  factory Flex.vh(num value) => Flex._('${_cssNumber(value, min: 0)}vh');

  factory Flex.dvw(num value) => Flex._('${_cssNumber(value, min: 0)}dvw');

  factory Flex.dvh(num value) => Flex._('${_cssNumber(value, min: 0)}dvh');

  factory Flex.vmin(num value) => Flex._('${_cssNumber(value, min: 0)}vmin');

  factory Flex.vmax(num value) => Flex._('${_cssNumber(value, min: 0)}vmax');

  factory Flex.ch(num value) => Flex._('${_cssNumber(value, min: 0)}ch');

  factory Flex.pt(num value) => Flex._('${_cssNumber(value, min: 0)}pt');
}
