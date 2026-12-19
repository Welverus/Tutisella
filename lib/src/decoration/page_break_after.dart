part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `page-break-after` style property.
///
/// [🇹🇷] `page-break-after` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `page-break-after` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(pageBreakAfter: PageBreakAfter.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class PageBreakAfter extends PageDecorationValue {
  const PageBreakAfter._(super.value) : super._();
  static const auto = PageBreakAfter._('auto');
  static const always = PageBreakAfter._('always');
  static const avoid = PageBreakAfter._('avoid');
  static const left = PageBreakAfter._('left');
  static const right = PageBreakAfter._('right');
  static const recto = PageBreakAfter._('recto');
  static const verso = PageBreakAfter._('verso');
  static const inherit = PageBreakAfter._('inherit');
  static const initial = PageBreakAfter._('initial');
  static const unset = PageBreakAfter._('unset');
  static const revert = PageBreakAfter._('revert');
  static const revertLayer = PageBreakAfter._('revert-layer');
}
