part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `webkit-mask-repeat-x` style property.
///
/// [🇹🇷] `webkit-mask-repeat-x` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `webkit-mask-repeat-x` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(webkitMaskRepeatX: WebkitMaskRepeatX.repeat)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class WebkitMaskRepeatX extends PageDecorationValue {
  const WebkitMaskRepeatX._(super.value) : super._();
  static const repeat = WebkitMaskRepeatX._('repeat');
  static const noRepeat = WebkitMaskRepeatX._('no-repeat');
  static const space = WebkitMaskRepeatX._('space');
  static const round = WebkitMaskRepeatX._('round');
  static const inherit = WebkitMaskRepeatX._('inherit');
  static const initial = WebkitMaskRepeatX._('initial');
  static const unset = WebkitMaskRepeatX._('unset');
  static const revert = WebkitMaskRepeatX._('revert');
  static const revertLayer = WebkitMaskRepeatX._('revert-layer');
}
