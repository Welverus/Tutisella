part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `scroll-padding-block` style property.
///
/// [🇹🇷] `scroll-padding-block` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `scroll-padding-block` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(scrollPaddingBlock: ScrollPaddingBlock.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ScrollPaddingBlock extends PageDecorationValue {
  const ScrollPaddingBlock._(super.value) : super._();
  static const auto = ScrollPaddingBlock._('auto');
  static const inherit = ScrollPaddingBlock._('inherit');
  static const initial = ScrollPaddingBlock._('initial');
  static const unset = ScrollPaddingBlock._('unset');
  static const revert = ScrollPaddingBlock._('revert');
  static const revertLayer = ScrollPaddingBlock._('revert-layer');

  factory ScrollPaddingBlock.px(num value) =>
      ScrollPaddingBlock._('${_cssNumber(value)}px');
  factory ScrollPaddingBlock.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      ScrollPaddingBlock.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory ScrollPaddingBlock.percent(num value) =>
      ScrollPaddingBlock._('${_cssNumber(value)}%');

  factory ScrollPaddingBlock.em(num value) =>
      ScrollPaddingBlock._('${_cssNumber(value)}em');

  factory ScrollPaddingBlock.rem(num value) =>
      ScrollPaddingBlock._('${_cssNumber(value)}rem');

  factory ScrollPaddingBlock.vw(num value) =>
      ScrollPaddingBlock._('${_cssNumber(value)}vw');

  factory ScrollPaddingBlock.vh(num value) =>
      ScrollPaddingBlock._('${_cssNumber(value)}vh');

  factory ScrollPaddingBlock.dvw(num value) =>
      ScrollPaddingBlock._('${_cssNumber(value)}dvw');

  factory ScrollPaddingBlock.dvh(num value) =>
      ScrollPaddingBlock._('${_cssNumber(value)}dvh');

  factory ScrollPaddingBlock.vmin(num value) =>
      ScrollPaddingBlock._('${_cssNumber(value)}vmin');

  factory ScrollPaddingBlock.vmax(num value) =>
      ScrollPaddingBlock._('${_cssNumber(value)}vmax');

  factory ScrollPaddingBlock.ch(num value) =>
      ScrollPaddingBlock._('${_cssNumber(value)}ch');

  factory ScrollPaddingBlock.pt(num value) =>
      ScrollPaddingBlock._('${_cssNumber(value)}pt');

  factory ScrollPaddingBlock.pair(num start, num end) => ScrollPaddingBlock._(
    '${_cssNumber(start, min: 0)}px ${_cssNumber(end, min: 0)}px',
  );
}
