part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `grid-template-areas` style property.
///
/// [🇹🇷] `grid-template-areas` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `grid-template-areas` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(gridTemplateAreas: GridTemplateAreas.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class GridTemplateAreas extends PageDecorationValue {
  const GridTemplateAreas._(super.value) : super._();
  static const none = GridTemplateAreas._('none');
  static const inherit = GridTemplateAreas._('inherit');
  static const initial = GridTemplateAreas._('initial');
  static const unset = GridTemplateAreas._('unset');
  static const revert = GridTemplateAreas._('revert');
  static const revertLayer = GridTemplateAreas._('revert-layer');
}
