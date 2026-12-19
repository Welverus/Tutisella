part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `background-color` style property.
///
/// [🇹🇷] `background-color` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `background-color` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(backgroundColor: BackgroundColor.inherit)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BackgroundColor extends PageDecorationValue {
  const BackgroundColor._(super.value) : super._();
  static const inherit = BackgroundColor._('inherit');
  static const initial = BackgroundColor._('initial');
  static const unset = BackgroundColor._('unset');
  static const revert = BackgroundColor._('revert');
  static const revertLayer = BackgroundColor._('revert-layer');
}
