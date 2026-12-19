part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `tab-size` style property.
///
/// [🇹🇷] `tab-size` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `tab-size` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(tabSize: TabSize.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class TabSize extends PageDecorationValue {
  const TabSize._(super.value) : super._();
  static const inherit = TabSize._('inherit');
  static const initial = TabSize._('initial');
  static const unset = TabSize._('unset');
  static const revert = TabSize._('revert');
  static const revertLayer = TabSize._('revert-layer');

  factory TabSize.number(int value) =>
      TabSize._(_cssNumber(value, integer: true));

  factory TabSize.px(num value) => TabSize._('${_cssNumber(value)}px');
  factory TabSize.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      TabSize.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory TabSize.em(num value) => TabSize._('${_cssNumber(value)}em');

  factory TabSize.rem(num value) => TabSize._('${_cssNumber(value)}rem');

  factory TabSize.vw(num value) => TabSize._('${_cssNumber(value)}vw');

  factory TabSize.vh(num value) => TabSize._('${_cssNumber(value)}vh');

  factory TabSize.dvw(num value) => TabSize._('${_cssNumber(value)}dvw');

  factory TabSize.dvh(num value) => TabSize._('${_cssNumber(value)}dvh');

  factory TabSize.vmin(num value) => TabSize._('${_cssNumber(value)}vmin');

  factory TabSize.vmax(num value) => TabSize._('${_cssNumber(value)}vmax');

  factory TabSize.ch(num value) => TabSize._('${_cssNumber(value)}ch');

  factory TabSize.pt(num value) => TabSize._('${_cssNumber(value)}pt');
}
