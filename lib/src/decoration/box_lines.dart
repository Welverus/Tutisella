part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `box-lines` style property.
///
/// [🇹🇷] `box-lines` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `box-lines` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(boxLines: BoxLines.single)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BoxLines extends PageDecorationValue {
  const BoxLines._(super.value) : super._();
  static const single = BoxLines._('single');
  static const multiple = BoxLines._('multiple');
  static const inherit = BoxLines._('inherit');
  static const initial = BoxLines._('initial');
  static const unset = BoxLines._('unset');
  static const revert = BoxLines._('revert');
  static const revertLayer = BoxLines._('revert-layer');
}
