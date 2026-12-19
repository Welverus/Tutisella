part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `css-page` style property.
///
/// [🇹🇷] `css-page` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `css-page` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(page: PageDecoration.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class PageDecoration extends PageDecorationValue {
  const PageDecoration._(super.value) : super._();
  static const auto = PageDecoration._('auto');
  static const inherit = PageDecoration._('inherit');
  static const initial = PageDecoration._('initial');
  static const unset = PageDecoration._('unset');
  static const revert = PageDecoration._('revert');
  static const revertLayer = PageDecoration._('revert-layer');
}
