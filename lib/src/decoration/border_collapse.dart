part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-collapse` style property.
///
/// [🇹🇷] `border-collapse` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-collapse` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderCollapse: BorderCollapse.separate)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderCollapse extends PageDecorationValue {
  const BorderCollapse._(super.value) : super._();
  static const separate = BorderCollapse._('separate');
  static const collapse = BorderCollapse._('collapse');
  static const inherit = BorderCollapse._('inherit');
  static const initial = BorderCollapse._('initial');
  static const unset = BorderCollapse._('unset');
  static const revert = BorderCollapse._('revert');
  static const revertLayer = BorderCollapse._('revert-layer');
}
