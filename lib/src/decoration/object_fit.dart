part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `object-fit` style property.
///
/// [🇹🇷] `object-fit` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `object-fit` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(objectFit: ObjectFit.fill)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ObjectFit extends PageDecorationValue {
  const ObjectFit._(super.value) : super._();
  static const fill = ObjectFit._('fill');
  static const contain = ObjectFit._('contain');
  static const cover = ObjectFit._('cover');
  static const none = ObjectFit._('none');
  static const scaleDown = ObjectFit._('scale-down');
  static const inherit = ObjectFit._('inherit');
  static const initial = ObjectFit._('initial');
  static const unset = ObjectFit._('unset');
  static const revert = ObjectFit._('revert');
  static const revertLayer = ObjectFit._('revert-layer');
}
