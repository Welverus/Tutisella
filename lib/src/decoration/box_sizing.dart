part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `box-sizing` style property.
///
/// [🇹🇷] `box-sizing` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `box-sizing` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(boxSizing: BoxSizing.contentBox)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BoxSizing extends PageDecorationValue {
  const BoxSizing._(super.value) : super._();
  static const contentBox = BoxSizing._('content-box');
  static const borderBox = BoxSizing._('border-box');
  static const inherit = BoxSizing._('inherit');
  static const initial = BoxSizing._('initial');
  static const unset = BoxSizing._('unset');
  static const revert = BoxSizing._('revert');
  static const revertLayer = BoxSizing._('revert-layer');
}
