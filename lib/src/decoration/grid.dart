part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `grid` style property.
///
/// [🇹🇷] `grid` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `grid` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(grid: Grid.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Grid extends PageDecorationValue {
  const Grid._(super.value) : super._();
  static const none = Grid._('none');
  static const inherit = Grid._('inherit');
  static const initial = Grid._('initial');
  static const unset = Grid._('unset');
  static const revert = Grid._('revert');
  static const revertLayer = Grid._('revert-layer');
}
