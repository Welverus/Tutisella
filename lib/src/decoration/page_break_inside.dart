part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `page-break-inside` style property.
///
/// [🇹🇷] `page-break-inside` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `page-break-inside` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(pageBreakInside: PageBreakInside.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class PageBreakInside extends PageDecorationValue {
  const PageBreakInside._(super.value) : super._();
  static const auto = PageBreakInside._('auto');
  static const avoid = PageBreakInside._('avoid');
  static const inherit = PageBreakInside._('inherit');
  static const initial = PageBreakInside._('initial');
  static const unset = PageBreakInside._('unset');
  static const revert = PageBreakInside._('revert');
  static const revertLayer = PageBreakInside._('revert-layer');
}
