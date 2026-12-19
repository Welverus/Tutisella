part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `empty-cells` style property.
///
/// [🇹🇷] `empty-cells` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `empty-cells` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(emptyCells: EmptyCells.show)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class EmptyCells extends PageDecorationValue {
  const EmptyCells._(super.value) : super._();
  static const show = EmptyCells._('show');
  static const hide = EmptyCells._('hide');
  static const inherit = EmptyCells._('inherit');
  static const initial = EmptyCells._('initial');
  static const unset = EmptyCells._('unset');
  static const revert = EmptyCells._('revert');
  static const revertLayer = EmptyCells._('revert-layer');
}
