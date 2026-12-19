part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `overflow-clip-margin` style property.
///
/// [🇹🇷] `overflow-clip-margin` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `overflow-clip-margin` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(overflowClipMargin: OverflowClipMargin.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class OverflowClipMargin extends PageDecorationValue {
  const OverflowClipMargin._(super.value) : super._();
  static const contentBox = OverflowClipMargin._('content-box');
  static const paddingBox = OverflowClipMargin._('padding-box');
  static const borderBox = OverflowClipMargin._('border-box');
  static const inherit = OverflowClipMargin._('inherit');
  static const initial = OverflowClipMargin._('initial');
  static const unset = OverflowClipMargin._('unset');
  static const revert = OverflowClipMargin._('revert');
  static const revertLayer = OverflowClipMargin._('revert-layer');

  factory OverflowClipMargin.px(num value) =>
      OverflowClipMargin._('${_cssNumber(value, min: 0)}px');
  factory OverflowClipMargin.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      OverflowClipMargin.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory OverflowClipMargin.em(num value) =>
      OverflowClipMargin._('${_cssNumber(value, min: 0)}em');

  factory OverflowClipMargin.rem(num value) =>
      OverflowClipMargin._('${_cssNumber(value, min: 0)}rem');

  factory OverflowClipMargin.vw(num value) =>
      OverflowClipMargin._('${_cssNumber(value, min: 0)}vw');

  factory OverflowClipMargin.vh(num value) =>
      OverflowClipMargin._('${_cssNumber(value, min: 0)}vh');

  factory OverflowClipMargin.dvw(num value) =>
      OverflowClipMargin._('${_cssNumber(value, min: 0)}dvw');

  factory OverflowClipMargin.dvh(num value) =>
      OverflowClipMargin._('${_cssNumber(value, min: 0)}dvh');

  factory OverflowClipMargin.vmin(num value) =>
      OverflowClipMargin._('${_cssNumber(value, min: 0)}vmin');

  factory OverflowClipMargin.vmax(num value) =>
      OverflowClipMargin._('${_cssNumber(value, min: 0)}vmax');

  factory OverflowClipMargin.ch(num value) =>
      OverflowClipMargin._('${_cssNumber(value, min: 0)}ch');

  factory OverflowClipMargin.pt(num value) =>
      OverflowClipMargin._('${_cssNumber(value, min: 0)}pt');
}
