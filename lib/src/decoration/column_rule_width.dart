part of '../decoration.dart';

final class ColumnRuleWidth extends PageDecorationValue {
  const ColumnRuleWidth._(super.value) : super._();
  static const thin = ColumnRuleWidth._('thin');
  static const medium = ColumnRuleWidth._('medium');
  static const thick = ColumnRuleWidth._('thick');
  static const inherit = ColumnRuleWidth._('inherit');
  static const initial = ColumnRuleWidth._('initial');
  static const unset = ColumnRuleWidth._('unset');
  static const revert = ColumnRuleWidth._('revert');
  static const revertLayer = ColumnRuleWidth._('revert-layer');

  factory ColumnRuleWidth.px(num value) =>
      ColumnRuleWidth._('${_cssNumber(value)}px');
  factory ColumnRuleWidth.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      ColumnRuleWidth.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory ColumnRuleWidth.em(num value) =>
      ColumnRuleWidth._('${_cssNumber(value)}em');

  factory ColumnRuleWidth.rem(num value) =>
      ColumnRuleWidth._('${_cssNumber(value)}rem');

  factory ColumnRuleWidth.vw(num value) =>
      ColumnRuleWidth._('${_cssNumber(value)}vw');

  factory ColumnRuleWidth.vh(num value) =>
      ColumnRuleWidth._('${_cssNumber(value)}vh');

  factory ColumnRuleWidth.dvw(num value) =>
      ColumnRuleWidth._('${_cssNumber(value)}dvw');

  factory ColumnRuleWidth.dvh(num value) =>
      ColumnRuleWidth._('${_cssNumber(value)}dvh');

  factory ColumnRuleWidth.vmin(num value) =>
      ColumnRuleWidth._('${_cssNumber(value)}vmin');

  factory ColumnRuleWidth.vmax(num value) =>
      ColumnRuleWidth._('${_cssNumber(value)}vmax');

  factory ColumnRuleWidth.ch(num value) =>
      ColumnRuleWidth._('${_cssNumber(value)}ch');

  factory ColumnRuleWidth.pt(num value) =>
      ColumnRuleWidth._('${_cssNumber(value)}pt');
}
