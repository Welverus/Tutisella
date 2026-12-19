part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `mask` style property.
///
/// [🇹🇷] `mask` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `mask` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(mask: Mask.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Mask extends PageDecorationValue {
  const Mask._(super.value) : super._();
  static const none = Mask._('none');
  static const left = Mask._('left');
  static const right = Mask._('right');
  static const top = Mask._('top');
  static const bottom = Mask._('bottom');
  static const center = Mask._('center');
  static const repeatX = Mask._('repeat-x');
  static const repeatY = Mask._('repeat-y');
  static const repeat = Mask._('repeat');
  static const space = Mask._('space');
  static const round = Mask._('round');
  static const noRepeat = Mask._('no-repeat');
  static const contentBox = Mask._('content-box');
  static const paddingBox = Mask._('padding-box');
  static const borderBox = Mask._('border-box');
  static const marginBox = Mask._('margin-box');
  static const fillBox = Mask._('fill-box');
  static const strokeBox = Mask._('stroke-box');
  static const viewBox = Mask._('view-box');
  static const noClip = Mask._('no-clip');
  static const add = Mask._('add');
  static const subtract = Mask._('subtract');
  static const intersect = Mask._('intersect');
  static const exclude = Mask._('exclude');
  static const alpha = Mask._('alpha');
  static const luminance = Mask._('luminance');
  static const matchSource = Mask._('match-source');
  static const leftTop = Mask._('left top');
  static const leftBottom = Mask._('left bottom');
  static const rightTop = Mask._('right top');
  static const rightBottom = Mask._('right bottom');
  static const centerCenter = Mask._('center center');
  static const topLeft = Mask._('top left');
  static const topRight = Mask._('top right');
  static const bottomLeft = Mask._('bottom left');
  static const bottomRight = Mask._('bottom right');
  static const repeatNoRepeat = Mask._('repeat no-repeat');
  static const noRepeatRepeat = Mask._('no-repeat repeat');
  static const inherit = Mask._('inherit');
  static const initial = Mask._('initial');
  static const unset = Mask._('unset');
  static const revert = Mask._('revert');
  static const revertLayer = Mask._('revert-layer');

  factory Mask.px(num value) => Mask._('${_cssNumber(value)}px');
  factory Mask.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      Mask.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory Mask.percent(num value) => Mask._('${_cssNumber(value)}%');

  factory Mask.em(num value) => Mask._('${_cssNumber(value)}em');

  factory Mask.rem(num value) => Mask._('${_cssNumber(value)}rem');

  factory Mask.vw(num value) => Mask._('${_cssNumber(value)}vw');

  factory Mask.vh(num value) => Mask._('${_cssNumber(value)}vh');

  factory Mask.dvw(num value) => Mask._('${_cssNumber(value)}dvw');

  factory Mask.dvh(num value) => Mask._('${_cssNumber(value)}dvh');

  factory Mask.vmin(num value) => Mask._('${_cssNumber(value)}vmin');

  factory Mask.vmax(num value) => Mask._('${_cssNumber(value)}vmax');

  factory Mask.ch(num value) => Mask._('${_cssNumber(value)}ch');

  factory Mask.pt(num value) => Mask._('${_cssNumber(value)}pt');

  factory Mask.url(String url) => Mask._(_cssUrl(url));
}
