part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `box-orient` style property.
///
/// [🇹🇷] `box-orient` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `box-orient` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(boxOrient: BoxOrient.horizontal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BoxOrient extends PageDecorationValue {
  const BoxOrient._(super.value) : super._();
  static const horizontal = BoxOrient._('horizontal');
  static const vertical = BoxOrient._('vertical');
  static const inlineAxis = BoxOrient._('inline-axis');
  static const blockAxis = BoxOrient._('block-axis');
  static const inherit = BoxOrient._('inherit');
  static const initial = BoxOrient._('initial');
  static const unset = BoxOrient._('unset');
  static const revert = BoxOrient._('revert');
  static const revertLayer = BoxOrient._('revert-layer');
}
