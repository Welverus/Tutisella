part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `white-space-collapse` style property.
///
/// [🇹🇷] `white-space-collapse` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `white-space-collapse` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(whiteSpaceCollapse: WhiteSpaceCollapse.collapse)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class WhiteSpaceCollapse extends PageDecorationValue {
  const WhiteSpaceCollapse._(super.value) : super._();
  static const collapse = WhiteSpaceCollapse._('collapse');
  static const preserve = WhiteSpaceCollapse._('preserve');
  static const preserveBreaks = WhiteSpaceCollapse._('preserve-breaks');
  static const preserveSpaces = WhiteSpaceCollapse._('preserve-spaces');
  static const breakSpaces = WhiteSpaceCollapse._('break-spaces');
  static const inherit = WhiteSpaceCollapse._('inherit');
  static const initial = WhiteSpaceCollapse._('initial');
  static const unset = WhiteSpaceCollapse._('unset');
  static const revert = WhiteSpaceCollapse._('revert');
  static const revertLayer = WhiteSpaceCollapse._('revert-layer');
}
