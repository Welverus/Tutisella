part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `offset` style property.
///
/// [🇹🇷] `offset` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `offset` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(offset: Offset.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Offset extends PageDecorationValue {
  const Offset._(super.value) : super._();
  static const normal = Offset._('normal');
  static const auto = Offset._('auto');
  static const left = Offset._('left');
  static const center = Offset._('center');
  static const right = Offset._('right');
  static const top = Offset._('top');
  static const bottom = Offset._('bottom');
  static const none = Offset._('none');
  static const contentBox = Offset._('content-box');
  static const paddingBox = Offset._('padding-box');
  static const borderBox = Offset._('border-box');
  static const fillBox = Offset._('fill-box');
  static const strokeBox = Offset._('stroke-box');
  static const viewBox = Offset._('view-box');
  static const leftTop = Offset._('left top');
  static const leftBottom = Offset._('left bottom');
  static const rightTop = Offset._('right top');
  static const rightBottom = Offset._('right bottom');
  static const centerCenter = Offset._('center center');
  static const topLeft = Offset._('top left');
  static const topRight = Offset._('top right');
  static const bottomLeft = Offset._('bottom left');
  static const bottomRight = Offset._('bottom right');
  static const inherit = Offset._('inherit');
  static const initial = Offset._('initial');
  static const unset = Offset._('unset');
  static const revert = Offset._('revert');
  static const revertLayer = Offset._('revert-layer');

  factory Offset.px(num value) => Offset._('${_cssNumber(value)}px');
  factory Offset.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      Offset.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory Offset.percent(num value) => Offset._('${_cssNumber(value)}%');

  factory Offset.em(num value) => Offset._('${_cssNumber(value)}em');

  factory Offset.rem(num value) => Offset._('${_cssNumber(value)}rem');

  factory Offset.vw(num value) => Offset._('${_cssNumber(value)}vw');

  factory Offset.vh(num value) => Offset._('${_cssNumber(value)}vh');

  factory Offset.dvw(num value) => Offset._('${_cssNumber(value)}dvw');

  factory Offset.dvh(num value) => Offset._('${_cssNumber(value)}dvh');

  factory Offset.vmin(num value) => Offset._('${_cssNumber(value)}vmin');

  factory Offset.vmax(num value) => Offset._('${_cssNumber(value)}vmax');

  factory Offset.ch(num value) => Offset._('${_cssNumber(value)}ch');

  factory Offset.pt(num value) => Offset._('${_cssNumber(value)}pt');

  factory Offset.url(String url) => Offset._(_cssUrl(url));
}
