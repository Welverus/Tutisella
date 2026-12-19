part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `list-style-position` style property.
///
/// [🇹🇷] `list-style-position` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `list-style-position` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(listStylePosition: ListStylePosition.inside)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ListStylePosition extends PageDecorationValue {
  const ListStylePosition._(super.value) : super._();
  static const inside = ListStylePosition._('inside');
  static const outside = ListStylePosition._('outside');
  static const inherit = ListStylePosition._('inherit');
  static const initial = ListStylePosition._('initial');
  static const unset = ListStylePosition._('unset');
  static const revert = ListStylePosition._('revert');
  static const revertLayer = ListStylePosition._('revert-layer');
}
