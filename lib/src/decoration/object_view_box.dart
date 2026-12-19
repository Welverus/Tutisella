part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `object-view-box` style property.
///
/// [🇹🇷] `object-view-box` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `object-view-box` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(objectViewBox: ObjectViewBox.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ObjectViewBox extends PageDecorationValue {
  const ObjectViewBox._(super.value) : super._();
  static const none = ObjectViewBox._('none');
  static const inherit = ObjectViewBox._('inherit');
  static const initial = ObjectViewBox._('initial');
  static const unset = ObjectViewBox._('unset');
  static const revert = ObjectViewBox._('revert');
  static const revertLayer = ObjectViewBox._('revert-layer');
}
