part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `background` style property.
///
/// [🇹🇷] `background` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `background` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(background: Background.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Background extends PageDecorationValue {
  const Background._(super.value) : super._();
  static const left = Background._('left');
  static const right = Background._('right');
  static const top = Background._('top');
  static const bottom = Background._('bottom');
  static const center = Background._('center');
  static const none = Background._('none');
  static const repeatX = Background._('repeat-x');
  static const repeatY = Background._('repeat-y');
  static const repeat = Background._('repeat');
  static const space = Background._('space');
  static const round = Background._('round');
  static const noRepeat = Background._('no-repeat');
  static const scroll = Background._('scroll');
  static const fixed = Background._('fixed');
  static const local = Background._('local');
  static const contentBox = Background._('content-box');
  static const paddingBox = Background._('padding-box');
  static const borderBox = Background._('border-box');
  static const leftTop = Background._('left top');
  static const leftBottom = Background._('left bottom');
  static const rightTop = Background._('right top');
  static const rightBottom = Background._('right bottom');
  static const centerCenter = Background._('center center');
  static const topLeft = Background._('top left');
  static const topRight = Background._('top right');
  static const bottomLeft = Background._('bottom left');
  static const bottomRight = Background._('bottom right');
  static const repeatNoRepeat = Background._('repeat no-repeat');
  static const noRepeatRepeat = Background._('no-repeat repeat');
  static const inherit = Background._('inherit');
  static const initial = Background._('initial');
  static const unset = Background._('unset');
  static const revert = Background._('revert');
  static const revertLayer = Background._('revert-layer');

  factory Background.px(num value) => Background._('${_cssNumber(value)}px');
  factory Background.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      Background.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory Background.percent(num value) =>
      Background._('${_cssNumber(value)}%');

  factory Background.em(num value) => Background._('${_cssNumber(value)}em');

  factory Background.rem(num value) => Background._('${_cssNumber(value)}rem');

  factory Background.vw(num value) => Background._('${_cssNumber(value)}vw');

  factory Background.vh(num value) => Background._('${_cssNumber(value)}vh');

  factory Background.dvw(num value) => Background._('${_cssNumber(value)}dvw');

  factory Background.dvh(num value) => Background._('${_cssNumber(value)}dvh');

  factory Background.vmin(num value) =>
      Background._('${_cssNumber(value)}vmin');

  factory Background.vmax(num value) =>
      Background._('${_cssNumber(value)}vmax');

  factory Background.ch(num value) => Background._('${_cssNumber(value)}ch');

  factory Background.pt(num value) => Background._('${_cssNumber(value)}pt');

  factory Background.url(String url) => Background._(_cssUrl(url));
}
