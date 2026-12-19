part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `page-break-before` style property.
///
/// [🇹🇷] `page-break-before` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `page-break-before` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(pageBreakBefore: PageBreakBefore.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class PageBreakBefore extends PageDecorationValue {
  const PageBreakBefore._(super.value) : super._();
  static const auto = PageBreakBefore._('auto');
  static const always = PageBreakBefore._('always');
  static const avoid = PageBreakBefore._('avoid');
  static const left = PageBreakBefore._('left');
  static const right = PageBreakBefore._('right');
  static const recto = PageBreakBefore._('recto');
  static const verso = PageBreakBefore._('verso');
  static const inherit = PageBreakBefore._('inherit');
  static const initial = PageBreakBefore._('initial');
  static const unset = PageBreakBefore._('unset');
  static const revert = PageBreakBefore._('revert');
  static const revertLayer = PageBreakBefore._('revert-layer');
}
