part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `flex-direction` style property.
///
/// [🇹🇷] `flex-direction` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `flex-direction` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(flexDirection: FlexDirection.row)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class FlexDirection extends PageDecorationValue {
  const FlexDirection._(super.value) : super._();
  static const row = FlexDirection._('row');
  static const rowReverse = FlexDirection._('row-reverse');
  static const column = FlexDirection._('column');
  static const columnReverse = FlexDirection._('column-reverse');
  static const inherit = FlexDirection._('inherit');
  static const initial = FlexDirection._('initial');
  static const unset = FlexDirection._('unset');
  static const revert = FlexDirection._('revert');
  static const revertLayer = FlexDirection._('revert-layer');
}
