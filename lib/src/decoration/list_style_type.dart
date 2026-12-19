part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `list-style-type` style property.
///
/// [🇹🇷] `list-style-type` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `list-style-type` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(listStyleType: ListStyleType.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ListStyleType extends PageDecorationValue {
  const ListStyleType._(super.value) : super._();
  static const none = ListStyleType._('none');
  static const inherit = ListStyleType._('inherit');
  static const initial = ListStyleType._('initial');
  static const unset = ListStyleType._('unset');
  static const revert = ListStyleType._('revert');
  static const revertLayer = ListStyleType._('revert-layer');
}
