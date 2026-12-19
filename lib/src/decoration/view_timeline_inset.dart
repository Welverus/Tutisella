part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `view-timeline-inset` style property.
///
/// [🇹🇷] `view-timeline-inset` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `view-timeline-inset` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(viewTimelineInset: ViewTimelineInset.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ViewTimelineInset extends PageDecorationValue {
  const ViewTimelineInset._(super.value) : super._();
  static const auto = ViewTimelineInset._('auto');
  static const inherit = ViewTimelineInset._('inherit');
  static const initial = ViewTimelineInset._('initial');
  static const unset = ViewTimelineInset._('unset');
  static const revert = ViewTimelineInset._('revert');
  static const revertLayer = ViewTimelineInset._('revert-layer');

  factory ViewTimelineInset.px(num value) =>
      ViewTimelineInset._('${_cssNumber(value)}px');
  factory ViewTimelineInset.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      ViewTimelineInset.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory ViewTimelineInset.percent(num value) =>
      ViewTimelineInset._('${_cssNumber(value)}%');

  factory ViewTimelineInset.em(num value) =>
      ViewTimelineInset._('${_cssNumber(value)}em');

  factory ViewTimelineInset.rem(num value) =>
      ViewTimelineInset._('${_cssNumber(value)}rem');

  factory ViewTimelineInset.vw(num value) =>
      ViewTimelineInset._('${_cssNumber(value)}vw');

  factory ViewTimelineInset.vh(num value) =>
      ViewTimelineInset._('${_cssNumber(value)}vh');

  factory ViewTimelineInset.dvw(num value) =>
      ViewTimelineInset._('${_cssNumber(value)}dvw');

  factory ViewTimelineInset.dvh(num value) =>
      ViewTimelineInset._('${_cssNumber(value)}dvh');

  factory ViewTimelineInset.vmin(num value) =>
      ViewTimelineInset._('${_cssNumber(value)}vmin');

  factory ViewTimelineInset.vmax(num value) =>
      ViewTimelineInset._('${_cssNumber(value)}vmax');

  factory ViewTimelineInset.ch(num value) =>
      ViewTimelineInset._('${_cssNumber(value)}ch');

  factory ViewTimelineInset.pt(num value) =>
      ViewTimelineInset._('${_cssNumber(value)}pt');
}
