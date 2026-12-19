part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `box-direction` style property.
///
/// [🇹🇷] `box-direction` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `box-direction` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(boxDirection: BoxDirection.normal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BoxDirection extends PageDecorationValue {
  const BoxDirection._(super.value) : super._();
  static const normal = BoxDirection._('normal');
  static const reverse = BoxDirection._('reverse');
  static const inherit = BoxDirection._('inherit');
  static const initial = BoxDirection._('initial');
  static const unset = BoxDirection._('unset');
  static const revert = BoxDirection._('revert');
  static const revertLayer = BoxDirection._('revert-layer');
}
