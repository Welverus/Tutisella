part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `background-repeat-x` style property.
///
/// [🇹🇷] `background-repeat-x` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `background-repeat-x` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(backgroundRepeatX: BackgroundRepeatX.repeat)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BackgroundRepeatX extends PageDecorationValue {
  const BackgroundRepeatX._(super.value) : super._();
  static const repeat = BackgroundRepeatX._('repeat');
  static const noRepeat = BackgroundRepeatX._('no-repeat');
  static const space = BackgroundRepeatX._('space');
  static const round = BackgroundRepeatX._('round');
  static const inherit = BackgroundRepeatX._('inherit');
  static const initial = BackgroundRepeatX._('initial');
  static const unset = BackgroundRepeatX._('unset');
  static const revert = BackgroundRepeatX._('revert');
  static const revertLayer = BackgroundRepeatX._('revert-layer');
}
