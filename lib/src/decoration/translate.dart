part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `translate` style property.
///
/// [🇹🇷] `translate` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `translate` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(translate: Translate.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Translate extends PageDecorationValue {
  const Translate._(super.value) : super._();
  static const none = Translate._('none');
  static const inherit = Translate._('inherit');
  static const initial = Translate._('initial');
  static const unset = Translate._('unset');
  static const revert = Translate._('revert');
  static const revertLayer = Translate._('revert-layer');

  factory Translate.px(num value) => Translate._('${_cssNumber(value)}px');
  factory Translate.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      Translate.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory Translate.percent(num value) => Translate._('${_cssNumber(value)}%');

  factory Translate.em(num value) => Translate._('${_cssNumber(value)}em');

  factory Translate.rem(num value) => Translate._('${_cssNumber(value)}rem');

  factory Translate.vw(num value) => Translate._('${_cssNumber(value)}vw');

  factory Translate.vh(num value) => Translate._('${_cssNumber(value)}vh');

  factory Translate.dvw(num value) => Translate._('${_cssNumber(value)}dvw');

  factory Translate.dvh(num value) => Translate._('${_cssNumber(value)}dvh');

  factory Translate.vmin(num value) => Translate._('${_cssNumber(value)}vmin');

  factory Translate.vmax(num value) => Translate._('${_cssNumber(value)}vmax');

  factory Translate.ch(num value) => Translate._('${_cssNumber(value)}ch');

  factory Translate.pt(num value) => Translate._('${_cssNumber(value)}pt');
}
