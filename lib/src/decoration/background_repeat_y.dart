part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `background-repeat-y` style property.
///
/// [🇹🇷] `background-repeat-y` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `background-repeat-y` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(backgroundRepeatY: BackgroundRepeatY.repeat)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BackgroundRepeatY extends PageDecorationValue {
  const BackgroundRepeatY._(super.value) : super._();
  static const repeat = BackgroundRepeatY._('repeat');
  static const noRepeat = BackgroundRepeatY._('no-repeat');
  static const space = BackgroundRepeatY._('space');
  static const round = BackgroundRepeatY._('round');
  static const inherit = BackgroundRepeatY._('inherit');
  static const initial = BackgroundRepeatY._('initial');
  static const unset = BackgroundRepeatY._('unset');
  static const revert = BackgroundRepeatY._('revert');
  static const revertLayer = BackgroundRepeatY._('revert-layer');
}
