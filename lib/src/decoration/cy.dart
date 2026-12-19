part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `cy` style property.
///
/// [🇹🇷] `cy` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `cy` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(cy: Cy.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Cy extends PageDecorationValue {
  const Cy._(super.value) : super._();
  static const inherit = Cy._('inherit');
  static const initial = Cy._('initial');
  static const unset = Cy._('unset');
  static const revert = Cy._('revert');
  static const revertLayer = Cy._('revert-layer');

  factory Cy.px(num value) => Cy._('${_cssNumber(value)}px');
  factory Cy.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      Cy.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory Cy.percent(num value) => Cy._('${_cssNumber(value)}%');

  factory Cy.em(num value) => Cy._('${_cssNumber(value)}em');

  factory Cy.rem(num value) => Cy._('${_cssNumber(value)}rem');

  factory Cy.vw(num value) => Cy._('${_cssNumber(value)}vw');

  factory Cy.vh(num value) => Cy._('${_cssNumber(value)}vh');

  factory Cy.dvw(num value) => Cy._('${_cssNumber(value)}dvw');

  factory Cy.dvh(num value) => Cy._('${_cssNumber(value)}dvh');

  factory Cy.vmin(num value) => Cy._('${_cssNumber(value)}vmin');

  factory Cy.vmax(num value) => Cy._('${_cssNumber(value)}vmax');

  factory Cy.ch(num value) => Cy._('${_cssNumber(value)}ch');

  factory Cy.pt(num value) => Cy._('${_cssNumber(value)}pt');
}
