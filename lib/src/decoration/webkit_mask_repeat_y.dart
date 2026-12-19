part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `webkit-mask-repeat-y` style property.
///
/// [🇹🇷] `webkit-mask-repeat-y` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `webkit-mask-repeat-y` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(webkitMaskRepeatY: WebkitMaskRepeatY.repeat)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class WebkitMaskRepeatY extends PageDecorationValue {
  const WebkitMaskRepeatY._(super.value) : super._();
  static const repeat = WebkitMaskRepeatY._('repeat');
  static const noRepeat = WebkitMaskRepeatY._('no-repeat');
  static const space = WebkitMaskRepeatY._('space');
  static const round = WebkitMaskRepeatY._('round');
  static const inherit = WebkitMaskRepeatY._('inherit');
  static const initial = WebkitMaskRepeatY._('initial');
  static const unset = WebkitMaskRepeatY._('unset');
  static const revert = WebkitMaskRepeatY._('revert');
  static const revertLayer = WebkitMaskRepeatY._('revert-layer');
}
