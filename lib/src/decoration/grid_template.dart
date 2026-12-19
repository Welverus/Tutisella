part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `grid-template` style property.
///
/// [🇹🇷] `grid-template` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `grid-template` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(gridTemplate: GridTemplate.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class GridTemplate extends PageDecorationValue {
  const GridTemplate._(super.value) : super._();
  static const none = GridTemplate._('none');
  static const inherit = GridTemplate._('inherit');
  static const initial = GridTemplate._('initial');
  static const unset = GridTemplate._('unset');
  static const revert = GridTemplate._('revert');
  static const revertLayer = GridTemplate._('revert-layer');
}
